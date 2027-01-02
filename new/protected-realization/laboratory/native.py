"""Pass actual archived observation signs through the historic comparison reader."""
import sys, subprocess, hashlib, json,csv
from pathlib import Path
reader=Path(sys.argv[1]).resolve()
out=Path(sys.argv[2])
def run(src,filename,rc):
    p=out/filename
    p.write_text(src)
    r=subprocess.run([reader,'run',p],capture_output=True)
    assert r.returncode==rc,(r.stderr[:300],r.stdout[:300])
    d=json.loads(r.stdout)
    a=d['payload']
    assert a['input']['source_sha256']==hashlib.sha256(p.read_bytes()).hexdigest()
    assert d['sha256']==hashlib.sha256(json.dumps(a,sort_keys=True,separators=(',',':'),ensure_ascii=False).encode()).hexdigest()
    assert all(x['satisfied']==(rc==0) for x in a['result']['judgments'])
    print(filename,rc,len(a['result']['judgments']),d['sha256'])
    return a['result']['values']
model=Path('../device/PairSign.obl').read_text().split('}')[0]+'}\n'
bits=[[x>>j&1 for x in range(16)] for j in range(4)]
src=model+''.join('read '+k+' = '+str(x)+'\n' for k,x in zip(('a','b','s','t','one','zero'),bits+[[1]*16,[0]*16]))
src+='read yy = other(a,b)\nread flip = other(b,one)\nread neg = other(a,flip)\nread dbl = other(flip,one)\n'
tests=['refute covers([b,s,t],yy)','prove covers([a,b],yy)','prove force(zero,0,other(yy,neg),1)','prove force(zero,0,other(b,dbl),0)']
v=run(src+'\n'.join(tests)+'\n','Parity.obl',0)
run(src+'\n'.join(('refute' if t.startswith('prove') else 'prove')+' '+t.split(' ',1)[1] for t in tests)+'\n','Rejected.obl',2)
assert v['yy']==[x%2^((x>>1)&1) for x in range(16)]
assert v['b']==bits[1]
files={d['job_id']:d for d in (json.loads(f.read_text()) for f in Path('data').glob('*.json'))}
runs=dict(zip(['M1','K','M2'],sorted(files.values(),key=lambda d:d['metrics']['timestamps']['running'])))
n=0
for fname in ['sweep','quarter']:
    for r in csv.DictReader((out/(fname+'.csv')).open()):
        d=runs[r['run']]
        j=d['pairs'].index([int(r['A']),int(r['B'])])
        for k in (['X0','Y0','X1','Y1'] if fname=='sweep' else ['Double0','Double1']):
            obs=v['b' if k.startswith('X') else 'yy']
            h=d['counts'][int(r['index'+k])]
            # Second implementation uses printed characters and the native truth table.
            got=sum(num*obs[int(s[-1-2*j])+2*int(s[-2-2*j])] for s,num in h.items())
            assert got==int(r['bad'+k])
            n+=1
print('native weighted columns',n)
