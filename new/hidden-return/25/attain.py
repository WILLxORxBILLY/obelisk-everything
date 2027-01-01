"""Read the exact Report 24 brackets. Check the finite witnesses with integer/rational arithmetic."""
from fractions import Fraction as F
from pathlib import Path
from math import isqrt
import csv,json
def read(n):return json.loads(Path('../24/data/'+n+'.json').read_text())
def dec(z,d=36,up=False):
    t=z*10**d
    k=t.__ceil__()if up else t.__floor__()
    m=str(abs(k)).zfill(d+1)
    return ('-' if k<0 else '')+m[:-d]+'.'+m[-d:]
def en(lo,hi,d=36):
    assert lo<=hi
    return [dec(lo,d),dec(hi,d,True)]
def bracket(ls):return tuple(map(F,ls))
J=read('exact');S=read('minimax')['scales'][-1]
a,A=bracket(J['alpha']);r,R=bracket(J['R']);c,C=bracket(S['signal'])
u,U=1/R,1/r;b,B=a/R,A/r
assert b>F(1,2) and B<U<c and C<1 and U*B<c*(1-B)
assert 1-B>0 and b>1-c
def quad(x,y):return (1-x*x)*(1-y*y)-x*y
def limit(x,y):
    lo,hi=0,10**39
    assert quad(x,y)<0
    while hi-lo>1:
        k=(lo+hi)//2
        t=F(k,10**39)
        if quad(t*x,t*y)>=0:lo=k
        else:hi=k
    return F(lo,10**39),F(hi,10**39)
def prices():
    k=F(1,2);e=c/16;E=C/16
    prices=dict(C=en(c,C),error=en(e,E),mid=en(k+e,k+E),u=en(u,U),b=en(b,B),
                one=en(F(1,16),F(1,16)),advantage=en(F(1,16)-E,F(1,16)-e),
                cap=en(c*(1-B)/8,C*(1-b)/8),target=en(u*b/8,U*B/8),
                match=en(u*b/(1-b),U*B/(1-B)),classical=en(1/(U+B),1/(u+b)),
                qubit=en(limit(U,B)[0],limit(u,b)[1]))
    for v in prices.values():assert F(v[1])-F(v[0])<=F(2,10**36)
    assert F(prices['classical'][1])<F(9,10)<F(prices['qubit'][0])
    return prices
def balanced(w):
    for k in range(2,len(w)):
        rows=[w[i:i+k].count("B") for i in range(len(w)-k+1)]
        if max(rows)-min(rows)>1:return False
    return True
def swap(w):
    for k in range(2,len(w)+1):
        parts=[w[i:i+k] for i in range(len(w)-k+1)]
        for i,l in enumerate(parts):
            for j in range(i+1,len(parts)):
                v=parts[j]
                if abs(l.count('B')-v.count('B'))<=1:continue
                assert j>=i+k and l[1:-1]==v[1:-1]==l[-2:0:-1]
                return w[:i+k-1]+w[i+k-1:j+1][::-1]+w[j+1:]
    raise ValueError(w)
def product(w):
    a,b,c,d=1,0,0,1
    for x in w:
        if x=='A':a,b=a+c,b+d
        else:c,d=a+c,b+d
    return a,b,c,d
def straight(z,w):
    for ch in w:
        z=(z[0]+z[1],z[1],2*z[2]+z[0]) if ch=='A' else (z[0],z[0]+z[1],2*z[2]+z[1])
    return z
def core():
    rows=list(csv.reader(open('../24/data/words.csv')))[1:]
    x={w:tuple(map(int,z)) for w,_,*z in rows}
    assert len(x)==32767 and list(x)[0]==''
    edges=[];paths={};winner={};sizes=[0]*15;ties=right=left=0
    r0,r1=bracket(S['r']);l0,l1=bracket(S['ell'])
    assert r0+l0<=1<=r1+l1
    for w,(m,n,o,p) in x.items():
        if not w:continue
        assert (m,n,o,p)==product(w)
        idx=(len(w),w.count('B'))
        if idx not in winner or x[winner[idx]][0]<m:winner[idx]=w
        if not balanced(w):
            t=swap(w)
            assert x[t][0]>m or (x[t][0]==m and t<w)
            ties+=x[t][0]==m
            paths[w]=t
        else:
            sizes[len(w)]+=1
            assert n+o>=m
            assert o>r1*m or n>l1*m
            if o>r1*m:right+=1
            if n>l1*m:left+=1
        # Three classical states matching the scaled qubit on the whole small bank.
        # Twice the transitions of the s=t=1/2 realization use integer entries.
        z=straight((1,0,0),w)
        assert sum(z)==2**len(w) and z[:2]==(m,o)
    longest=[]
    for w in paths:
        path=[w]
        while path[-1] in paths:path.append(paths[path[-1]])
        if len(path)>len(longest):longest=path
    assert all(w not in paths for w in winner.values())
    assert product('BBAA')[0]==product('BABA')[0]==5
    assert product('BBAA')[1]+product('BBAA')[2]<5
    for (length,k),w in sorted(winner.items()):
        m,n,o,p=x[w]
        lo=m*a**k/R**length;hi=m*A**k/r**length
        assert 0<lo<=hi<c
        edges.append([w,length,k,m,n,o,n+o-m,*en(lo,hi,19)])
    with open('data/cuts.csv','w') as f:
        wr=csv.writer(f,lineterminator='\n')
        wr.writerow(['word','length','Bcount','11','12','21','slack','signal_lo','signal_hi'])
        wr.writerows(edges)
    return dict(count=len(x)-1,balanced=sum(sizes),byLength=sizes,orderedTies=ties,improved=len(paths)-ties,
                chains=longest,classes=len(edges),right=right,left=left)
def curves():
    # q(AB)-q(BA) for the erased A family and the target, encoded as BA minus AB.
    results=[]
    for w in ['','A','B','AB','BA','BBAA','BABA','ABBA','BAAB','ABBAA','BAABA','A'*40,'B'*40]:
        j=w.count('B');i=len(w)-j
        m,n,o,p=product(w)
        lo,hi=m*u**i*b**j,m*U**i*B**j
        k=F(1,2);l0=1-C/2;h0=1-c/2
        ends=len(w)-len(w.rstrip('B'))
        if not i:z,Z=(l0+c)*b**j-C,(h0+C)*B**j-c
        else:z,Z=-C*(1-b**ends),-c*(1-B**ends)
        def q(z,Z):return en(k+c/16+z/8,k+C/16+Z/8,24)
        results.append(dict(word=w,target=en(k+lo/8,k+hi/8,24),
            latch=q(0,0)if w else en(F(5,8),F(5,8),24),ordered=q(z,Z),
            faithful=q(l0*m/2**len(w),h0*m/2**len(w)),matrix=[m,n,o,p]))
    return results
if __name__=='__main__':
    data=dict(values=prices(),bank=core(),cuts=curves(),parameters=dict(alpha=J['alpha'],R=J['R'],r=S['r'],l=S['ell']))
    Path('data/results.json').write_text(json.dumps(data,indent=2)+'\n')
    print('Balanced selection',data['bank'])
    for name,val in data['values'].items():print(name,*val)
