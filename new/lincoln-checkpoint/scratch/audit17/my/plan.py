# random allowed things of a given depth, with the plan (counter digits, first digit first) as in One.has_word/vl/evT; my own reading of ev: digit 0 = act if other, digit 1 = keep the left one
import random,sys
random.seed(int(sys.argv[2]))
def mean(t): return {'x':2,'y':1}[t] if isinstance(t,str) else mean(t[0])^mean(t[1])
def rnd(d):
    if d==0: return random.choice('xy')
    while True:
        a=rnd(d-1); b=rnd(random.randint(0,d-1))
        if random.random()<.5: a,b=b,a
        if mean(a)!=mean(b): return (a,b)
def dep(t): return 0 if isinstance(t,str) else 1+max(dep(t[0]),dep(t[1]))
def plan(t,k):
    if k==0: assert isinstance(t,str); return '1' if t=='y' else '0'
    if isinstance(t,str): return plan(t,k-1)+'1'+plan('x',k-1)
    return plan(t[0],k-1)+'0'+plan(t[1],k-1)
def sh(t): return t if isinstance(t,str) else '['+sh(t[0])+','+sh(t[1])+']'
d=int(sys.argv[1]); t=rnd(d); print(plan(t,d),sh(t))
