# Attack 2: a rule that chooses by symmetry reads only comparisons between items. Does it see a copy? Brute force over ALL permutations of the items.
import itertools
adj=[[3,4],[3,4],[4],[0,1],[0,1,2]]                       # the five-item start of five.obl
B5=[[int(j in adj[i]) for j in range(5)] for i in range(5)]
def add(M,i,j): r=[a^b for a,b in zip(M[i],M[j])]; return [row+[r[k]] for k,row in enumerate(M)]+[r+[0]]
def forced(M):
    n=len(M); P=[s for s in itertools.permutations(range(n)) if all(M[s[i]][s[j]]==M[i][j] for i in range(n) for j in range(i))]
    return [(i,j) for i in range(n) for j in range(i+1,n) if M[i][j] and all({s[i],s[j]}=={i,j} for s in P)]
one=add(B5,2,4); two=add(one,2,4)
print('start                          forced acts',forced(B5)); print('after (2,4), one new item 5    forced acts',forced(one)); print('(2,4) again, kept as a copy 6  forced acts',forced(two)); print('(2,4) again, no copy           forced acts',forced(one))
