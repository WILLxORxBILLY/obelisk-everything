"""Build the eight-response example on the five-leaf star."""
from itertools import combinations
from pathlib import Path
from collections import Counter
if not __debug__:
    raise RuntimeError('Enable assertions')
names='abcde'+'s'+'pqrv'
edges=list(combinations(range(4),2))
support=[0,12,41,39,27,22,58,53]
def linked(x,y):
    return int(('s' in [x,y] and (x in 'abcde' or y in 'abcde')) or
               ''.join(sorted((x,y))) in ['bp','cq','dr','ev'])
def encode(x):
    return '['+','.join(map(str,x))+']'
def actor(i,j):
    return 'h'+str(i+1)+str(j+1)
def word(s):
    letters=[]
    for k,(i,j) in enumerate(edges):
        if s>>k&1:
            letters+=['a',names[i+1],names[j+1],actor(i,j)]
    return sorted(x for x,n in Counter(letters).items() if n%2)
def form(s,i,j):
    return s>>edges.index(tuple(sorted((i,j))))&1 if i!=j else 0
def reply(s,p,q):
    return sum(form(s,i,j)*(p>>i&1)*(q>>j&1)
               for i in range(4) for j in range(4))%2
def run(s,start):
    t=start
    for letter in word(s):t='turn('+letter+','+t+')'
    return t
def build():
    code=['# Independent p,q,r,v listen to leaves b,c,d,e respectively.',
          'model Star {',' port '+encode(names),
          ' compare = '+encode(encode(linked(x,y) for x in names) for y in names),'}']
    for i,j in edges:
        # Start at s, add three leaves, remove s by a fourth positive turn.
        code+=['%s = turn(s,turn(a,turn(%s,turn(%s,s))))'%(actor(i,j),names[1+i],names[1+j])]
    for k,x in enumerate(names[6:9]):
        code+=['case t%d = '%(k+1)+encode(run(s,x) for s in support)]
    for i,j in edges:
        code+=['read b%d%d = compare(%s,t%d)'%(i+1,j+1,names[j+6],i+1)]
    code+=['read joint = other(b14,b23)',
           'prove perp([b12,b13,b14])','refute perp([b12,b13])',
           'prove derive([b12,b13,b14],b23)','prove derive([b12,b13,b14],b24)',
           'prove derive([b12,b13,b14],b34)','refute covers(b14,b23)',
           'prove force(b14,0,b23,"free")','prove force(b14,1,b23,"free")']
    return '\n'.join(code)+'\n'
def verify(table):
    for k,(i,j) in enumerate(edges):
        assert table['b%d%d'%(i+1,j+1)]==[(s>>k)&1 for s in support]
    print('Native six-bit readings checked individually',len(edges)*len(support))
if __name__=='__main__':
    here=Path(__file__).parent
    path=here/'Star.obl'
    assert path.read_text()==build()
    for p in range(1,16):
        for q in range(1,p):
            assert sum(reply(s,p,q) for s in support)==4
    print('All 105 unordered pairs of independent directions give 4 zeros and 4 ones.')
    print('Joint parity b14 XOR b23, counts',dict(Counter(
        form(s,0,3)^form(s,1,2) for s in support)))
    print('Lengths',list(map(lambda s:len(word(s)),support)))
