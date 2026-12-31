"""Step 202, second road. 1. All straight things over 2 to 7 items of a row, taken apart: at each step from a part to the thing made of it, how much is added to the left and to the right. 2. A line and the same line
seen by one who moves: all steps to the left twice as wide, all to the right half as wide. 3. The same line shown by clocks that do favour a size. Python standard library only. Agent-written, Dec 31, 2026."""
from functools import lru_cache
from math import sqrt
@lru_cache(None)
def make(a,b): return [(a,b)] if b-a==1 else [(a,b,x,y) for r in range(a+1,b) for x in make(a,r) for y in make(r,b)]
n=0
def walk(t):
    global n
    for x in t[2:]:
        i,j=x[0]-t[0],t[1]-x[1]; assert (i==0)!=(j==0); n+=1; walk(x)
for k in range(2,8):
    for t in make(0,k): walk(t)
print('steps looked at:',n,'; each adds to one side only')
L=[(2,0),(0,4),(2,0),(4,0),(0,2),(0,6)]; M=[(2*i,j//2) for i,j in L]
for name,s in (('a line',L),('the same, seen by one who moves',M)):
    I,J=sum(i for i,_ in s),sum(j for _,j in s)
    print('%-32s'%name,s,'gaps',(I,J),'| time of step 186 from end to end: %.4f, added up step by step: %.1f'%(2*sqrt(I*J),sum(2*sqrt(i*j) for i,j in s)),'| steps',len(s),', changes of side',sum((a[0]==0)!=(b[0]==0) for a,b in zip(s,s[1:])),'| a clock that shows the width',sum(i+j for i,j in s),', or its root %.3f'%sum(sqrt(i+j) for i,j in s))
# 4. a clock that reads two steps together (the framework session's question and answer): the most it shows on any line, for gaps I, J up to 5
def lines(i,j,last=None):
    if i==j==0: yield []
    for k in range(1,i+1):
        for t in lines(i-k,j): yield [(k,0)]+t
    for k in range(1,j+1):
        for t in lines(i,j-k): yield [(0,k)]+t
hand=lambda s:sum(2*sqrt(a[0]*b[1]) for a,b in zip(s,s[1:])); even=lambda s:sum(2*sqrt(a[0]*b[1])+2*sqrt(a[1]*b[0]) for a,b in zip(s,s[1:]))
ok=all(abs(max(map(hand,lines(i,j)))-2*sqrt(i*j))<1e-9 for i in range(6) for j in range(6)); assert ok
print('a clock that counts only turns from left to right: its most is 2 sqrt(IJ), for all I, J up to 5:',ok,'| one that counts both turns alike, its most for (1,1), (2,2), (3,3):',['%.2f'%max(map(even,lines(i,i))) for i in (1,2,3)],'against 2, 4, 6')
ways_to=lambda F,i,j:max(sum(F(x[0],y[1]) if x[0] and y[1] else 0 for x,y in zip(s,s[1:])) for s in lines(i,j))
for name,F in (('the lesser of the two',min),('a x b',lambda a,b:a*b),('a b/(a + b)',lambda a,b:a*b/(a+b))): assert all(abs(ways_to(F,i,j)-(F(i,j) if i and j else 0))<1e-9 for i in range(6) for j in range(6)); print('the answer is put in (the Maldacena session): with',name,'at each turn from left to right, the most shown is just that of (I, J)')
# 5. lines of single links, by their changes of side (the Ellis and Maldacena sessions' numbers): C(I-1,k) C(J-1,k) lines for each way to have 2k + 1 changes, and so on
from math import comb,lgamma,log,exp
lc=lambda n,k:lgamma(n+1)-lgamma(k+1)-lgamma(n-k+1) if 0<=k<=n else None
def ways(I,J):      # (changes of side, log of the number of lines)
    for k in range(0,min(I,J)+1):
        a,b=lc(I-1,k),lc(J-1,k)
        if a is not None and b is not None: yield 2*k+1,a+b+log(2)
        for x,y in ((I,J),(J,I)):
            a,b=lc(x-1,k),lc(y-1,k-1) if k else None
            if a is not None and b is not None: yield 2*k,a+b
def mean(I,J,w):
    q=[(r,l+r*log(w)) for r,l in ways(I,J)]; m=max(l for _,l in q); z=[(r,exp(l-m)) for r,l in q]; return sum(r*x for r,x in z)/sum(x for _,x in z)
for I,J in ((100,100),(160,40),(180,20),(192,8)): print('gaps',(I,J),': mean changes of side, all lines of single links alike %.2f = 2IJ/(I+J) = %.2f; weight 1/10 for each change %.3f x 2 sqrt(IJ)'%(mean(I,J,1),2*I*J/(I+J),mean(I,J,.1)/(2*sqrt(I*J))))
print('sum over lines from left to right end, a factor 1/100 for each change, for I x J = 3600:',['%.3f'%sum(exp(lc(I-1,k)+lc(J-1,k)+2*k*log(.01)) for k in range(min(I,J))) for I,J in ((60,60),(40,90),(30,120),(20,180),(12,300))])
