# My own check of the audit. p things of kind x and q of kind y at the start. Remainders of the number of all things, level by level. And other bases.
def run(p,q,T,M):
    n=[p,q,0]; o=[n]
    for t in range(T): a,b,c=n; n=[(p+2*b*c)%M,(q+2*a*c)%M,(2*a*b)%M]; o.append(n)
    return o
M=1<<200
for p,q in ((1,1),(3,3),(1,2),(2,3)):
    e=run(p,q,300,M)[-1]; t=sum(e)%M
    print(p,'x and',q,'y: total ends in',bin(t%(1<<24))[2:].zfill(24),'| zero to 200 digits:',t==0,'| each kind mod 32:',[v%32 for v in e])
print('three and three: the real numbers, level by level:',[sum(n) for n in run(3,3,4,1<<400)])
# which bases settle for every start with p, q from 1 to 6?
ok=[]
for m in range(2,33):
    good=True
    for p in range(1,7):
        for q in range(1,7):
            o=run(p,q,400,m); good&= o[-1]==o[-2]
    if good: ok.append(m)
print('remainders by m that settle for every start with 1 to 6 of each:',ok)
print('by 3, one x and one y, kind x:',[n[0] for n in run(1,1,11,3)])
