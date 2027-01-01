"""One prepared destination and the entire operator, in actual bank coordinates."""
from gates import *
import native
from native import installed,model,image,expr,result,save,verify
import tempfile

def matrix(M,w):
    return [reduce(lambda y,j:T(M,1<<j,y),w,1<<i)for i in range(len(M))]
def main():
    data={};atlas=json.load(open('data/atlas.json'))
    for n in [6,8]:
        d=atlas['R'+str(n)]
        for m,(e,u) in enumerate([(5,1),(1,5)]):
            w=d['words'][d['rows'].index(e)][d['cols'].index(u)]
            assert len(w)==3+m
            # Certify minimality independently of the word atlas.
            G,H=d['g'],d['h']
            level={(1,1)}
            for _ in w:
                assert (e,u) not in level
                level={(T(G,1<<j,i),T(H,1<<j,k)) for j in range(n) for i,k in level}
            data[str(n)+str(m)]=dict(word=w)
            for k,a in [('E',e),('U',u)]:
                b=k+str(n);M,V=installed(b);A=banks()[b]
                assert rank(A)==rank(V)==n
                W=matrix(A,w)
                assert W[0]==a
                target=matrix(A,[2] if a==5 else [])
                parity=rank([v^1<<i for i,v in enumerate(W)])
                assert parity%2==len(w)%2
                assert all(rank([v^1<<i for i,v in enumerate(matrix(A,w[:j]))])%2==j%2 for j in range(len(w)+1))
                data[str(n)+str(m)][k]=dict(out=W,goal=target,rank=parity)
                name='Resident'+b+str(m)
                L=model(name,M)+[f'v{i} = {expr(x)}'for i,x in enumerate(V)]
                for i in range(n):
                    r='v'+str(i)
                    for j,p in enumerate(w):
                        s='z'+str(i)+'q'+str(j)
                        L.append(f'{s} = turn(v{p},{r})')
                        r=s
                    result(L,M,r,image(V,W[i]),'x'+str(i))
                verify(save(name,L))
            assert any(data[str(n)+str(m)][k]['out']!=data[str(n)+str(m)][k]['goal'] for k in 'EU')
            print('prepared',n,e,u,w,'ranks',[data[str(n)+str(m)][k]['rank']for k in 'EU'])
    save_data('resident',data)
    save_data('nativeResident',native.cert)
    print('basis probes',len(native.cert),'fixtures',sum(x['reversed']for x in native.cert.values()),'judgments and inversions')
if __name__=='__main__':
    native.cert={}
    with tempfile.TemporaryDirectory()as d:
        native.tmp=Path(d)/'Resident.obl'
        main()
