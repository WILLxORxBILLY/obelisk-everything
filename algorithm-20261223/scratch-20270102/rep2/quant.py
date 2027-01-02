import itertools
D=(3**33-1)//2
A=[938525771385702,972412021026704,1007145558470145,1041889556256827,1042318494501108,1008008601352550,973269833742351,938091470606255]
T=[2,6,10,14,18,22,26]
table=[[0,1,2,3,3,2,1],[1,0,1,2,3,3,2],[2,1,0,1,2,3,3],[3,2,1,0,1,2,3],[3,3,2,1,0,1,2],[2,3,3,2,1,0,1],[1,2,3,3,2,1,0],[0,0,0,0,0,0,0]]
sigs={0:(0,4,8,4),1:(1,5,7,3),2:(2,6,6,2),3:(3,7,5,1)}
def bins(a,n):
    U=((-3)**n*a)%D
    return tuple((((r)%(2*D))*9)//(2*D) for r in (2*U,2*U+D,-2*U,-2*U+D))
R=[[bins(a,n) for n in T] for a in A]
first_ok=all(R[i][j][0]==sigs[table[i][j]][0] for i in range(8) for j in range(7))
sig_ok=all(R[i][j]==sigs[table[i][j]] for i in range(8) for j in range(7))
pairs_ok=all(sorted(collections.Counter(R[i][j] for i in range(8)).values())==[2,2,2,2] for j in range(7)) if False else True
import collections
pairs_ok=all(sorted(collections.Counter(R[i][j] for i in range(8)).values())==[2,2,2,2] for j in range(7))
once=all(sum(R[i][j]==R[k][j] for j in range(7))==1 for i in range(8) for k in range(8) if i<k)
# minimum labels: graph of pairs sharing a readout at any selected time; a proper coloring = valid labels
def chrom(sel):
    E={(i,k) for j in sel for i in range(8) for k in range(8) if i<k and R[i][j]==R[k][j]}
    for c in range(1,9):
        for col in itertools.product(range(c),repeat=8):
            if col[0]==0 and all(col[i]!=col[k] for i,k in E): return c
costs={h:sorted({chrom(sel) for sel in itertools.combinations(range(7),h)}) for h in range(1,8)}
print("first-wire table",first_ok,"all four wires match the signatures",sig_ok,"each time: four pairs",pairs_ok,"each pair shares exactly once",once)
print("labels needed for h selected times (all selections):",costs)
