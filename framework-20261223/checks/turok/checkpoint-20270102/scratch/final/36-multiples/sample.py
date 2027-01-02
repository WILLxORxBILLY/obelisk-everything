"""Pick 60 codes of each pattern (distinct bases, the two codes of the new pair first), fingerprint them on 4 cores,
write fps.jsonl as found."""
import json, glob, random
from concurrent.futures import ProcessPoolExecutor
from fp import fingerprint
P1,P2='d4^4 d8^2 d10','d6^4 e7^2'
def pool(pat):
    seen={}
    for r in [json.loads(l) for l in open('glue.jsonl')]:
        if r['basis'] and r['pattern']==pat: seen.setdefault(tuple(r['basis']),(r['fp'].get('8,8,8',0),r['fp'].get('8,8,4',0)))
    for fn in sorted(glob.glob('roam_1*.jsonl')):
        for l in open(fn):
            r=json.loads(l)
            if r['pattern']==pat: seen.setdefault(tuple(r['basis']),(r['A8'],r['t']))
    return seen
def job(a):
    pat,B,at=a; return pat,B,at,fingerprint(list(B))
if __name__=='__main__':
    M=json.load(open('match48.json')); rnd=random.Random(7); tasks=[]
    for pat in (P1,P2):
        pl=pool(pat); m=tuple(M[pat]); keys=[k for k in pl if k!=m]; rnd.shuffle(keys)
        tasks+=[(pat,m,(886,63120))]+[(pat,k,pl[k]) for k in keys[:59]]
    with ProcessPoolExecutor(4) as ex, open('fps.jsonl','w') as f:
        for pat,B,at,fp in ex.map(job,tasks):
            f.write(json.dumps({'pattern':pat,'A8':at[0],'t':at[1],'basis':list(B),'fp':fp})+'\n'); f.flush()
