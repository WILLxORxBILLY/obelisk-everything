p='scratch/lw/cards/LN-02.md'
t=open(p).read()
def R(a,b):
    global t
    assert t.count(a)==1,(a,t.count(a)); t=t.replace(a,b)
def i(*n): return ' '.join(f'[LN-02-{x:03d}]' for x in n)
def line(start,*n):
    global t
    L=t.split('\n'); m=[k for k,l in enumerate(L) if l.startswith(start)]
    assert len(m)==1,(start,m)
    l=L[m[0]]; L[m[0]]=l[:l.index(' [LN-02-')]+' '+i(*n); t='\n'.join(L)
line('- Theorem 20.1 (computer',53)
line('- So all 5,888',50,53)
line('- SAT, the C++',52)
line('- The phase test is exact',56)
line('- 254 product records',51)
line('- Theorem 20.2:',57)
line('- These price a product',58)
line('- No instrument, authentic',60)
R(i(46,48,62),i(46,48,61))
R(i(63,60,64,55,36),i(62,59,63,54,36))
line('- The 20 session discarded',64)
R(i(51,54),i(50,53))
line('1. 20.1:',53)
line('3. The order minus',59,63)
open(p,'w').write(t)
