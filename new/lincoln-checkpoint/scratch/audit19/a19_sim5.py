# told a yes or no that is right only endlessly often: the blind machine and the note's machine, told always "no", or right only now and then
src=open('a19_sim2.py').read(); exec(src.split("def onehand_xy")[0])
B1=lambda a,b:int(a!=b and a and b)
def run(blind,tell,N):
    f=F([1,2],B1); hand=0;p=0;r=None; right=late=0
    for n in range(N):
        u=f.L[p]; true=B1(1,f.W); b=tell(n,true); right+=b==true; late+=(b==true) and n>=N//2
        if r is None:
            r=b
            if blind: f.act(0,u); f.act(1,u)
            else: f.act(1 if f.M[u]==1 else 0,u)
        elif r==b: r=None; f.act(hand,u); f.act(u,hand); p+=1
        else: r=None; hand=u; p=0
    return f.upto(3),right,late
for name,t in (('always no',lambda n,w:0),('right 9 times of 10, else the opposite',lambda n,w:w if n%10 else 1-w),('right 99 of 100',lambda n,w:w if n%100 else 1-w)):
    for bl in (0,1): print(name,'| blind' if bl else '| note  ',"| of 92: %d, right at %d of 20000 moments, %d of them in the second half"%run(bl,t,20000))
