import json,glob,sys,re
R='/home/user/obelisk-everything/deep-pass-20261222/'
D={}
for f in glob.glob(R+'claims/*.jsonl')+glob.glob(R+'prior-tests/*.jsonl')+glob.glob(R+'missing-pass/*.jsonl'):
    for l in open(f):
        try:d=json.loads(l)
        except: continue
        if 'quote' in d and d.get('id'): D[d['id']]=d
def show(d): print(f"{d['id']} [{d.get('date')}] {d['file']}:{d.get('line')}\n  C: {d.get('point') or d.get('claim') or d.get('finding') or ''}\n  Q: {d['quote']}")
if __name__=='__main__':
    if sys.argv[1]=='-s':
        n=0
        for d in sorted(D.values(),key=lambda d:str(d.get('date'))):
            t=json.dumps(d,ensure_ascii=False)
            if all(re.search(p,t,re.I) for p in sys.argv[2:]): show(d);n+=1
            if n>60: print('MORE');break
    else:
        for a in sys.argv[1:]:
            m=re.match(r'(.*?)(\d+)\.\.(\d+)$',a)
            ids=[m[1]+str(i).zfill(len(m[2])) for i in range(int(m[2]),int(m[3])+1)] if m else [a]
            for i in ids:
                i='WRITE-UP-'+i if re.match(r'Q\d',i) else i
                show(D[i]) if i in D else print(i,'MISSING')
