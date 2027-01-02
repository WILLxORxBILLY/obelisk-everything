from functools import cache
def game(c=8):
 @cache
 def S(n,b):
    if b<0:return 0
    k=max((1<<n)//2,A(n+2,b-14)//3,A(n+3,b-10)//7,A(n,b-1))
    if n:
        g=S(n-1,b)
        k=max(k,g+min(1<<(n-1),max(g,A(n+1,b-c)//3)))
    return min(1<<n,k)
 @cache
 def A(n,b):
    if b<0:return 0
    if n==0:return S(0,b)
    h=1<<(n-1)
    return min(2*h,max(h,S(n,b),2*A(n-1,b),S(n-1,b)+min(h,A(n+1,b-6)//3)))
 return A,S
if __name__=='__main__':
 for c in [6,7,8,9,10]:
    A,S=game(c)
    print(c,next(i for i in range(35) if A(0,i)),A(2,19),A(3,23))
