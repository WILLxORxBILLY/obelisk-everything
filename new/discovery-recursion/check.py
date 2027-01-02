from chain import *
import failed
def price(a,b,c):
    s=b-c
    g,o=emit(a,b,c)
    assert len(o)==a+c and o[:b]==list(range(a+b+1,a+2*b+1))
    assert o[b:a]==list(range(b+1,a+1))
    n=sum(t=='change' for t,i,j in g)
    assert n==(max((s+2)//2,s-c+1) if s else 0)
    d=[0]*(1+a+b)
    for t,i,j in g:d.append(max(d[i],d[j])+int(t=='change'))
    ok,w=trial(a,b,c);assert ok and w==0
    return [a,b,c,n,len(g)-n,max(d)]
def native_test():
    a=b=8;c=3;g,o=emit(a,b,c)
    T=[int(i>256) for i in range(512)]
    V=[[1]*512]+[[int(i//256==j//8)*(i>>(j%8)&1) for i in range(512)] for j in range(16)]
    S=H+''.join(f'read x{i} = {r}\n' for i,r in enumerate(V))
    for i,(op,l,r) in enumerate(g,17):
        V.append([u^v if op=='other' else u&v for u,v in zip(V[l],V[r])])
        S+=f'x{i} = {op}(x{l},x{r})\n'
    S+=f'read side = {T}\n'
    for j in [-1,8,9,10]:
        fields=','.join(f'x{u}' for k,u in enumerate(o) if k!=j)
        tag='prove' if j<0 else 'refute'
        S+=f'{tag} covers([{fields}],side)\n{tag} derive([{fields}],side)\n'
    # other, change and force certify the final separation under earlier matches
    for i in range(3):
        x=V[o[8+i]]
        S+=f'read twin{i} = {x[256:]+x[:256]}\nd{i} = other(x{o[8+i]},twin{i})\n'
    S+='matches = change(other(x0,d0),other(x0,d1))\n'
    S+=f'read present = {[int(i%256!=0) for i in range(512)]}\n'
    S+='lost = other(present,d2)\nprove force(matches,1,lost,0)\nrefute force(matches,1,d2,0)\n'
    native('Eight',S)
    core=Core()
    r=core('flags',records=list(range(256))*2,targets=T,probes=[V[k] for k in o[8:]])['repair']
    core.close();assert r['minimum']==3
    dump('repair.json',r)
if __name__=='__main__':
    rr=[price(a,b,c) for b in range(1,18) for a in [b,b+3] for c in range(1,b+1)]
    dump('prices.json',rr)
    print(len(rr),sum(1<<r[1] for r in rr),'matched words')
    ok,w=failed.trial(8,8,3);assert not ok
    print('failed terminal, first collision',(w&-w).bit_length())
    native_test()
