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
print("D invertible:",inv,"| path form = z(a).z(x):",form_ok,"| Dv = all ones only for v =",sol,"(102 = B+C+F+G:",102==0b01100110,") Q(102) =",Q(102))
print("c(x) = Q(x+102):",c_ok,"| c(a)=0 on all nine axes:",axes_ok,"| every active turn flips c:",flip_ok)
print("nonzero colour zero / one:",zero,one,"-> walk length >=",2*zero,"| reversal-fixed nonzero profiles:",len(fixed),"of colour zero:",fixed0,"| folded counts:",(zero+fixed0)//2,(one+len(fixed)-fixed0)//2)
