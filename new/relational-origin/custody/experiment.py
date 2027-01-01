"""No timing, wiring or physical sensor. Adjacent cuts are algebraic checks."""
from pathlib import Path
import sys,json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'passage'))
from check import *
from collections import deque
def row(v):return [B[v[W][0]][x]for x,s in v[:-1]]
def blind(v):
    r=row(v)
    return [i for i,b in enumerate(r) if b and all(c or not B[v[i][0]][v[j][0]]for j,c in enumerate(r))]
def hide(v,y):
    pre=[(W,j)for j,b in enumerate(row(v))if b and B[v[j][0]][v[y][0]]]
    return pre+[(y,W)]*(2 if not C[v[y][0]][v[y][0]]else 4)+pre[::-1]+direct
def scripts(t):
    c=3 if t=='E' else 2
    L=dict(detour=late,equal=direct*5,one=direct,relay=relay,
           shift=[(c,A),(c,X),(A,X)]+[(c,A)]*3,
           exchange=swap1,probe=hide(start(t),4),
           prepare=[(pin(t)[0].index(100),0),(A,X),(pin(t)[0].index(100),0)])
    return L
def twin(t):
    banks=[]
    for w in mainwords:
        v=start(t)
        for j,a in enumerate(w):
            if j==4:assert not B[v[pin(t)[0].index(100)][0]][v[X][0]]
            v=trace(v,[(pin(t)[0].index(H[a]),X)])
        banks.append(v)
    assert banks[1]==start(t)
    assert banks[0]==[ (x,s^(ALL if i==X else 0))for i,(x,s)in enumerate(banks[1])]
    return banks[::-1]
def frame(v):
    return [[x,h&1]for x,h in v]
def simulate(t,v,p):
    u=v
    path=[1<<i for i in range(10)];coeff=path[:]
    states=[]
    def rec():
        states.append(dict(values=frame(u),row=row(u),blind=blind(u),path=path[:],coeff=coeff[:],
            gram=[''.join(str(B[x][y]) for y,r in u)for x,s in u]))
    rec()
    for i,j in p:
        u=trace(u,[(i,j)])
        path[j]|=path[i];coeff[j]^=coeff[i]
        rec()
    return states
def audit():
    tables={}
    for t in ROSTER:
        v,f=twin(t)
        assert blind(v)==([4]if t=='E'else [])
        print(t,'cold', [j for j,b in enumerate(row(v))if not b], 'blind',blind(v))
        tables[t]=dict()
        for name,p in scripts(t).items():
            scenes=[simulate(t,u,p)for u in (v,f)]
            risers=[[i for i,(b,d)in enumerate(zip(s['row'],k['row']))if b<d]for s,k in zip(scenes[0],scenes[0][1:])]
            n=next((j+1 for j,h in enumerate(risers) if h),0)
            ok=[trace(u,p)==trace(u,direct)for u in (v,f)]
            assert (not n)==(name in ('shift','one') or (name=='probe'and t=='E'))
            if name=='detour':
                assert ok==[True,False]and risers[1]==([3,8]if t=='E'else [2,8])
            if name!='exchange':assert ok[0]
            if name=='prepare':
                assert n==3 and risers[-1]==[0]and all(ok)
                for cuts in scenes:
                    assert not cuts[1]['blind'] and not cuts[2]['blind']
                    assert cuts[1]['values'][0][0]==(101 if t=='E' else 106)
                assert spectrum(trace(v,p[:1]))==[704]
            if name=='shift':assert ok[1]and scenes[0][2]['values'][A][0]!=36
            for i,j in enumerate(scenes[0][-1]['coeff']):
                assert scenes[1][-1]['values'][i][1]^scenes[0][-1]['values'][i][1]==((j>>X)&1)
            assert all([s['row']==r['row'] for s,r in zip(*scenes)])
            print(t,name,'length',len(p),'first promotion',n or 'none','output X mask',scenes[0][-1]['coeff'][X],'valid on pair',ok)
            tables[t][name]=dict(ops=p,cuts=scenes,first=n,promote=risers,ok=ok)
        # All actual returns at the W-open cut, including the semantic refusal.
        words=Counter()
        for w in WIDE:
            z=v
            for h in w:z=trace(z,[(pin(t)[0].index(H[h]),X)])
            assert z==[v,f][signs(w)]
            words[signs(w)]+=1
        print('Returned X sign classes',sorted(words.items()))
    save('cases.json',json.dumps(tables,separators=(',',':'))+'\n')
def gram(n,num):
    g=[0]*n
    for j,(a,b)in enumerate(combinations(range(n),2)):
        if num>>j&1:g[a]|=1<<b;g[b]|=1<<a
    return g
def moved(g,i,j):
    assert (g[i]>>j)&1
    z=g[:]
    for r in range(len(g)):
        if r!=j and g[i]>>r&1:z[j]^=1<<r;z[r]^=1<<j
    return z
def exposed(g):
    return {i for i in range(1,len(g))if g[0]>>i&1 and g[i]&~g[0]&~1}
def local():
    # All symmetric zero-diagonal tables. No distinctness, marking or rank assumptions.
    for n in range(2,7):
        totals=[0]*4
        for code in range(1<<(n*(n-1)//2)):
            g=gram(n,code);cold=((1<<n)-1)^g[0];e=exposed(g)
            live=(set(bits(g[0]))-e)|{0}
            good=set()
            for i,b in enumerate(g):
                for j in bits(b):
                    z=moved(g,i,j)
                    totals[0]+=1
                    if cold&z[0]:continue
                    totals[1]+=1
                    after=(set(bits(z[0]))-exposed(z))|{0}
                    assert after<=live and (j not in after or i in live)
                    if not j:good.add(i)
                    if j==0 and g[0]==z[0]:totals[2]+=1
                    assert all(not (z[0]>>h&1) or z[h]&~z[0]&~1 for h in e)
                    if i in e:assert j!=0 and g[0]^z[0]==1<<j and g[0]>>j&1
            assert good==set(bits(g[0]))-e
            # Independently align each blind hit into a full row-preserving loop.
            for i in good:
                h=g
                for r in bits(g[i]&~1):h=moved(h,0,r);assert h[0]==g[0]
                z=moved(h,i,0);assert z[0]==g[0] and moved(z,i,0)==h
                totals[3]+=1
        print(n,'positions, writes / admissible / row-invisible W writes / aligned loops',totals)
if __name__=='__main__':
    audit()
    local()
