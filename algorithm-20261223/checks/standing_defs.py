"""Definitions for the standing-3e80 checks (3-studies/memory-and-records/standing-3e80/Proof.md): the path comparison D on
anchors A..H (bit 0 = A), the form B, the nine axes (eight anchors and J = A+H), the colouring c and reversal R. Mine, Dec 24."""
n=8
def Dmul(x):   # path adjacency on anchors A..H (bit 0 = A)
    y=0
    for i in range(n):
        s=0
        for j in (i-1,i+1):
            if 0<=j<n: s^=(x>>j)&1
        y|=s<<i
    return y
dot=lambda a,b:bin(a&b).count('1')%2
B=lambda a,x:dot(a,Dmul(x))
inv=len({Dmul(x) for x in range(256)})==256
z=lambda x:(x^(x<<1))&0x1FF
form_ok=all(B(a,x)==dot(z(a),z(x)) for a in range(256) for x in range(256))
Q=lambda x:(bin(z(x)).count('1')//2)%2
par=lambda x:bin(x).count('1')%2
sol=[v for v in range(256) if Dmul(v)==255]
c=lambda x:Q(x)^par(x)
c_ok=all(c(x)==Q(x^102) for x in range(256))
axes=[1<<i for i in range(n)]+[1|(1<<7)]
axes_ok=all(c(a)==0 for a in axes)
flip_ok=all(c(x^a)==c(x)^1 for x in range(1,256) for a in axes if B(a,x))
zero=sum(1 for x in range(1,256) if c(x)==0); one=255-zero
R=lambda x:int(format(x,'08b')[::-1],2)
fixed=[x for x in range(1,256) if R(x)==x]; fixed0=sum(1 for x in fixed if c(x)==0)

