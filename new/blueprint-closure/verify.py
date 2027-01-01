"""Execute byte-identified native bodies. Invert each judgment alone."""
from witness import *
from tokens import batch
import subprocess as sp,tempfile
from concurrent.futures import ThreadPoolExecutor
from functools import partial
if not __debug__:raise RuntimeError('Assertions required')
def artifact(path,data):
    p=H/path
    if '--write' in sys.argv:p.write_bytes(data)
    assert data==p.read_bytes(),path
def runcli(exe,raw,label,neg=None):
    with tempfile.TemporaryDirectory() as w:
        p=Path(w)/'audit.obl';p.write_bytes(raw)
        u=sp.run([exe,'run',p],capture_output=True)
        assert u.returncode==(0 if neg is None else 2),(label,neg,u.returncode,u.stderr[:300],u.stdout[:90])
        data=json.loads(u.stdout)['payload']
        assert data['input']['source_sha256']==sha(raw)
        r=data['result']
        assert [j['index'] for j in r['judgments'] if not j['satisfied']]==([] if neg is None else [neg]),label
        return r
def flip(exe,label,raw,pair):
    i,m=pair
    now=raw[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+raw[m.end():]
    runcli(exe,now,label,i)
    return sha(now)
def trial(exe,job,workers=1):
    label,raw,expect,meta,save=job
    if save:artifact('native/'+label+'.obl',raw)
    r=runcli(exe,raw,label)
    for k,v in expect.items():assert r['values'][k]==v,(label,k,r['values'][k][:30],v[:30])
    pos=list(re.finditer(rb'^(prove|refute)\b',raw,re.M))
    assert len(pos)==len(r['judgments'])>0
    f=partial(flip,exe,label,raw)
    if workers==1: hashes=list(map(f,enumerate(pos)))
    else:
        with ThreadPoolExecutor(max_workers=workers) as pool:hashes=list(pool.map(f,enumerate(pos)))
    d=dict(label=label,full=sha(raw),bytesFull=len(raw),flips=hashes,save=save,
           result=sha(json.dumps(r['values'],sort_keys=True,separators=(',',':')).encode()),**meta)
    if save and 'packet' in expect:d['packet']=expect['packet']
    return d
def scored(label,raw,e,d,save=True):
    return label,raw+('prove force('+arr([0]*len(e))+',0,other(packet,'+arr(e)+'),0)\n').encode(),{'packet':e},d,save
modes=['separate','shared','silent','renew','fresh','replay']
def programs():
    for n in [6,8]:
        for stop in (0,1):
            code,e,d=bind(n,stop)
            yield ('Pending' if stop else 'Bound')+str(n),code,{'packet':e},d,True
        for mask in range(16):
            b,d,e=matrix(n,mask)
            yield scored(f'Matrix{n}m{mask}',b,e,d)
        for m,w,u in [(0,([1,32,2,16] if n==6 else [1,2,64,128]),0),
                      (0,([14,16,13,32] if n==6 else [14,128,7,16]),1)]+([(15,[14,13,64,128],1)] if n==8 else []):
            b,d,e=matrix(n,m,w,u)
            yield scored(f'Resident{n}u{u}m{m}',b,e,d)
        for m in modes:
            b,d=Contact(n).rep(m)
            yield scored(m+str(n),b,expected(m,'UVUV'),d)
        for u in (0,1):
            for length in range(5):
                for letters in product('UV',repeat=length):
                    word=''.join(letters)
                    for m in ['shared','silent']:
                        b,d=Contact(n,frame(n,u)).rep(m,word,swap=(u==0))
                        keep=word in ('UV','VU','UVUV','UUVV') and u==0
                        yield scored(f'Word{n}u{u}{m}{word}',b,expected(m,word),d if keep else {},keep)
        for f in ['copy','skip','extra','swap','move','duplicate','noend','mixed','substitute',
                  'idle','broken','revoke','latecopy','expired','empty']:
            m='renew' if f=='latecopy' else 'shared'
            b,d=Contact(n).rep(m,fault=f,budget={'expired':3,'empty':0}.get(f,4))
            yield scored(f'Fault{n}{f}',b,expected(m,'UVUV',f=='move'),d)
    for c in (0,1):
        raw,vs,d=batch(c)
        yield 'Token'+str(c),raw,vs,d,True
def main(exe):
    if '--peers' in sys.argv:
        rows=[]
        for f in sorted((H/'peers').glob('*.obl')):
            r=trial(exe,(f.name,f.read_bytes(),{}, {},False),3)
            print(r['label'],r['full'],len(r['flips']),'individual flips refused')
            rows.append(r)
        artifact('evidence/peer.jsonl',b''.join((json.dumps(r,sort_keys=True)+'\n').encode() for r in rows));return
    with ThreadPoolExecutor(max_workers=3) as pool:
        rows=list(pool.map(partial(trial,exe),programs()))
    idx={d['label']:d for d in rows}
    assert len(idx)==len(rows)
    for n in [6,8]:
        # Replacing the monitored line and its own reader does not change the acceptance packet.
        assert idx['shared'+str(n)]['packet']==idx['Fault'+str(n)+'move']['packet']
        assert idx['shared'+str(n)]['packet']==idx['replay'+str(n)]['packet']
    prices=[]
    for d in rows:
        if d['label'] in [m+str(n) for m in modes for n in [6,8]]:
            prices.append({k:v for k,v in d.items() if k not in ('label','full','bytesFull','flips','save','result','phases','ops','source','packet')})
    artifact('evidence/price.json',(json.dumps(prices,indent=2)+'\n').encode())
    artifact('evidence/jobs.jsonl',b''.join((json.dumps(r,sort_keys=True)+'\n').encode() for r in rows))
    print(len(rows),'native programs,',sum(len(d['flips']) for d in rows),'individual inverted judgments,',sum(d['save'] for d in rows),'standalone specimens')
    print('2 ranks x 16 cross matrices, 5 commissioned charts, 248 lease words, 30 boundary controls')
    print('Token transitions',*(idx['Token'+str(c)]['transitions'] for c in (0,1)),'with all four orientation calibrations')
    print('Rank mode captures sites turns compares produce change assignments ports bytes')
    for d in prices:print(*(d[k] for k in 'rank mode captures sites turns compares produce change assignments ports bytes'.split()))
if __name__=='__main__':main(str(Path(sys.argv[1]).resolve()))

