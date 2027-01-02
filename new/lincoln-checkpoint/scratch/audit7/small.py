from eng import *
P='abcde'
def predict(n,E,Y):
    """my criterion: fails iff some joined part of the start has rank 2 and all three of its things are probes"""
    adj=[0]*n
    for i,j in E: adj[i]|=1<<j; adj[j]|=1<<i
    for K in comps(n,E):
        if rank([adj[i] for i in K])==2:
            i=K[0]; j=next(j for j in K if adj[i]>>j&1); t={adj[i],adj[j],adj[i]^adj[j]}
            if t<=set(Y): return False
    return True
def main():
    for n in (1,2,3):
        prs=list(itertools.combinations(range(n),2))
        for k in range(len(prs)+1):
            for E in itertools.combinations(prs,k):
                s=Sys(n,E); m,full=s.bfs()
                adj=s.adj
                print(n,'start table',[P[i]+P[j] for i,j in E],'rank',rank(adj),'| things (nonzero readings)',len(s.Y),'| one-journey questions',m,'of',2**len(s.Y),'| complete search',full,'| states',len(s.seen),'| my rule says all:',predict(n,E,s.Y),'OK' if predict(n,E,s.Y)==(m==2**len(s.Y)) else 'MISMATCH')
if __name__=='__main__': main()
