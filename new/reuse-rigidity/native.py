"""Build then run the fixed circuits. No modeled value steers native execution."""
from audit import *
import sys,subprocess,hashlib,tempfile,os
def vec(xs):return '['+','.join(map(str,xs))+']'
def model(names,vals,pol):
    return ['model Test {',' port '+vec(names),' compare = '+vec(vec(pol(x,y) for y in vals)for x in vals),'}']
def plus(X):
    if len(X)==1:return X[0]
    k=len(X)//2
    return 'other('+plus(X[:k])+','+plus(X[k:])+')'
def check(key,val):
    return f'prove force({vec([0]*len(val))},0,other({key},{vec(val)}),0)'
def output(s,expect):
    return '\n'.join(s+[check(k,v) for k,v in expect.items()])+'\n',expect
def test(exe,tmp,key,source,expect):
    f=tmp/(key+'.obl')
    f.write_text(source)
    test=subprocess.run([exe,'run',f],capture_output=True,text=True,timeout=240)
    assert test.returncode==0,(key,test.stderr[:250],test.stdout[:170])
    result=json.loads(test.stdout)['payload']
    assert result['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
    v=result['result']
    if key=="Omit":assert not v["judgments"] and len(expect)==432
    else:assert v["all_satisfied"] and v["judgments"]
    for k,w in expect.items():assert v['values'][k]==w,(k,v['values'][k],w)
    print(key,len(v['judgments']),'judgments',sum(map(len,expect.values())),'checked read positions',len(source),'bytes')
    return v['values']

from routing import run,modes,omissions
def delta(a,x):return f'other(turn({a},{x}),{x})'
def word(V,a):return plus([V[i] for i in ones(a)]) if a else 'nil'
def lifted(R,double):
    A=table(R);n=len(R);E=axes(n)
    names=['l'+str(i) for i in range(n)]
    if double:names+=['r'+str(i) for i in range(n)]
    s=model(names,range(len(names)),lambda i,j:int(i//n==j//n)*polar(A,E[i%n],E[j%n]))
    s+=['nil = other(l0,l0)']
    for i,e in enumerate(E):s.append(f'dual{i} = '+word(names,A.index(e)))
    return A,n,E,names,s
def restore(n,live):
    return plus([delta(f'dual{i}',live) for i in range(n)])
def protocol(R):
    A,n,E,N,s=lifted(R,True)
    expect={};one=(1<<n)-1
    for i in set(E+list(map(H,E))):
        s.append(f'site{i} = '+word(N,i+(i<<n)))
    def audit(tag,ids,values):
        s.append('case '+tag+' = '+vec(ids))
        for i in range(n):
            k=tag+'b'+str(i)
            s.append(f'read {k} = compare(dual{i},{tag})')
            expect[k]=[v>>i&1 for v in values]
    probes=json.loads(Path('data/coupling.json').read_text())[(n-6)//2]['selectors']
    done=dict(zip(E,N));todo=E.copy()
    for i,v in enumerate(todo):
        for w in todo[:i]:
            if polar(A,v,w) and v^w not in done:
                name=f'pos{v^w}'
                s.append(f'{name} = produce({done[v]},{done[w]})');done[v^w]=name;todo.append(v^w)
    assert all(A.index(z) in done for x in probes for z in (x,one^x))
    for tag,(F,G,D) in modes(n).items():
        def stage(key,x,y):
            mid=[]
            for i,f in enumerate(F):
                name=key+'p'+str(i);mid.append(name)
                s.append(name+' = turn('+done.get(A.index(x),word(N,A.index(x)))+','+delta('site'+str(f),y)+')')
            dest=[]
            for i,(g,w) in enumerate(zip(G,D)):
                name=key+'q'+str(i);dest.append(name)
                s.append(name+' = '+delta('site'+str(g),word(mid,w)))
            s.append(key+' = '+plus(dest))
        ids=[];vals=[]
        for i,y in enumerate(E):
            for x in [one,3,one^3]:
                k=tag+'x'+str(x)+'i'+str(i)
                stage(k,x,'dual'+str(i))
                w=run(F,G,D,x,y)
                ids.append(k);vals.append(w)
                if x==3:
                    s.append(k+'in = '+restore(n,k))
                    stage(k+'again',x,k+'in')
                    ids.append(k+'again');vals.append(run(F,G,D,x,w))
            k0,k1,k2,k3=ids[-4:]
            s.append(f'{k0}chk = '+plus([k0,k1,k3]))
            ids.append(k0+'chk');vals.append(vals[-4]^vals[-3]^vals[-1])
        audit(tag+'run',ids,vals)
        ids=[];vals=[]
        for x in probes:
            for i,v in enumerate(E):
                y=A[v]
                k=tag+'cert'+str(x)+'i'+str(i)
                stage(k+'a',x,N[i])
                stage(k+'b',one^x,N[i])
                ids.append(f'other({k}a,{k}b)')
                vals.append(run(F,G,D,x,y)^run(F,G,D,one^x,y))
        # T has physical basis inputs. Read every residual using positive fixed axes.
        resid=[f'other({a},{word(N,y+(y<<n))})' for a,y in zip(ids,list(R)*len(probes))]
        s.append('case '+tag+'bound = '+vec(resid))
        for i in range(n):
            k=tag+'certified'+str(i)
            s.append(f'read {k} = compare(l{i},{tag}bound)')
            expect[k]=[polar(A,E[i],a^y) for a,y in zip(vals,list(R)*len(probes))]
    return output(s,expect)

def soup(d):
    # A determinant block is the sum of the reference and complementary-triples cubics.
    a=set(axes(6))
    for j in ones(d):
        J=[1<<i for i in list(combinations(range(5),3))[j]]+[32]
        a.symmetric_difference_update(J+[sum(J)^x for x in J])
    return sorted(a)
def false_bank():
    A,n,E,N,s=lifted(small,False)
    trials=json.loads(Path('data/six.json').read_text())
    expect={};errors={}
    selected=[t for t in trials['trials'] if t['fail'] or t['positive']]
    # Produce every challenge from the same six positive names by actual legal additions.
    done=dict(zip(E,N));todo=E.copy()
    for i,v in enumerate(todo):
        for w in todo[:i]:
            if polar(A,v,w) and v^w not in done:
                name=f'pos{v^w}'
                s.append(f'{name} = produce({done[v]},{done[w]})');done[v^w]=name;todo.append(v^w)
    assert len(done)==36
    for t in selected:
        d=t['code']
        for j,(x,y,z) in enumerate(trials['positive']+[[18,1,39]]):
            k=f'c{d}t{j}'
            terms=[]
            for l,v in enumerate(soup(d)):
                part=k+'p'+str(l)
                s.append(part+' = '+delta(word(N,v),done[x]))
                terms.append(part)
            def mult(src):return plus([delta(h,src) for h in terms])
            s.append(k+'a = '+mult(done[y]))
            s.append(k+'in = '+restore(n,k+'a'))
            s.append(k+'b = '+mult(k+'in'))
            s.append(f'case {k}v = [{k}a,{k}b,other({k}a,{k}b)]')
            s.append(f'read {k} = compare({done[z]},{k}v)')
            opx=op(t['ops'],A[x])
            w=apply(opx,A[y]);w2=apply(opx,w)
            expect[k]=[polar(A,z,v) for v in (w,w2,w^w2)]
            errors.setdefault(d,[]).append(expect[k][2])
        assert any(errors[d][:2])==bool(t['fail'])
        if d in (656,800):assert errors[d][-1]
        if t['positive']:assert not any(errors[d])
    return output(s,expect)
def main():
    B=os.environ['B']
    with tempfile.TemporaryDirectory() as t:
        tmp=Path(t)
        for key,gen in [('Six',lambda:protocol(small)),('Eight',lambda:protocol(big)),('Cubic',false_bank)]:
            source,expect=gen()
            f=Path('native/'+key+'.obl')
            if '--write' in sys.argv:f.write_text(source)
            assert f.read_text()==source
            result=test(B,tmp,key,source,expect)
            if key=='Cubic':
                pairs=Counter((result[k][2],result[k[:-1]+'1'][2]) for k in expect if k.endswith('0'))
                print('Cubic residuals',sorted(pairs.items()),'after charge 656,800',result['c656t2'][2],result['c800t2'][2])
            h=tmp/'Reverse.obl';h.write_text(source.replace('prove force','refute force',1))
            p=subprocess.run([B,'run',h],text=True,capture_output=True,timeout=240)
            assert p.returncode==2 and not json.loads(p.stdout)['payload']['result']['judgments'][0]['satisfied']
        for key in ('Omit','Shadow'):
            test(B,tmp,key,Path('source/origin/'+key+'.obl').read_text(),omissions() if key=="Omit" else dict(actual=[1,0,1,0,0]))
if __name__=='__main__': main()
