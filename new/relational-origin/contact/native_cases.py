"""Branches are absent in all five dataflow lists. Only the comparison audit reads outputs."""
from compiler import fixed,path,short,toggle,reverse
from gate import vec,run,emit
def fixture():
    ports=['a','x','b','c','d','u','v','w','i','j','k','m','n','p','s','t']
    # Separate control choices with dual readers and the source/target plane.
    M=[[0]*16 for _ in ports]
    for x,y in [(0,1),(0,2),(0,3),(0,4)]+[(i,i+7)for i in range(2,9)]:M[x][y]=M[y][x]=1
    z=['model Plain {',' port '+vec(ports),' compare = '+vec(vec(r)for r in M),'}']
    app=lambda e:emit(z,e)
    cache={}
    def ask(i,x):
        if (i,x)not in cache:cache[i,x]=app(f'compare({i},{x})')
        return cache[i,x]
    def play(v,w):
        v=v.copy()
        for i,j,_ in w:v[j]=app(f'turn({v[i]},{v[j]})')
        return v
    def check(u,v):
        for p,q in zip(u,v):
            for i in ports:
                if p!=q:err.append(app(f'other({ask(i,p)},{ask(i,q)})'))
    err=[];proof=[];count=0
    for name,vals,word in [('meet',[i==7 for i in range(8)],None),
            ('vote',[i.bit_count()>=2 for i in range(8)],None),
            ('relay',[i==7 for i in range(8)],path(3)),
            ('echo',[i==7 for i in range(8)],short(3)),
            ('spare',[i in (0,3,4,5)for i in range(8)],None)]:
        f=list(map(int,vals));calls=fixed(f)if word is None else word
        results=[]
        for r in range(8):
            u=['a']+[ports[2+i+(0 if r>>i&1 else 3)]for i in range(3)]+['x']
            v=play(u,calls);count+=len(calls)
            desired=u[:];desired[-1]='turn(a,x)' if f[r]else 'x'
            check(v,desired);results.append(ask('x',v[-1]))
        z.extend([f'read {name} = '+vec(results),f'read expect{name} = '+vec(f)])
        proof.extend(f'prove force({name},{b},expect{name},{b})'for b in [0,1])
    z+=['read defect = '+vec(err),'read same = other(defect,defect)',
        'prove force(same,0,defect,0)','refute covers(meet,vote)','prove covers(relay,echo)']+proof
    out=run(z,'Plain')
    assert not any(out['defect'])
    for s in ['meet','vote','relay','echo','spare']:assert out[s]==out['expect'+s]
    print('native 3-bit 5 lists, 8 settings, turns',count,'zero profile residuals',len(err))
if __name__=='__main__':fixture()
