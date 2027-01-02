"""Extract a smaller adverse subbank. Each actor may have a different hard continuation."""
from world import *
hints={}
@cache
def adverse(f,s,t):
    groups={}
    for i in s:groups.setdefault(bytes(A[v][i] for v in f),[]).append(i)
    for k,z in sorted(groups.items(),key=lambda p:-len(p[1])):
        if len(z)<2:continue
        if not t:hints[f,s,t]=(z[0],tuple(z));return frozenset(z[:2])
        union=set()
        for g in moves(f):
            more=adverse(g,tuple(z),t-1)
            if not more:break
            union.update(more)
        else:hints[f,s,t]=(min(union),tuple(z));return frozenset(union)
    return None
S=sorted(adverse(start,tuple(range(4320)),5))
print(len(S),adverse.cache_info())
print(S[:20])
labels={}
def walk(f,s,t,node):
    i,z=hints[f,s,t]
    labels[node]=S.index(i)
    if t:
        for j,g in enumerate(moves(f)):walk(g,z,t-1,8*node+1+j)
walk(start,tuple(range(4320)),5,0)
assert len(labels)==sum(8**i for i in range(6)) and len(S)<=256
codes=[sum(A[v][i]<<(2*v) for v in axes) for i in S]
assert len(set(codes))==len(S)
alphabet='ABCDEFGHIJKLMNOP'
guide=''.join(alphabet[n//16]+alphabet[n%16] for n in map(labels.get,range(len(labels))))
print('guide nodes',len(labels))
save('subset.json',S)
text=Path('Game.lean.in').read_text()
for k,v in [('ROOT',list(start)),('ROWS',[sum(b*B(a,b) for b in E) for a in E]),('BANK',codes),('GUIDE',guide)]:
    text=text.replace('@'+k+'@',str(v))
(D/'Game.lean').write_text(text)
