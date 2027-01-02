"""Sharp control on the same two occupied endpoints. Ideal difference panels are a separate tariff."""
from functools import lru_cache
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path
from itertools import product
import csv,json,math,sys
sys.path.insert(0,'../28')
from rigidity import O,B,V,E,sign
def turn(a,x):return x^(B[a][x]*a)
def act(pair,cmd):
    u,v=pair
    if cmd=='L':return u,turn(u,v)
    if cmd=='R':return turn(v,u),v
    if cmd=='P':return turn(1,u),v
    return turn(cmd,u),turn(cmd,v)
def mask(xs):return sum(1<<x for x in xs)
M=mask(O)
flip={i:(mask(x for x in V if B[i][x]and not x&i),mask(x for x in V if B[i][x]and x&i))for i in E}
def move(s,i):
    a,b=flip[i]
    return (s&~(a|b))|((s&a)<<i)|((s&b)>>i)
hit=sum(flip[1])
@lru_cache(None)
def free(s,b):
    n=s.bit_count()
    if n<=1:return True
    if n>2**(b+1):return False
    y,z=s&hit,s&~hit
    if y and z:return free(y,b) and free(z,b)
    return b>0 and any(free(move(s,i),b-1)for i in E if move(s,i)!=s)
@lru_cache(None)
def ok(s,b,t):
    n=s.bit_count()
    if n<=1:return 0
    if n>2**min(t,b+1):return -1
    y,z=s&hit,s&~hit
    if y and z and ok(y,b,t-1)>=0 and ok(z,b,t-1)>=0:return 256
    if b:
        for i in E:
            if move(s,i)!=s and ok(move(s,i),b-1,t)>=0:return i
    return -1
def weighted(cost,limit):
    @lru_cache(None)
    def win(s,b):
        n=s.bit_count()
        if n<=1:return True
        if b<1 or n>2**((b+cost)//(cost+1)):return False
        y,z=s&hit,s&~hit
        if y and z and win(y,b-1) and win(z,b-1):return True
        return any(win(move(s,i),b-cost)for i in E if move(s,i)!=s)
    assert not win(M,limit)
    total=win.cache_info().currsize;win.cache_clear()
    return total
def programs():
    assert not free(M,11)
    size=free.cache_info().currsize;free.cache_clear()
    bills=[weighted(1,18),weighted(2,30)]
    assert ok(M,12,7)==256
    words={}
    # h is the actual difference between the virtual turning-only left operand and the actual one.
    def make(s,b,t,h,word,bits,pre):
        i=ok(s,b,t)
        assert i>=0
        if i==0:
            assert s.bit_count()==1
            x=s.bit_length()-1
            for j in reversed(pre):x=turn(j,x)
            assert x not in words
            words[x]=(word,bits)
            return x
        if i==256:
            child=[None,None]
            for j,z in enumerate([s&~hit,s&hit]):
                k=j^B[1][h]
                child[k]=make(z,b,t-1,h^k,word+['P'],bits+str(k),pre)
            return ['P',*child]
        return [i,make(move(s,i),b-1,t,turn(i,h),word+[i],bits,pre+[i])]
    tree=make(M,12,7,0,[],'',[])
    assert len(words)==len(set(v[1]for v in words.values()))==120
    assert max(len(w)-len(b)for w,b in words.values())==12 and max(len(b) for _,b in words.values())==7
    ok.cache_clear()
    fixed=[2,4,8,2,16,32,2,64,4,128,8,2]
    W={0};word=[]
    for i in [None]+fixed:
        if i:
            word.append(i);W={turn(i,x)for x in W}
        if 1 not in W:
            word.append('P');W|={x^1 for x in W}
    assert len(W)==256 and word.count('P')==8
    traces=set()
    rows=[]
    for u in O:
        for program in [word,words[u][0]]:
            signature=None
            for v in O:
                p=(u,v);bits=''
                for cmd in program:
                    q=act(p,cmd)
                    if cmd=='P':
                        delta=p[0]^p[1]^q[0]^q[1]
                        assert delta in [0,1]
                        bits+=str(delta)
                    p=q
                if signature is None:signature=bits
                assert signature==bits
                for cmd in reversed(program):p=act(p,cmd)
                assert p==(u,v)
            if program is word:traces.add(signature)
            else:
                assert signature==words[u][1]
                rows.append([u,signature,len(program)-len(signature),len(signature),' '.join(map(str,program))])
    assert len(traces)==120
    with open('data/paths.csv','w',newline='')as f:
        out=csv.writer(f,lineterminator='\n');out.writerow(['left','record','shared','tap','commands']);out.writerows(rows)
    print('No eleven-turn protocol,',size,'candidate calls. Adaptive 7/12, fixed 8/12. 28800 acquisitions and actual rollbacks.')
    return dict(bills=bills,fixed=word,tree=tree,nodes=size,histogram=sorted(Counter((row[2],row[3])for row in rows).items()))
def menus():
    sets=[set(),set(),set()]
    fibers=[Counter(),Counter(),Counter()]
    seen={1};queue=[1];words={1:[]}
    for a in queue:
        for j in E:
            y=turn(j,a)
            if y not in seen:seen.add(y);queue.append(y);words[y]=words[a]+[j]
    assert seen==set(O)
    def key(p):
        u,v=p;x=u^v
        return [x,(x,v if B[u][v]else -1),p]
    quotient=[{}, {}, {}]
    for p in product(O,repeat=2):
        u,v=p
        assert B[u][v]==int(u^v in seen)
        for j,k in enumerate(key(p)):
            sets[j].add(k);fibers[j][u^v]+=1
            for cmd in E+([[],['L','R'],['P']][j]):
                t=act(p,cmd);assert t[0]in seen and t[1]in seen and act(t,cmd)==p
                value=key(t)[j]
                assert quotient[j].setdefault((k,cmd),value)==value
    assert list(map(len,sets))==[256,6856,14400]
    floors=[]
    for S in sets:
        n=len(S)
        floors.append([math.ceil(n/(1+Q(n-1,225**r)))for r in range(1,5)])
    assert floors==[[120,255,256,256],[218,6039,6852,6856],[222,11212,14382,14400]]
    return dict(bounds=floors,anchorPaths=words)
def laws():
    # Same odd index twice versus reset. Each cell counts microcases at the common denominator 120^2.
    rows=[]
    for x in [0,1,2,3,6,33]:
        for z,y in [(0,0),(0,1),(1,2),(2,3)]:
            v=[(B[i][x^z],B[i][x^y])for i in O]
            fixed=[120*v.count((i,j))for i,j in product(range(2),repeat=2)]
            fresh=[sum(a==i for a,b in v)*sum(b==j for a,b in v)for i,j in product(range(2),repeat=2)]
            assert sum(fixed)==sum(fresh)==14400 and sum(fixed[:2])==sum(fresh[:2]) and sum(fixed[::2])==sum(fresh[::2])
            assert sum(fixed[::3])*2-14400==120*sum(sign(B[i][z^y])for i in O)
            rows.append([x,z,y,*fixed,*fresh])
    with open('data/shared.csv','w',newline='')as f:
        w=csv.writer(f,lineterminator='\n')
        w.writerow(['x','z','y',*[l+t for l in ['same','reset'] for t in ['00','01','10','11']]]);w.writerows(rows)
if __name__=='__main__':
    data={**programs(),**menus()};laws()
    Path('data/controller.json').write_text(json.dumps(data,sort_keys=True,separators=(',',':'))+'\n')
    print('All three closed quotients, calibrated contrasts and 24 paired-versus-refreshed tables.')
