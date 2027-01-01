"""Replay and audit all closed requests. Every native judgment is inverted separately."""
import json, re, sys, io, tempfile, argparse, zipfile, subprocess as sp
from concurrent.futures import ThreadPoolExecutor
from collections import Counter,defaultdict
from eight import *
if not __debug__:raise RuntimeError('Assertions must be enabled')
def dump(x):
    return json.dumps(x,sort_keys=True,separators=(',',':')).encode()
def record(path,data,write):
    if write:(BASE/path).write_bytes(data)
    assert (BASE/path).read_bytes()==data,path
def run(exe,path,src,bad=()):
    path.write_bytes(src)
    proc=sp.run([exe,'run',path],capture_output=True)
    assert proc.returncode==(2 if bad else 0),(path,proc.returncode,proc.stderr[:300],proc.stdout[:200])
    data=json.loads(proc.stdout)['payload']
    assert data['input']['source_sha256']==digest(src)
    result=data['result']
    assert tuple(j['index'] for j in result['judgments'] if not j['satisfied'])==tuple(bad),(path,bad)
    return result
def trial(exe,src,label,fail=()):
    with tempfile.TemporaryDirectory() as tmp:
        path=BASE.__class__(tmp)/(label+'.obl')
        res=run(exe,path,src,fail)
        flips=[]
        js=list(re.finditer(rb'^(prove|refute)\b',src,re.M))
        assert len(js)==len(res['judgments'])>0
        for i,m in enumerate(js):
            inv=src[:m.start()]+(b'prove' if m[0]==b'refute' else b'refute')+src[m.end():]
            bad=sorted(set(fail)^{i})
            other=run(exe,path,inv,bad)
            assert other['values']==res['values']
            flips.append(digest(inv))
        return res,dict(label=label,bytes=len(src),src=digest(src),values=digest(dump(res['values'])),
                        failed=list(fail),flips=flips)
def rank(v):
    basis={}
    for x in v:
        while x:
            i=x.bit_length()-1
            if i not in basis:
                basis[i]=x
                break
            x^=basis[i]
    return len(basis)
def word(v,s):
    c=coords(v)
    return dict(kind='word',phase=2*s,x=''.join(map(str,c[::2])),z=''.join(map(str,c[1::2])),sign=s)
def verify(g,r,a):
    assert r['space']==dict(generated_profiles=256,ports=8,rank=8)
    V=r['values']
    t,m,w,f=g.t,g.mode,g.seq,g.fault
    roots=initial(t)
    def grade(n,x):
        assert V[n]['answers']==[B(x,y) for y in roots],(n,x,V[n])
    bank=roots[:]+[3]
    s=[0]*8+[cross(*roots[:2])]
    for i in range(8):assert V[f'w{i}']==word(bank[i],0)
    assert V['joined']==word(3,s[8])
    grade('junction',3)
    bank[8]^=64;s[8]^=cross(3,64)
    grade('mobile',67)
    assert V['mobileWord']==word(67,s[8])
    def shear(k,i,j):
        assert B(bank[i],bank[j])==V[f'gate{k}']==1
        s[j]^=s[i]^cross(bank[j],bank[i])^(cross(bank[i],bank[i]) if k>=5 else 0)
        bank[j]^=bank[i]
        assert rank(bank)==8
        grade(f'role{j}i{k}',bank[j])
        assert V[f'live{j}i{k}']==word(bank[j],s[j])
    for k,(i,j) in enumerate(OPEN[t]):shear(k,i,j)
    assert bank==TARGET[t] and s[7]==a['entry']
    assert [bank[i] for i in SLOT[t]]==H
    A=SLOT[t][0]
    W=word(164,s[7]^s[A]^cross(bank[7],36))
    if m!='temporal':
        grade('witnessGrade',164)
        assert V['witnessWord']==W and a['W']==W['sign']
    if m=='implicit':assert V['link0']==word(0,0)
    l=len(ENC[t])
    y=roots[:];stale=[];mask=0;defect=0
    assert len(g.events)==2*l+9 and a['grades'][0]==128
    for k,(i,j) in enumerate(g.events,1):
        before=rows(y)
        hit=B(y[i],y[j])
        assert hit==V[f'edge{k}']==int(k!=l+5)
        if hit:y[j]^=y[i]
        grade(f'rail{j}v{k}',y[j])
        G=V[f'G{k}']
        assert G['adjacency']==rows(y) and rank(rows(y))==8 and G['distinct_roles']==8
        if k==l:
            assert [y[p]^63 for p in IMAGE[t]]==H
            grade('shift',63)
            for p,h in enumerate(H):grade(f'actor{p}',h)
        if l<k<=l+9:
            b=k-l
            p=ord((w[:4]+'E'+w[4:])[b-1])-65
            q=SLOT[t][p]
            assert i==IMAGE[t][p] and j==7
            assert V[f'h{b}']==V[f'live{b}']==B(bank[q],bank[7])==hit==((before[i]>>7)&1)
            assert V[f'stale{b}']==B(roots[i],roots[7])
            if V[f'stale{b}']!=hit:stale.append(b)
            if hit:
                bad=int(f==b-1-int(b>5))
                defect^=bad;mask^=63
                s[7]^=s[q]^cross(bank[7],bank[q])^bad
                bank[7]^=bank[q]
            else:assert G['adjacency']==before
            assert y[7]^mask==bank[7]==a['grades'][b] and rank(bank)==8
            for key,v in [('mask',mask),('raw',bank[7]),('target',bank[7])]:grade(key+str(b),v)
            assert V[f'out{b}']==word(bank[7],s[7])
            if m=='implicit':assert V[f'link{b}']==word(0,defect)
    assert y==roots and bank==TARGET[t]
    assert V['predicted']==a['predicted']==negative(w)
    assert V['observed']==a['sign']==s[7]
    assert V['packet']==[1,1,negative(w),s[7],int(f>=0),1,1,1]
    if m=='implicit':assert V['rebuiltChild']==W
    if m!='temporal':
        assert V['relation']==word(0,s[7]) and V['closeRelation']==word(0,0)
    s[7]=0
    assert V['fixed']==word(128,0)
    for k,(i,j) in enumerate(reversed(OPEN[t]),5):shear(k,i,j)
    assert bank==roots+[67] and s[:8]==[0]*8
    grade('childBack',3)
    assert V['backWord']==V['joined'] and V['release']==word(0,0)
    for i in range(8):
        if not g.x[i].startswith('p'):grade(g.x[i],roots[i])
        assert V[g.w[i]]==word(roots[i],0)
    return dict(stale=stale,two=V['twoCut'],four=V['fourCut'],packet=V['packet'])
