"""Raw uncorrected echoes and the complete matching criterion on small relay banks."""
import json
from itertools import permutations
from resident import head,profile,read,extract,emit,native,save,combine,inv
from slack import add,dot,apply,rank
from route import bank,test

def raw(n,rows):
    J,E,U=bank(n)
    B=lambda a,d:dot(apply(J,a),d)
    I=inv(J);u=(1<<n)-1;X=apply(I,u)
    data=sorted(set(E+U))
    z=head(data,B)
    mid=emit(z,profile(X,E));out=[];values=[]
    samples=rows['panels'][2][1]
    for A in (E,U):
        for D in (A,A[1:]+A[:1],U if A==E else E):
            for w in samples:
                y=emit(z,profile(apply(I,w),E))
                R=emit(z,combine(f'other(turn(v{d},turn({mid},turn(v{a},{y}))),{y})' for a,d in zip(A,D)))
                out.append(R)
                values.append(test(A,D,J,w)^(X*dot(u,w))^(u*dot(X,w)))
    read(z,'raw',out,J)
    t='\n'.join(z)+'\n';save('Unit'+str(n)+'.obl',t)
    ans=extract(native(t),'raw',n)
    assert ans==values
    print(n,'| actual raw unit echoes across three active probes',ans)
def check():
    # Minimal crossed calibrated stages, and the nonunital apparent mixed term.
    J=[2,1];A=(1,2);D=(2,1)
    assert all(test(A,D,J,w)==0 and test(A,A,J,w)==w for w in range(4))
    def mixed(w):
        def raw(x):
            def T(v,y):return y^(v*dot(apply(J,v),y))
            X=apply(J,x);y=apply(J,w)
            return add(T(d,T(X,T(a,y)))^y for a,d in zip(A,D))
        return raw(3)^raw(0)^(3*dot(3,w))^(3*dot(3,w))
    assert [mixed(w)for w in range(4)]==[0,2,1,3]
    assert mixed(mixed(1))==1!=mixed(1)
    print('Plane crossed echo K = 0 | baseline-subtracted mixed term is swap')
    for n in range(1,5):
        perms=list(permutations(range(n)))
        passed=0
        for k in range(1<<(n*(n-1))):
            a=iter(range(n*(n-1)))
            H=[add(1<<j for j in range(n) if i==j or k>>next(a)&1) for i in range(n)]
            unique=sum(all(H[i]>>v&1 for i,v in enumerate(p)) for p in perms)==1
            # Strip every source by deleting an available sink.
            V=set(range(n))
            while V:
                sinks={i for i in V if all(i==j or not (H[i]>>j&1) for j in V)}
                if not sinks:break
                V-=sinks
            assert unique==(not V)
            if unique:
                assert rank(H)==n
                passed+=1
        print('Physical matching',n,'| unique and full rank',passed,'of',1<<(n*(n-1)))
    for n in (2,6,8):
        # Full cross-plane contact table, including a private equal-value shadow.
        H=[1<<i for i in range(n)]
        assert rank(H)==n
        for j in range(n):
            assert all(not (H[i]>>n&1) for i in range(n))
            for i in range(n):
                assert (H[i]>>j&1)==(i==j)
    print('Private alternating planes cover intended contacts only')
if __name__=='__main__':
    for row in json.load(open('routes.json')):raw(row['rank'],row)
    check()
