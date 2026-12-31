"""Replay the decisive written probes and undo in four realities, including two rival completions."""
from adaptive import *
from native import replay
def generate(D):
    n=D['n'];M=n*n
    (A,R),cov,inv,B,turn,_=bank(n)
    F=[A,R];u=inv[-1]
    I=sum(1<<(i*n+i)for i in range(n))
    ports=A+R[:4];mat=[[B(x,y)for y in ports] for x in ports]
    code=['model Root {',' port ['+','.join('p'+str(v)for v in ports)+']',' compare = '+str(mat),'}','nil = other(p1,p1)']
    def fold(seq):
        if not seq:return 'nil'
        return seq[0] if len(seq)==1 else 'other('+seq[0]+','+fold(seq[1:])+')'
    def val(v):return fold(['p'+str(i)for i in A if i&v])
    code.append('unitx = '+val(u))
    for name,vs in [('none',[0]*4),('valid',[1,1,0,0]),('family',[0,1,0,1])]:
        code.append('read '+name+' = '+str(vs))
    routes=[I,I]
    for j,f in enumerate(F):
        def row(t):
            x,y,c=t
            return sum((B(v,x)&B(v,c)&B(w,y))<<(i*n+k)for i,v in enumerate(f)for k,w in enumerate(f))
        bits=[row(t)for t in D['physical'][:-2]+[D['physical'][-2+j]]]
        H=I^solve([sum(((r>>i)&1)<<k for k,r in enumerate(bits)) for i in range(M)],1<<(M-2))
        assert all(not dot(r,H)for r in bits[:-2])
        assert dot(bits[-2],H)==1-j and dot(row(D['physical'][-2+(1-j)]),H)==1-j
        routes.append(H)
    print('Root',n,'honest and two pivot spoofs',list(map(hex,routes)))
    for t,(x,y,c) in enumerate(D['physical'][-3:]):
        q=next(i for i in range(1,1<<n)if B(i,u)&B(i,x))
        outputs=[];restored=[]
        for j,H in enumerate(routes):
            k='k'+str(t)+'r'+str(j)+'z'
            def put(term):
                r=k+str(len(code));code.append(r+' = '+term);return r
            def delta(a,m):return put('other('+m+',turn('+a+','+m+'))')
            roots=['p'+str(v)for v in F[j%2]]
            xx,yy,qq=map(lambda v:put(val(v)),[x,y,q])
            pulse=[delta(xx,delta(qq,delta('unitx',delta(v,yy)))) for v in roots]
            terms=[];undo=[]
            for i,v in enumerate(roots):
                w=v
                visits=[a for m,a in enumerate(pulse)if H>>(i*n+m)&1]
                for a in visits:w=put('turn('+a+','+w+')')
                mark=put('other('+delta(qq,v)+','+delta(qq,w)+')')
                for a in visits[::-1]:w=put('turn('+a+','+w+')')
                terms.append(delta(w,delta('unitx',mark)))
                undo.append(put('other('+v+','+w+')'))
            outputs.append(fold(terms));restored.append(fold(undo))
        def block(key,v):code.append('case '+key+' = ['+','.join(v)+']')
        key=['choice','low','high'][t]
        block(key+'bank',outputs);block(key+'undo',restored)
        code.append('read '+key+' = compare('+val(c)+','+key+'bank)')
        code.append('prove force(none,0,compare('+val(c)+','+key+'undo),0)')
    code+=['read last = other(low,change(choice,other(low,high)))',
           'refute covers([choice],family)','prove force(valid,1,other(choice,family),0)',
           'prove force(none,0,other(valid,other(choice,last)),0)']
    return ('\n'.join(code)+'\n').encode()
if __name__=='__main__':
    for D in json.loads(Path('certificates/adaptive.json').read_text()):
        p=Path('Root%d.obl'%D['n'])
        body=generate(D)
        if '--write' in sys.argv:p.write_bytes(body)
        assert p.read_bytes()==body
        replay(p)
