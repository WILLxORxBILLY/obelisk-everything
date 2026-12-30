"""Exact controls for partial graphs, incompatible branches and inverse requests."""
from fractions import Fraction as F
import csv,json
from pathlib import Path
from itertools import combinations,product,permutations
from collections import deque,Counter
from plans import color

def write(key,data):
    with Path('data/'+key+'.csv').open('w') as f:
        w=csv.DictWriter(f,list(data[0]),lineterminator='\n')
        w.writeheader();w.writerows(data)
def save(key,data):
    Path('data/'+key+'.json').write_text(json.dumps(data,default=str,sort_keys=True,indent=1)+'\n')

def compatible(tags,edges):
    n=len(tags)
    R=[[all(k not in y or y[k]==v for k,v in x.items()) for y in tags] for x in tags]
    while True:
        prev=[r[:] for r in R]
        for a,x,u in edges:
            for b,y,v in edges:
                if a==b and not prev[u][v]:R[x][y]=False
        if prev==R:break
    trans=all(not R[x][y] or not R[y][z] or R[x][z] for x,y,z in product(range(n),repeat=3))
    return R,trans
def classify():
    res={}
    def check(name,tags,edges,want):
        R,trans=compatible(tags,edges)
        ans=color(tags,edges)
        assert (ans and ans['n'])==want
        res[name]=dict(tags=tags,edges=edges,overlap=R,equivalence=trans,minimum=ans)
    check('overlap',[{'p':0,'r':1},{'r':1},{'p':1,'r':1}],[],2)
    check('public',[{'p':0,'r':1},{'p':'disabled','r':1},{'p':1,'r':1}],[],3)
    for name,public,refuse,want in [('phase',True,False,4),('erased',False,False,3),('absent',False,False,2),('refusal',True,True,None)]:
        tags=[{'mark':0},{'mark':1},{'mark':0},{'mark':0}]
        if name=='absent':tags[2:]=[{},{}]
        if public:
            for i,x in enumerate(tags):x['phase']=i//2
        check(name,tags,[('a',0,2),('a',1,3)]+([('a',2,2),('a',3,3)] if refuse else []),want)
    # The unused middle point may be merged either way. Exhaust the ternary menus.
    rows=[]
    for n in [1,2,3,4]:
        cases=bad=gap=0
        for word in product(range(3),repeat=n):
            tags=[{} if i==2 else {'X':i} for i in word]
            for end in product(range(-1,n),repeat=n):
                edges=[('a',i,j) for i,j in enumerate(end) if j>=0]
                R,tr=compatible(tags,edges);bad+=not tr;cases+=1
                if tr:
                    # Does the coarsest forward partition itself have a reversible update?
                    gap+=any(not R[i][j] and R[u][v] for a,i,u in edges for b,j,v in edges)
        rows.append(dict(n=n,graphs=cases,nontransitive=bad,transitive_with_inverse_collision=gap))
    assert rows[1]['nontransitive']==0 and rows[2]['nontransitive']>0
    save('menus',res);write('census',rows)
    print('partial tag and single-letter presentations checked',sum(r['graphs'] for r in rows))
def rings():
    rows=[];cases={}
    for n in range(3,12,2):
        out=[]
        for x in product(range(2),repeat=n):
            same=[i for i in range(n) if x[i]==x[(i+1)%n]]
            assert len(same)%2
            if len(same)==1:out.append(''.join(map(str,x)))
        assert len(out)==2*n
        for i in range(n):
            C=Counter(w[i]+w[(i+1)%n] for w in out)
            assert [C[j] for j in ['00','01','10','11']]==[1,n-1,n-1,1]
        cases[n]=out
        rows.append(dict(n=n,assignments=2**n,best_TV=F(1,n),states=len(out),bits=(len(out)-1).bit_length()))
    write('rings',rows);save('seeds',cases)
    print('odd rings to eleven, exact marginal and minimax checks')
def step(x,m,taps):
    return x//2+((x&taps).bit_count()%2)*(2**(m-1))
def clocks():
    rows=[];registers={}
    for m in range(2,9):
        N=2**m
        for taps in range(1,N,2):
            p=[step(x,m,taps) for x in range(N)]
            v=1;seen=set()
            while v not in seen:
                seen.add(v);v=p[v]
            if len(seen)==N-1:break
        assert len(seen)==N-1 and sorted(p)==list(range(N))
        maps=[list(range(N))]
        for i in range(N-1):maps.append([p[x] for x in maps[-1]])
        assert maps[-1]==maps[0]
        cols=[[x%2 for x in row] for row in maps]
        for d in range(1,N-1):
            assert Counter(zip(cols[0],cols[d]))=={k:N//4 for k in product(range(2),repeat=2)}
        assert cols[-1]==cols[0]
        rows.append(dict(bits=m,taps=taps,dates=N-1,states=N,pairs=(N-1)*(N-2)//2))
        if N<=32:registers[m]=dict(p=p,taps=taps,words=[''.join(str(col[x]) for col in cols) for x in range(N)])
    save('clocks',registers);write('clocks',rows)
    print('pairwise independent rotations verified at 3 through 255 dates')
def timing():
    # target of a fair-start noisy sign at chosen delay, or a reused bit
    rows=[]
    for q,N in product(map(F,['0','1/8','1/4','1/2']),[1,2,3,4,5,6,7,8]):
        rho=1-2*q
        rows.append(dict(q=q,t=N,correlation=rho**N,unlike=(1-rho**N)/2,
                         exact_words=2 if not q else 2**(N+1)))
    write('pulse',rows)
    # q*=2sqrt(3)-3. Compare the prior 12-cycle witness at zero and every third tick.
    src=list(csv.DictReader(Path('../03/data/resonance.csv').open()))
    out=[]
    for j,row in enumerate(src):
        a,b=map(int,row['three_f'].split())
        U=V=(0,0)
        if j%3==1:U=a,b
        if j%3==0:V=a,b
        assert U==(0,0) and (V!=(0,0))==(j%3==0)
        out.append(dict(t=j,U='0 0',V='%d %d'%V,raw=row['three_f']))
    write('alias',out)
if __name__=='__main__':
    classify();rings();clocks();timing()
