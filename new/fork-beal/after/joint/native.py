"""Replay the fixed artifact and four counterfactuals. Recompute named values without parsing .obl syntax."""
import sys,json,tempfile,subprocess,hashlib,re
from pathlib import Path
from collections import Counter
sys.path.insert(0,str(Path(__file__).resolve().parent))
from emit import emit,U,axes,N
from census import G,A,D,F,P,X,turn,walk,lin,dot,tag,d,plus,changebit,loss,save
sha=lambda b:hashlib.sha256(b).hexdigest()
def check_values(v,frame,order):
    read=lambda w,i:v[w][i]
    def bits(w,i,n):
        return sum(read(w+str(j),i)<<j for j in range(n))
    checks=0
    def profile(k,q):
        nonlocal checks
        z=v[k]
        assert z['coord']==q and z['answers']==[dot(lin(G,q),a)for a in axes+frame],(k,q,z)
        checks+=1
    profile('seed',96);profile('unseed',1)
    trace=[];labels=P['records'][8]['labels']
    for i,x in enumerate(X):
        k=str(i);t=tag[x];y=d[x]+64*t;h=dot(x,51);z=x
        profile('s'+k,15*int(P['trace'][i]))
        profile('x'+k,x)
        hit=[]
        for j,a in enumerate(order):
            z0=z;z=turn(a,z);hit.append(int(z!=z0))
            profile('f'+str(j)+'a'+k,z)
            assert read('hit'+str(j),i)==hit[-1]
        assert z==y
        tot=sum(hit)
        assert sum(read(w,i)<<j for j,w in enumerate(['low','mid','high']))==tot
        assert read('mask',i)==read('liveMask',i)==read('deepMask',i)==h
        q=0
        for j,a in enumerate(frame):
            u='n'+k+'k'+str(j)
            b=dot(x,a)
            profile('m'+u,y^b*a);profile('d'+u,b*a)
            qj=b*(a&1)*a;q^=qj
            profile('g'+u,96^qj)
            profile('r'+u,96);profile('u'+u,y)
        profile('pool'+k,x);profile('nested'+k,q)
        assert read('residentAnswer',i)==dot(q,2)
        profile('proj'+k,d[x])
        second=d[d[x]]+64*tag[d[x]]
        profile('second'+k,second);profile('damage'+k,second)
        profile('undo'+k,x);profile('back'+k,d[x])
        assert read('accepted',i)==(second==x) and read('verified',i)==1 and not read('dark',i)
        assert bits('lift',i,10)==y and bits('deep',i,10)==second
        assert bits('projected',i,10)==bits('nextX',i,6)==d[x]
        assert bits('recovered',i,6)==bits('xbit',i,6)==x
        assert bits('nextTag',i,4)==tag[d[x]]
        assert read('key',i)==changebit(x) and read('nextKey',i)==changebit(d[x])
        a=labels[x]
        assert read('served',i)==(a!=0) and read('refused',i)==(a==0) and read('reply',i)==(a==2)
        assert read('transitionA',i)+2*read('transitionB',i)==labels[d[x]]
        for j,r in enumerate(P['records'],1):
            n=(len(r['action'])-1).bit_length()
            for step,p in [('at',x),('then',d[x])]:
                assert bits(step+str(j)+'b',i,n)==r['labels'][p]
        assert bits('phase9b',i,2)==labels[X[(i+1)%N]]
        trace.append(sum(b<<j for j,b in enumerate(hit)))
    return trace,checks

