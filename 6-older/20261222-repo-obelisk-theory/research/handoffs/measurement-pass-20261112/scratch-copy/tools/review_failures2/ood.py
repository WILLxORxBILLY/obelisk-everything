import sys, json, os
sys.path.insert(0,'.'); sys.path.insert(1,'..')
from multiprocessing import Pool
import failures2_rev as F
NEW = {
 'plan lam0.9 g0.25 (intermediate)':      ('plan',0.9,0.25,{}),
 'habit lam0.8 g0 alpha0.05':             ('habit',0.8,0.0,{'alpha':0.05}),
 'plan lam1 g0 memory10':                 ('plan',1.0,0.0,{'H':10}),
 'habit lam1 g0 memory4':                 ('habit',1.0,0.0,{'H':4}),
 'plan lam0.8 g-0.2 (rival penalty)':     ('plan',0.8,-0.2,{}),
 'plan lam1 g0 N48 (time x2)':            ('plan',1.0,0.0,{'N':48,'tscale':2}),
 'NOISE habit lam0.8 g0 tau0.2':          ('habit',0.8,0.0,{'tau':0.2}),
}
def jobs(stage, extra=None):
    js=[]
    for name,(fam,lam,g,over) in NEW.items():
        if stage==1:
            js += [(fam,lam,g,m,s,over,name) for m in (0,3) for s in range(40)]
            ms = range(2,23) if over.get('N',24)==24 else range(2,41,2)
            js += [(fam,lam,g,m,s,over,name) for m in ms if m!=3 for s in range(4)]
            if over.get('N',24)==48: js += [(fam,lam,g,6,s,over,name) for s in range(4,40)]
        else:
            for m in extra.get(name,[]):
                js += [(fam,lam,g,m,s,over,name) for s in range(4,16)]
    return js
if __name__=='__main__':
    stage=int(sys.argv[1]); out=sys.argv[2]
    extra=json.load(open(sys.argv[3])) if len(sys.argv)>3 else None
    js=jobs(stage,extra); print(len(js),'jobs',flush=True)
    with Pool(10) as p: res=p.map(F.one, js, chunksize=2)
    for j,r in zip(js,res): r['tag']=j[6]
    json.dump(res,open(out,'w')); print('done')
