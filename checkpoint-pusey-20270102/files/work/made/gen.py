"""Writes the .obl files for "what firing can ever make". obelisk-lang decides every judgment."""
rd=lambda n,v:f"read {n} = [{', '.join(map(str,v))}]"
pc=lambda x:bin(x).count('1')
def world(k,E):
    B=lambda u,v:sum((u>>i&1)*(v>>j&1)+(u>>j&1)*(v>>i&1) for i,j in E)%2
    q=lambda u:(pc(u)+sum((u>>i&1)*(u>>j&1) for i,j in E))%2
    return B,q
def fire(name,k,E,head):
    B,q=world(k,E);C=[(a,x) for a in range(2**k) for x in range(2**k)]
    L=head+["model Pairs {\n  case ["+", ".join(f"c{i}" for i in range(len(C)))+"]\n}"]
    L+=["# charge of a, charge of x, their comparison, and the charge of a + x",rd('qa',[q(a) for a,x in C]),rd('qx',[q(x) for a,x in C]),rd('other_ax',[B(a,x) for a,x in C]),rd('qsum',[q(a^x) for a,x in C]),
        "# the record: 4 = a is charged, 2 = x is charged, 1 = they are other",rd('record',[4*q(a)+2*q(x)+B(a,x) for a,x in C]),
        "# both charged and other, so the pair fires: the new item is charged. Forced.",'prove force(record, 7, qsum, 1)',
        *(["# the comparison alone does not decide it",'prove force(other_ax, 1, qsum, "free")'] if k>2 else ["# on one pair the comparison alone decides it: other means that both are something",'prove force(other_ax, 1, qsum, 1)']),
        "# the charge of a sum is a function of the three",'prove covers([qa, qx, other_ax], qsum)','refute covers([qa, qx], qsum)']
    if k>2: L+=["# both charged and silent: fusion gives an uncharged item, and silent pairs do not fire. Forced.",'prove force(record, 6, qsum, 0)']
    open(name,'w').write("\n".join(L)+"\n")
def cost(name,k,E,n,head,extra):
    _,q=world(k,E);C=range(2**k)
    L=head+["model Items {\n  case ["+", ".join(f"c{i}" for i in C)+"]\n}"]+[rd(f'i{j}',[c>>j&1 for c in C]) for j in range(k)]+[rd('q',[q(c) for c in C])]
    S=", ".join(f'i{j}' for j in range(k));L+=[f"prove build([{S}], [q], {n})",f"refute build([{S}], [q], {n-1})"]+extra
    open(name,'w').write("\n".join(L)+"\n")
one=[(0,1)];grown=[(0,1),(0,2),(1,2),(2,3)]
fire('10a_firing_keeps_charge_one_pair.obl',2,one,["# Firing keeps charge, on one pair u, v. Cases: all 16 ordered pairs (a, x)."])
fire('10b_firing_keeps_charge_two_pairs.obl',4,grown,["# Firing keeps charge, in step 59's world: the pair u, v, its trace t and its reader W. Cases: all 256 ordered pairs (a, x)."])
cost('10c_charge_one_pair.obl',2,one,1,["# On one pair the charge is one paid change, and it says: this is not neither."],["read is_something = [0, 1, 1, 1]","prove covers([is_something], q)","prove covers([q], is_something)"])
cost('10d_charge_two_pairs.obl',4,grown,2,["# In step 59's world the charge is two paid changes, one for each pair."],[])
