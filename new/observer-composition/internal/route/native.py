"""Standalone native graphs, including an authenticated orthogonal role channel."""
from pathlib import Path
import itertools as it
import json,subprocess,os,hashlib,tempfile
from check import wiring
from switch import route,read,normalize

def setup(n,shift):
    names=['p1','p3','p5','p8']+['d'+str(i) for i in range(n)]
    ns=len(names)
    pairs=list(it.combinations(range(n),2))
    columns=['r'+str(i) for i in range(1+n+len(pairs))]
    names+=columns+['s'+str(i) for i in range(len(columns))]
    M=[[0]*len(names) for _ in names]
    def edge(i,j):M[i][j]=M[j][i]=1
    for i in range(3):edge(i,i+1)
    for i in range(4,ns,2):edge(i,i+1)
    labels=[shift]+[0]*(n-1)+[int(i^1==j) for i,j in pairs]
    for j,b in enumerate(labels,1):
        if b:edge(ns,ns+j)
    for i in range(len(columns)):edge(ns+i,ns+i+len(columns))
    assert len(names)<=64
    body=['model Roles {',' port ['+','.join(names)+']',' compare = '+json.dumps(M),'}',
          'p2 = turn(p3,p1)','p4 = other(p1,p5)']
    for i in range(1,1<<n):
        l=i&-i
        term=f'other(m{l},m{i^l})' if l!=i else f'd{i.bit_length()-1}'
        body.extend([f'm{i} = '+term,f'h{i} = other(m{i},p1)',f'g{i} = other(h{i},p8)'])
    # Actual role labels 3 and 5 have one quadratic term each.
    for j,a in enumerate([3,5]):
        p,q=[i for i in range(n) if a>>i&1]
        off=1+n+pairs.index((p,q))
        body.append(f'k{j} = other(other(r{p+1},r{q+1}),other(p1,r{off}))')
        body.append(f'b{j} = other(r0,k{j})')
    body.append('center = other(r0,other(p1,p8))')
    assert sum(row.count("other(") for row in body)==3*((1<<n)-1)-n+11
    return names,body

def graph(n,mode,shift,short=False):
    U,V,z,ops=wiring(n,mode)
    names,body=setup(n,shift)
    if short:
        z={}
    # Fixed address a, and two candidate v. Single interaction even on restoration.
    def pair(key,A,B,C):
        act=[('p3','sel')]+route({0:'sel'},{0:A},'left','p1')+[('p3','sel')]
        Y=route(dict(enumerate(key)),dict(enumerate(B)),'right','p1')
        call=read('left','right','result','p1','p2',False)
        norm=normalize('right','result','p2','p3','p5','p8')
        clean=[]
        for b in [0,1]:
            flip=[('p3','result')] if b==0 else []
            clean+=flip
            for j,x in enumerate(key):
                m={'x':x,'y':'result','3':'p3','5':'p5','8':'p8'}
                prod=[(m[l],'sel') for l in '3x5y585x5y385']
                r=route({0:'sel'},{0:(C if b else B)[j]},'right','p1')
                clean+=prod+r[::-1]+prod[::-1]
            clean+=flip
        return act+Y+call+norm+clean+act[::-1]
    answer=[];role=[];actual=[];expected=[]
    steps=0
    def run(chart,W):
        nonlocal steps
        for a,x in W:
            steps+=1
            body.append(f'q{steps} = turn({chart[a]},{chart[x]})')
            chart[x]=f'q{steps}'
    for j in range(2):
        profile={f'p{i}':f'p{i}' for i in [1,2,3,4,5,8]}
        profile.update({p:p if p.startswith(('g','h','p')) else 'p1' for p in z})
        profile.update(dict(left='p1',right='p1',reply='p1'))
        if short:
            profile.update(dict(y2='p2' if j else 'p1',y4='p1' if j else 'p2',sel='p1',
                g1='g1',h2='h2',h3='h3',h4='h4',h5='h5',result='p1'))
            ops=pair(['y2','y4'],'g1',['h2','h4'],['h3','h5'])
        else:
            for address,wires in [(1,U),(2 if j else 4,V)]:
                for i,x in enumerate(wires):profile[x]='p2' if address>>i&1 else 'p1'
        start=profile.copy()
        run(profile,ops)
        if short:
            profile['reply']=profile.pop('result')
            start.pop('result')
        answer.append(profile['reply'])
        # The acquired bit chooses the role query. Obtain its complement on a paid blank.
        profile.update(dict(view='p1',result='p1',sel='p1',center='center',
                            k0='k0',k1='k1',b0='b0',b1='b1'))
        negate=[('reply' if c=='x' else 'p'+c,'view') for c in 'x35x5x']
        run(profile,negate+pair(['view','reply'],'center',['k0','k1'],['b0','b1'])+negate[::-1])
        role.append(profile['result'])
        start.update(dict(view='p1',sel='p1',result='p2' if 1^j^shift else 'p1',
                          reply='p2' if j else 'p1'))
        for k in start:
            if start[k]!=profile[k]:expected.append(start[k]);actual.append(profile[k])
    for k,L in [('answer',answer),('role',role),('back',actual),('expect',expected)]:
        body.append('case '+k+' = ['+','.join(L)+']')
    body+=['read choice = compare(p1,answer)','read result = compare(p1,role)',
           'read z = other(choice,choice)','refute force(z,0,choice,0)','refute force(z,0,choice,1)',
           'read equal = other(choice,result)',f'prove force(z,0,equal,{1^shift})']
    for i,a in enumerate(names):body.append(f'read ck{i} = other(compare({a},back),compare({a},expect))')
    return ('\n'.join(body)+'\n').encode(),steps//2,len(names),len(actual)
def study():
    out=[]
    with tempfile.TemporaryDirectory() as tmp:
        for n,mode,shift,short in [(4,'double',0,True),(4,'double',1,True),
                (4,'direct',0,False),(4,'inverse',1,False),(6,'double',0,False)]:
            code,steps,N,K=graph(n,mode,shift,short)
            assert code.count(b'turn(')==2*steps+1
            path=Path(tmp)/'Program.obl'
            path.write_bytes(code)
            if short:Path(f'Roles{shift}.obl').write_bytes(code)
            run=subprocess.run([os.environ['B'],'run',str(path)],capture_output=True,text=True)
            assert run.returncode==0,run.stderr[:2000]
            resp=json.loads(run.stdout)['payload']
            v=resp['result']['values']
            assert v['choice']==[0,1] and v['result']==[1^shift,shift]
            assert all(len(v[f'ck{i}'])==K and not any(v[f'ck{i}']) for i in range(N))
            h=hashlib.sha256(code).hexdigest()
            assert resp['input']['source_sha256']==h
            out.append(dict(n=n,mode='short' if short else mode,shift=shift,stepsPerLane=steps,
                controls=N,observed=K,setupTurns=1,setupOther=3*((1<<n)-1)-n+11,
                finalInspectionPairs=2*N*K,hash=h,inputs=v['choice'],roles=v['result']))
            print(n,out[-1]['mode'],shift,steps,v['choice'],v['result'],flush=True)
    Path('native.json').write_text(json.dumps(out,indent=2)+'\n')
if __name__=='__main__':study()
