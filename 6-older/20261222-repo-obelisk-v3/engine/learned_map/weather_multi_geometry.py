"""NOAA four-read trial. Run fit and score as separate processes."""
import hashlib
import json
import sys
import time
import zipfile
from collections import defaultdict
from pathlib import Path

import numpy as np
from scipy.sparse.linalg import LinearOperator, cg

HERE = Path(__file__).resolve().parent
DESIGN = HERE.parent / "weather_geometry_design"
sys.path.insert(0, str(DESIGN))
from rehearse import HOSTS, surface

CONE = "Cone 45°"
RIVALS = [h for h in HOSTS if h != CONE] + ["Empirical", "Geographic"]
URL = "https://www.ncei.noaa.gov/pub/data/uscrn/products/hourly02/snapshots/CRNH0203-202605040652.zip"
WIDTHS = (.14, .28, .56)
RIDGES = (.01, .05, .20, 1.)
Q, V = np.meshgrid((np.arange(24)+.5)/24, (np.arange(48)+.5)/48, indexing="ij")
Q, V = Q.ravel(), V.ravel()


def digest(path):
    with open(path, "rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()


def write(name, obj):
    (HERE / name).write_text(json.dumps(obj, ensure_ascii=False, indent=1, allow_nan=False) + "\n")


def dates(start, stop):
    return np.arange(np.datetime64(f"{start}-01-01"), np.datetime64(f"{stop+1}-01-01")).astype(str)


def extract(z, start, stop, ids=None):
    records, coords, names = defaultdict(dict), defaultdict(list), {}
    files, conflicts = {}, set()
    for member in sorted(z.namelist()):
        if not member.endswith(".txt") or member.split("/")[0] not in {str(y) for y in range(start,stop+1)}:
            continue
        with z.open(member) as f:
            first = f.readline()
            if not first.strip():
                continue
            sid = first.split()[0].decode()
            if ids is not None and sid not in ids:
                continue
            raw = first + f.read()
        files[member] = hashlib.sha256(raw).hexdigest()
        names[sid] = Path(member).stem.split("-",2)[2].replace("_"," ")
        for line in raw.splitlines():
            if b" 1800 " not in line:
                continue
            cols = line.split()
            if cols[2] != b"1800":
                continue
            assert cols[0].decode() == sid
            day = cols[1].decode()
            if not start <= int(day[:4]) <= stop:
                continue
            key = day[:4]+"-"+day[4:6]+"-"+day[6:]
            fingerprint = hashlib.sha256(b" ".join(cols)).digest()
            entry = records[sid].get(key)
            if entry is not None:
                if entry[1] != fingerprint:
                    conflicts.add((sid,key))
                continue
            temp = float(cols[9])
            records[sid][key] = (np.nan if temp == -9999.0 else temp, fingerprint)
            coords[sid].append((float(cols[7]), float(cols[6])))
    for sid, day in conflicts:
        records[sid][day] = (np.nan,b"")
    return records, {s:np.median(x,axis=0) for s,x in coords.items()}, names, files, len(conflicts)


def distance(p,q):
    a,b = np.radians(p),np.radians(q)
    h=np.sin((a[0]-b[0])/2)**2+np.cos(a[0])*np.cos(b[0])*np.sin((a[1]-b[1])/2)**2
    return 12742*np.arcsin(np.sqrt(np.clip(h,0,1)))


def panel(records, coords, total):
    counts = {s:sum(np.isfinite(x[0]) for x in series.values()) for s,series in records.items()}
    ranking = sorted((s for s,(lat,lon) in coords.items() if 30<=lat<=46 and -94<=lon<=-72 and counts[s]>=.95*total),key=lambda s:(-counts[s],s))
    picked = []
    for s in ranking:
        if all(distance(coords[s],coords[t])>=30 for t in picked):
            picked.append(s)
        if len(picked)==16:
            break
    if len(picked)!=16:
        raise ValueError(f"Infeasible panel: {len(picked)} stations")
    return sorted(picked), {s:int(counts[s]) for s in ranking}


def matrix(records, ids, days):
    return np.array([[records.get(s,{}).get(d,(np.nan,None))[0] for s in ids] for d in days])


def masks(days, ids):
    def order(day,i):
        return (hashlib.sha256(f"{day}/{ids[i]}".encode("ascii")).digest(),ids[i])
    return np.array([sorted(range(16),key=lambda i:order(day,i)) for day in days]).reshape(-1,4,4)


def months(days):
    return np.array([int(d[5:7])-1 for d in days])


def basis(host, addr, width, polar=False):
    xyz=surface(host,Q,2*np.pi*V)
    def row(a):
        c,w,v=a
        center=.15+.70*c
        u=(Q-center)/(.08+.06*w)
        mid=surface(host,center,2*np.pi*v)
        dist=((xyz-mid)**2).sum(axis=1)
        if polar:
            radius=np.hypot(xyz[:,0],xyz[:,1])
            r=np.hypot(mid[0],mid[1])
            dist=(radius-r)**2+2*radius*r*(1-np.cos(2*np.pi*(V-v)))+(xyz[:,2]-mid[2])**2
        weights=np.where(abs(u)<1,np.cos(np.pi*u/2)**2,0)*np.exp(-dist/(2*width**2))
        return weights/np.linalg.norm(weights)
    return row if addr is None else np.array([row(a) for a in addr])


def learn(host,width,seed,target):
    addr=np.random.default_rng(seed).uniform(size=(16,3))
    row=basis(host,None,width)
    b=np.array([row(a) for a in addr])
    start=time.monotonic()
    for step in (.18,.09,.045):
        for i in range(16):
            other=np.arange(16)!=i
            for j in range(3):
                orig=addr[i].copy()
                best=np.sum((b[other]@b[i]-target[i,other])**2)
                for sign in (1,-1):
                    a=orig.copy()
                    val=orig[j]+step*sign
                    a[j]=val%1 if j==2 else np.clip(val,0,1)
                    r=row(a)
                    loss=np.sum((b[other]@r-target[i,other])**2)
                    if loss<best:
                        best=loss
                        addr[i],b[i]=a,r
    k=b@b.T
    obj=np.mean((k-target)[~np.eye(16,dtype=bool)]**2)
    return addr,k,float(obj),time.monotonic()-start


def predict(k,ridge,ix,values):
    # Only the four disclosed input columns (or their prefix) reach the solver.
    lhs=k[ix[..., :,None],ix[...,None,:]]+ridge*np.eye(ix.shape[-1])
    coeff=np.linalg.solve(lhs,values[...,None])[...,0]
    return np.einsum("...js,...j->...s",k[ix],coeff)


def forecasts(k,ridge,z,ix,n):
    used=ix[:,:,:n]
    observed=np.take_along_axis(z[:,None,:],used,axis=2)
    return predict(k,ridge,used,observed)


def hidden_mask(ix):
    hidden=np.ones((*ix.shape[:2],16),dtype=bool)
    np.put_along_axis(hidden,ix,False,axis=2)
    return hidden


def model(k,ridge,**extra):
    return {"gram":k.tolist(),"ridge":float(ridge),**extra}


def prepare(archive):
    with zipfile.ZipFile(archive) as z:
        days=dates(2012,2018)
        rec, coord, names, files, conflicts=extract(z,2012,2018)
        ids,ranking=panel(rec,coord,len(days))
        tr=matrix(rec,ids,days)
        valid=np.isfinite(tr).all(axis=1)
        cal=tr[valid]; month=months(days[valid])
        # Fixed training transformation on the complete maps used for fitting.
        mean=np.array([cal[month==m].mean(0) for m in range(12)])
        sd=np.array([cal[month==m].std(0,ddof=1) for m in range(12)])
        assert np.all(sd>0)
        target=np.corrcoef(((cal-mean[month])/sd[month]).T)
        vd=dates(2019,2021)
        vr,_,_,vf,vc=extract(z,2019,2021,ids)
    vmat=matrix(vr,ids,vd)
    good=np.isfinite(vmat).all(axis=1)
    vdays=vd[good]; vm=months(vdays)
    vdata=(vmat[good]-mean[vm])/sd[vm]
    ix=masks(vdays,ids); hidden=hidden_mask(ix)
    def val(k,lam):
        deg=np.abs(forecasts(k,lam,vdata,ix,4)-vdata[:,None,:])*sd[vm,None,:]
        daily=deg[hidden].reshape(-1,48).mean(1)
        return float(np.mean([daily[np.char.startswith(vdays,str(y))].mean() for y in (2019,2020,2021)]))
    arms,logs={},{}
    for host in HOSTS:
        grid=[];starts=[]
        for width in WIDTHS:
            runs=[]
            for seed in (1,2,3,4):
                a,k,loss,secs=learn(host,width,seed,target)
                starts.append(dict(width=width,seed=seed,objective=loss,seconds=secs))
                runs.append((loss,seed,a,k))
            _,seed,a,k=min(runs,key=lambda t:t[:2])
            for lam in RIDGES:
                mae=val(k,lam)
                grid.append((mae,model(k,lam,width=width,seed=seed,address=a.tolist())))
        best,arms[host]=min(grid,key=lambda t:t[0])
        logs[host]=dict(starts=starts,validation=[(m["width"],m["ridge"],s) for s,m in grid],selected_MAE=best)
    dist=np.array([[distance(coord[s],coord[t]) for t in ids] for s in ids])
    for name,candidates in [
        ("Empirical",[model((1-h)*target+h*np.eye(16),0,shrink=h) for h in np.linspace(.01,1.,12)]),
        ("Geographic",[model(np.exp(-dist/r),lam,range_km=r) for r in (100,400,1200) for lam in RIDGES])]:
        scores=[val(np.asarray(m["gram"]),m["ridge"]) for m in candidates]
        winner=np.argmin(scores);arms[name]=candidates[winner]
        logs[name]=dict(validation=scores,selected_MAE=scores[winner])
    cone=arms[CONE];a=np.array(cone["address"])
    b=basis("Cylinder",a,cone["width"])
    arms["Frozen cylinder"]=model(b@b.T,cone["ridge"])
    perm=np.random.default_rng(501).permutation(16)
    k=np.array(cone["gram"])
    arms["Shuffled cone"]=model(k[np.ix_(perm,perm)],cone["ridge"])
    arms["Climatology"]=model(np.zeros((16,16)),1.)
    lock=dict(source=URL,source_sha256=digest(archive),training_days=int(valid.sum()),validation_days=int(good.sum()),
              ids=ids,names=[names[s] for s in ids],coordinates=[coord[s].tolist() for s in ids],
              train_eligible_counts=ranking,mean=mean.tolist(),sd=sd.tolist(),arms=arms,training=logs,
              training_validation_conflicts=[conflicts,vc],files={**files,**vf},
              trial_code_sha256=digest(HERE/"trial.py"),mask_sha256=hashlib.sha256(masks(dates(2022,2025),ids).astype("u1").tobytes()).hexdigest(),
              design_sha256=digest(DESIGN/"README.md"),host_code_sha256=digest(DESIGN/"rehearse.py"),
              test_code_sha256=digest(HERE/"score.py"))
    write("fit-lock.json",lock)
    print("Frozen",len(arms),"arms. Fit/validation days:",valid.sum(),good.sum(),flush=True)


if __name__=="__main__":
    prepare(Path(sys.argv[1]))
