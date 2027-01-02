import sys
J=[36,20,11,4,2,1]
def b(i,j): return J[i]>>j&1
t=[[b(i,j) for j in range(6)] for i in range(6)]; assert all(t[i][j]==t[j][i] for i in range(6) for j in range(6))
nb=[[j for j in range(6) if t[i][j]] for i in range(6)]; L=[]; w=L.append; k=0
w("# Step 290. Origin's six residents (rank 6, roster E; table from J6 = 36, 20, 11, 4, 2, 1). When is a hit a fact for those who are there?")
w("# A hit of a on b: b becomes [b, a]. What is read: the target, against everything else that is held, before and after. d is where the two readings differ.")
w('model Six {\n  port ['+', '.join(f'p{i+1}' for i in range(6))+']\n  compare = '+str(t)+'\n}'); w('zero = other(p1, p1)'); w('read none = [0, 0]')
for a in range(6):
    for c in nb[a]:
        k+=1; rest=[i for i in range(6) if i!=c]; alone=len(nb[a])==1
        w(f"# p{a+1} hits p{c+1}. "+(f"p{a+1} is other to nothing else here: no comparison comes out other than before" if alone else f'p{a+1} is also other to '+', '.join(f'p{i+1}' for i in nb[a] if i!=c)+': it shows there'))
        w(f'h{k} = turn(p{a+1}, p{c+1})'); w(f'read m{k} = compare(other(h{k}, p{c+1}), [p{c+1}, p{c+1}])'); w(f'prove force(none, 0, m{k}, 1)')
        w(f'read d{k} = compare(other(h{k}, p{c+1}), ['+', '.join(f'p{i+1}' for i in rest)+'])'); w(f'read z{k} = compare(zero, ['+', '.join(f'p{i+1}' for i in rest)+'])'); w(f"{'prove' if alone else 'refute'} force(z{k}, 0, d{k}, 0)")
        w(f'read s{k} = compare(other(h{k}, p{c+1}), [p{a+1}, p{a+1}])'); w(f'prove force(none, 0, s{k}, 0)')
        if alone:
            e=next(i for i in nb[c] if i!=a); w(f'# now hold [p{c+1}, p{e+1}] as a third. p{a+1} is other to it, and the same hit shows'); w(f'c{k} = other(p{c+1}, p{e+1})'); w(f'read q{k} = compare(other(h{k}, p{c+1}), [c{k}, c{k}])'); w(f'prove force(none, 0, q{k}, 1)')
import re
out=[]; n=0
for l in L:
    m=re.match(r'(read \w+ = compare\(.*), (\[[^\]]*\])\)$',l)
    if m: n+=1; out.append(f'case t{n} = {m[2]}'); l=f'{m[1]}, t{n})'
    out.append(l)
L=out
open(sys.argv[1],'w').write('\n'.join(L)+'\n')