def main():
    p=argparse.ArgumentParser()
    p.add_argument('exe')
    p.add_argument('--write',action='store_true')
    p.add_argument('--jobs',type=int,default=4)
    args=p.parse_args()
    cases={}
    for line in (BASE/'audit/routes.jsonl').read_text().splitlines():
        r=json.loads(line)
        cases[r['tag'],r['word'],r['mode'],r['fault']]=r
    assert len(cases)==1584
    def test(arg):
        t,w,m,f=arg
        g=Machine(*arg)
        source=g.run()
        if (w in ('ABCDDABC','ABCDDCBA') and f==-1) or (w=='ABCDDABC' and f==5):
            record('native/'+g.label+'.obl',source,args.write)
        r,rec=trial(args.exe,source,g.label)
        rec.update(verify(g,r,cases[t,w,'terminal' if m=='implicit' else m,f]))
        return rec
    words=tuple(histories())
    assert len(set(words))==len(words)==44
    todo=[(t,w,m,f) for t in 'EU' for w in words for m in MODES for f in range(-1,8)]
    with ThreadPoolExecutor(args.jobs) as pool:receipts=list(pool.map(test,todo))
    record('evidence/native.jsonl',b''.join(dump(row)+b'\n' for row in receipts),args.write)
    table=dict(zip(todo,receipts))
    print(len(receipts),'native sources,',sum(len(r['flips']) for r in receipts),'independent judgment inversions. Every graph, rail, sign, decoded version, live guard and restoration matched.')
    for t in 'EU':
        for distinct in [True,False]:
            ws=[w for w in words if not distinct or len(set(w[:4]))==4]
            c=[table[t,w,'terminal',-1] for w in ws]
            codes=len(set(tuple(v['four']) for v in c))
            missed=sum(r['two']!=negative(w) for r,w in zip(c,ws))
            if distinct:assert len(ws)==codes==16 and missed==0
            print(t,len(ws),'histories,',sum(negative(w) for w in ws),'negative.',codes,'four-cut codes,',missed,'incorrect two-cut predictions,',sum(len(r['stale']) for r in c),'stale guard errors.')
    print('All modes detected all eight single-use faults per history. Implicit rebuilt the same signed W. Native measurements and release are formal word operations.')
if __name__=='__main__':main()
