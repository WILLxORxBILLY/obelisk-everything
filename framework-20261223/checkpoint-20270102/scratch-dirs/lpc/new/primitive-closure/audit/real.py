# The real comparison matrices, read out of the peer's .obl files (ports v1, v2, v4, ... are the chart's own unit vectors). Origin's square, and what its handoff keeps.
import json,re,sys
from itertools import product
SRC=sys.argv[1] if len(sys.argv)>1 else '../native/source'
def table(n):
    t=open(f'{SRC}/Actual{n}.obl').read(4*10**5); P=re.search(r'port \[([^\]]*)\]',t).group(1).split(','); C=json.loads(re.search(r'compare = (\[\[.*?\]\])',t).group(1))
    return P,C
def form(n):
    P,C=table(n); I=[P.index('v%d'%(1<<i)) for i in range(n)]
    G=[[C[i][j] for j in I] for i in I]
    B=lambda a,b: sum(G[i][j] for i in range(n) if a>>i&1 for j in range(n) if b>>j&1)&1
    assert all(G[i][i]==0 and G[i][j]==G[j][i] for i in range(n) for j in range(n))
    return B,P,C
if __name__=='__main__':
    for n,x,a,v,refs,lap in [(8,7,32,64,(3,35),(7,39,103,71,7)),(6,7,32,16,(3,35),(7,39,55,23,7))]:
        B,P,C=form(n)
        q=[x,x^a,x^a^v,x^v,x]; assert tuple(q)==lap
        print('rank',n,'lap',q,'| actors',a,v,'silent to each other',B(a,v)==0,'| each act moves',all(B(g,s) for g,s in zip((a,v,a,v),q)))
        print('  first acts',a,'then',v,': keeps',(x^a,x^a^v),'| first',v,'then',a,': keeps',(x^v,x^a^v),'| same end',True,'| kept values',x^a,'and',x^v,'compare',B(x^a,x^v))
        for t in refs: print('  witness',t,': B(t,a+v) =',B(t,a^v),'| reads the kept value as',B(t,x^a),'after one order and',B(t,x^v),'after the other')
