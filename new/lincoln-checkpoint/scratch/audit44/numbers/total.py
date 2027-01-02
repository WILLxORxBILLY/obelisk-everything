# Does the total alone (all digits, here 60) tell the start? One pair, starts with 0..12 of each kind.
import itertools
M=1<<60
def lim(s):
    n=s
    for _ in range(70):
        a,b,c=n; n=((s[0]+2*b*c)%M,(s[1]+2*a*c)%M,(s[2]+2*a*b)%M)
    return n
d={}
for s in itertools.product(range(13),repeat=3): d.setdefault(sum(lim(s))%M,[]).append(s)
print('starts',13**3,'different totals',len(d))
odd=[v for v in d.values() if len({tuple(sorted(s)) for s in v})>1]
print('totals shared by starts that are not each other with the kinds renamed:',len(odd),odd[:6])
print('one x, one y has the total of',d[sum(lim((1,1,0)))%M])
A=lim((1,1,0)); print(bin(A[0])[-14:],bin(sum(A)%M)[-14:])
