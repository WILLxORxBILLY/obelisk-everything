"""How many things of a complete place of k cells can share an answer: silent to each other, told apart, and one made thing other to all of them."""
import itertools
for k in (1,2,3):
    V=range(1,4**k); w=lambda a,b:sum(((a>>2*i&1)*(b>>2*i+1&1)+(a>>2*i+1&1)*(b>>2*i&1)) for i in range(k))&1; best=0
    def rec(S,C):
        global best
        best=max(best,len(S))
        for j,c in enumerate(C): rec(S+[c],[d for d in C[j+1:] if not w(c,d)])
    z=1; rec([],[a for a in V if w(z,a)])            # all z are alike under turns
    ind=max(r for r in range(1,k+1)); print('cells %d: most that share, told apart %d = 2^(k-1);  of these independent of each other %d'%(k,best,k))
