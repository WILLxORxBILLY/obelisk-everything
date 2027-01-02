# the two kinds of one-at-a-time that leave nothing out though only the two are looked at: (a) timetable by number (b) lowest number first; from one x one y
from heapq import *
def pr(a,b): return 2**a*(2*b+1)
import sys
sys.setrecursionlimit(10**6)
# use a tame number: size first, then the two makers in list order: here by (size, text)
def key(t): return (len(t),t)
m={'x':1,'y':2}
def run(n):
    S=['x','y']; mean=dict(m); H=[]
    def add(t):
        for u in list(S):
            for a,b in ((t,u),(u,t)):
                if mean[a]!=mean[b]: heappush(H,(key('['+a+b+']'),a,b))
    S2=S[:]; S.clear()
    for t in S2: add(t); S.append(t)
    for _ in range(n):
        k,a,b=heappop(H); c='['+a+b+']'; mean[c]=mean[a]^mean[b]; add(c); S.append(c)
    return S
R=run(3000)
from collections import Counter
print(sorted(Counter(sum(ch in 'xy' for ch in t) for t in R).items()))
