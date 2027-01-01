"""Unrolled two-route controller. Zero-based calls. No table search in the large runs."""
from compiler import *
def direct(L):
    assert L>=4 and L%4==0
    def w(s):return list(map(int,s))
    def part(first,repeat,mid):
        a=[]
        for j in range(L-1):
            a+=w((first+[repeat[(j-len(first))%2]])[min(j,len(first))])
            a+=list(range(8,L+7-j))
        return a+w(mid)+a[::-1]
    A=part(['37','137'],['4137','2137'],'0213521462137312641253120')
    B=part(['7','213127'],['4213127','5213127'],'352146213731264125301352146213731264125310')
    W=A+B+w('01401231413210421312')
    assert len(W)==2*L*L+20*L+45
    return W
def table(L):
    n=L+7;r=108+sum(1<<i for i in range(8,n,2))
    return gm(L),r,direct(L)
def inventory(L):
    G,r,W=table(L);check(G,r,W)
    return L+8,len(W),sum(i>=7 for i in W)
if __name__=='__main__':
    for L in [4,8,12,16,32]:
        G,r,ps=build(L);assert sum(ps,[])==direct(L)
    print([inventory(L) for L in [4,8,12,16,32,64,128,256,512,1024]])