def main(exe,folder):
    exe=Path(exe).resolve()
    src,counts=emit()
    assert Path('Seam.obl').read_text()==src
    print('native CLI',sha(exe.read_bytes()))
    def invoke(s,action='run',code=0):
        f=Path(folder)/'Seam.obl';f.write_text(s)
        q=subprocess.run([exe,action,f],capture_output=True)
        assert q.returncode==code,(q.returncode,q.stderr[:200],q.stdout[:200])
        o=json.loads(q.stdout)['payload']
        assert o['input']['source_sha256']==sha(s.encode())
        return o['result']
    t=invoke(src,'check')
    assert t['cases']==512 and t['ports']==['p'+str(i)for i in range(10)]+['v'+str(i) for i in range(6)]
    prod=sum(t['paid_change_costs'].values())
    assert prod==sum(b['change']for b in counts.values())
    print('source',sha(src.encode()),'bindings',len(t['bindings']),'leaf occurrences',t['leaf_occurrences'],'products',prod)
    q=invoke(src)
    rows=q['judgments'];n=len(rows)
    assert q['all_satisfied'] and all(c['satisfied'] for c in rows)
    trace,m=check_values(q['values'],U,A)
    print('native',n,'claims',Counter(c['head'] for c in rows),m,'profile checks incl. all comparison answers')
    v=q['values']
    refuse=sum(v['refused']);passed=sum(v['accepted'])
    print('healthy refusal',refuse,'erased inverse accepted',passed,'U/w',1-loss(v['accepted']))
    assert (refuse,passed)==(126,28)
    # Each judgment is terminal and nonbinding. Keep the body, append a polarity twin at every site.
    def invert(m):
        a,b=m.groups()
        return m[0]+'\n'+('prove' if a=='refute' else 'refute')+b
    neg=re.sub(r'^(prove|refute)( .*)$',invert,src,flags=re.M)
    r=invoke(neg,code=2)
    assert not r['all_satisfied'] and len(r['judgments'])==2*n and v==r['values']
    for j,c in enumerate(r['judgments']):
        assert c['index']==j and c['satisfied']==(j%2==0)
        assert (c['mode']==rows[j//2]['mode'])==(j%2==0)
        assert c['goal']==rows[j//2]['goal']
    print(n,'polarity twins all fail against same values, original claims all pass')
    # Repeat on the other installed frame with identical instruction body.
    s,_=emit(axes[:6]);assert s.split('}')[1]==src.split('}')[1]
    p=invoke(s);assert p['all_satisfied']
    assert check_values(p['values'],axes[:6],A)==(trace,m)
    w=p['values']
    assert all(w[k]==v[k]for k in ['served','reply','refused','mask','verified','key','nextKey'])
    assert not any(w['residentAnswer']) and sum(v['residentAnswer'])==256
    print('U to E: identical public record and pool coordinates, resident reader differs 256 times')
    # Change the occurrence order, leaving actors, tariff and input fixed.
    def rev(m):
        j=int(m[1]);return m[0].replace('turn(a'+str(A[j])+',','turn(a'+str(A[4-j])+',')
    s=re.sub(r'^f([0-4])a\d+ = turn.*$',rev,src,flags=re.M)
    for j in range(5):
        s=s.replace('hit%d = compare(a%d,'%(j,A[j]),'hit%d = compare(a%d,'%(j,A[4-j]))
    assert s!=src
    p=invoke(s);assert p['all_satisfied']
    alt,m2=check_values(p['values'],U,A[::-1])
    assert m==m2 and trace!=alt
    print('first list reversed: same endpoints, bill and judgments, different hit strings',sum(a!=b for a,b in zip(trace,alt)))
    # Erase auxiliary at the real inverse cut, leaving terminal predictions fixed.
    s=re.sub(r'^(undo\d+ = .*,)f4a(\d+\)+)$',r'\1proj\2',src,flags=re.M)
    assert s!=src and s.count('undo')==src.count('undo')
    r=invoke(s,code=2)
    bad=[c['index']for c in r['judgments']if not c['satisfied']]
    assert bad and r['values']['verified']==v['accepted']
    print('projection substituted in actual inverse, failed indices',bad)
    save('native.json',dict(source=sha(src.encode()),heads=[(c['mode'],c['head'],c['satisfied'])for c in rows],
          tamper=bad,trace=trace,reverse=alt,answer=v['residentAnswer'],accepted=v['accepted'],
          served=v['served'],reply=v['reply'],key=v['key'],mask=v['mask'],nextKey=v['nextKey']))
if __name__=='__main__':
    with tempfile.TemporaryDirectory()as folder:main(sys.argv[1],folder)
