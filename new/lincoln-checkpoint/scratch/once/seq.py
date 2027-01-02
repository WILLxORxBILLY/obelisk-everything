# my own code. The bare frame with single acts and choice only by symmetry (SEQUENTIAL-TRACES.md, act form "produce" on an unordered pair).
# There a repeat adds a copy. Here two readings of a repeat are run side by side, on items (not on meanings with counts):
#  copy : a repeat adds an entry | same : a repeat may be performed and adds nothing (decision 2, step 85)
import itertools
def graphs(n):
    E=list(itertools.combinations(range(n),2)); seen=set(); perms=list(itertools.permutations(range(n)))
    ei={e:i for i,e in enumerate(E)}
    pe=[[ei[tuple(sorted((p[a],p[b])))] for a,b in E] for p in perms]
    for m in range(1,1<<len(E)):
        if m in seen: continue
        for q in pe:
            k=0
            for i in range(len(E)):
                if m>>i&1: k|=1<<q[i]
            seen.add(k)
        yield [E[i] for i in range(len(E)) if m>>i&1]
def fixed_acts(vec,B,acts,base):
    """acts that every comparison-keeping permutation of the items fixes. Items with one row are swapped by such a permutation, so a fixed act
    joins two items with no twin; the search is then over rows, each coloured by its number of items."""
    row=[tuple(B(v,b) for b in base) for v in vec]; R=sorted(set(row)); n=len(R); num=[row.count(r) for r in R]; first=[row.index(r) for r in R]
    M=[[B(vec[a],vec[b]) for b in first] for a in first]; col=num[:]
    while True:
        s=[(col[i],tuple(sorted((col[j],M[i][j]) for j in range(n)))) for i in range(n)]; k={x:c for c,x in enumerate(sorted(set(s)))}; new=[k[x] for x in s]
        if len(set(new))==len(set(col)): break
        col=new
    def moved(act):
        def bt(i,sg):
            if i==n: return tuple(sorted((sg[act[0]],sg[act[1]])))!=act
            for j in range(n):
                if j in sg or col[j]!=col[i] or num[j]!=num[i]: continue
                if all(M[i][k]==M[j][sg[k]] for k in range(i)) and bt(i+1,sg+[j]): return True
            return False
        return bt(0,[])
    out=[]
    for a,b in acts:
        p,q=R.index(row[a]),R.index(row[b])
        if num[p]==1 and num[q]==1 and not moved(tuple(sorted((p,q)))): out.append((a,b))
    return out
def run(n,es,mode,cap=30):
    adj=[0]*n
    for a,b in es: adj[a]|=1<<b; adj[b]|=1<<a
    B=lambda u,v:sum(bin(adj[i]&v).count('1') for i in range(n) if u>>i&1)&1
    vec=[1<<i for i in range(n)]; done=set(); acts=0
    while acts<cap:
        A=[(i,j) for i in range(len(vec)) for j in range(i+1,len(vec)) if B(vec[i],vec[j]) and not(mode=='never' and (i,j) in done)]
        f=fixed_acts(vec,B,A,vec[:n])
        if len(f)!=1: return ('ends',len(vec)-n)
        a=f[0]; acts+=1
        if a in done and mode=='same': return ('one act for ever, no new item',len(vec)-n)
        done.add(a); vec.append(vec[a[0]]^vec[a[1]])
    return ('still adding at %d acts'%cap,None)
if __name__=='__main__':
    from collections import Counter
    import sys
    N=int(sys.argv[1]); cases=[(n,e) for n in range(2,N+1) for e in graphs(n)]; print('starts',len(cases))
    for mode in ('copy','same'): print(mode,dict(sorted(Counter(run(n,e,mode) for n,e in cases).items(),key=str)))
