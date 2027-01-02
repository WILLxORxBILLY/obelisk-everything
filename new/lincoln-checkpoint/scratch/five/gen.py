# Writes five.obl. The script only writes text; obelisk-lang decides every judgment.
import itertools
out=[]
def B(r,x,y): # comparison on r other pairs; bits (2k,2k+1) form pair k
    return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
def header(name,r):
    n=2*r; ports=[f"p{i+1}" for i in range(n)]
    cmp=[[1 if (i^1)==j else 0 for j in range(n)] for i in range(n)]
    out.append(f"model {name} {{\n  port [{', '.join(ports)}]\n  compare = {cmp}\n}}")
    out.append("v0 = other(p1, p1)")
    for v in range(1,1<<n):
        bits=[ports[i] for i in range(n) if v>>i&1]
        e="v0"
        for b in bits: e=f"other({b}, {e})"
        out.append(f"v{v} = {e}")
def section(name,r,cl,extra=None):
    """cl: a set of mutually other profiles. Judge: mutual, and nothing in the frame is other to all."""
    N=1<<(2*r)
    header(name,r)
    out.append(f"case all = [{', '.join(f'v{v}' for v in range(N))}]")
    out.append("read zero = compare(v0, all)")
    for i,x in enumerate(cl): out.append(f"read r{i} = compare(v{x}, all)")
    return N
import sys
which=sys.argv[1]
if which in('1','2','3'):
    r=int(which)
    # first complete set: is, isn't of pair 1, then dress the rest with 'both' of pair 1
    def full(r):
        if r==0: return []
        s=[]; d=0
        for k in range(r):
            s+= [d^(1<<2*k), d^(2<<2*k)]; d^=3<<2*k
        return s+[d]
    cl=full(r); m=len(cl)
    assert all(B(r,a,b) for a,b in itertools.combinations(cl,2))
    out.append(f"# {r} other pair(s): {m} mutually other profiles, and no further one. compare is evaluated by the language.")
    N=section("Frame",r,cl)
    # the five (or 3, or 7) are mutually other: membership column of x_j inside r_i
    for j,x in enumerate(cl):
        out.append(f"read at{j} = {[1 if v==x else 0 for v in range(N)]}")
        for i in range(m):
            if i!=j: out.append(f"prove force(at{j}, 1, r{i}, 1)")
        out.append(f"prove force(at{j}, 1, r{j}, 0)")
    # all_m = AND of every reading. It is 0 in every case: no profile is other to all of them.
    e="r0"
    for i in range(1,m): e=f"change({e}, r{i})"
    out.append(f"read other_to_all = {e}")
    out.append("prove force(zero, 0, other_to_all, 0)")
    # drop the last one: exactly one profile is other to the remaining even set, and it is their free XOR
    e="r0"
    for i in range(1,m-1): e=f"change({e}, r{i})"
    out.append(f"read other_to_rest = {e}")
    out.append(f"prove force(at{m-1}, 1, other_to_rest, 1)")
    out.append(f"prove force(at{m-1}, 0, other_to_rest, 0)")
    e="r0"
    for i in range(1,m): e=f"other({e}, r{i})"
    out.append(f"read parity = {e}")
    out.append("prove force(zero, 0, parity, 0)")            # every reading word is even
    out.append(f"read name = {list(range(N))}")
    out.append(f"prove covers([{', '.join(f'r{i}' for i in range(m))}], name)")   # and all are different
if which=='split':
    r=2; N=16
    sets=[c for c in itertools.combinations(range(1,16),5) if all(B(2,a,b) for a,b in itertools.combinations(c,2))]
    assert len(sets)==6
    out.append("# Every one of the six five-sets on two pairs has exactly 2 members inside one pair and 3 joint members")
    header("Frame",2)
    for k,s in enumerate(sets):
        loc=[v for v in s if v<4 or v&3==0]; j=[v for v in s if v not in loc]
        o=loc+j; exp=[1]*len(loc)+[0]*len(j)
        out.append(f"case s{k} = [{', '.join(f'v{v}' for v in o)}]")
        out.append(f"read z{k} = compare(v0, s{k})")
        for q in range(4): out.append(f"read t{k}_{q} = compare(p{q+1}, s{k})")
        # touches pair 1 = NOT(silent to p1 and p2); a member is joint when it touches both pairs
        out.append(f"read a{k} = other(other(t{k}_0, t{k}_1), change(t{k}_0, t{k}_1))")
        out.append(f"read b{k} = other(other(t{k}_2, t{k}_3), change(t{k}_2, t{k}_3))")
        out.append(f"read joint{k} = change(a{k}, b{k})")
        out.append(f"read want{k} = {[1-e for e in exp]}")
        out.append(f"read diff{k} = other(joint{k}, want{k})")
        out.append(f"prove force(z{k}, 0, diff{k}, 0)")
        print(k,s,'inside one pair',loc,'joint',j,file=sys.stderr)
if which=='force':
    out.append("""# The question itself, decided by Force.
# Cases: frames that the chain's record allows. The chain supplies the first other pair and does not say how many there are.
model Frames {
  case [one_pair, two_pairs, three_pairs]
}
# largest set of mutually other items: 3, 5, 7 (from five_1, five_2, five_3 and Five.lean)
read size = [3, 5, 7]
read five = [0, 1, 0]
prove covers(size, five)
# record = the chain as it stands: the three frames look the same
read chain = [0, 0, 0]
prove force(chain, 0, five, "free")
refute covers(chain, five)
# record = how many other pairs
read pairs = [1, 2, 3]
prove force(pairs, 1, five, 0)
prove force(pairs, 2, five, 1)
prove force(pairs, 3, five, 0)
prove covers(pairs, five)
# record = 'no fixed answer table exists' (the Mermin-Peres square): needs two pairs or more
read square = [0, 1, 1]
prove force(square, 0, five, 0)
prove force(square, 1, five, "free")
refute covers(square, five)
# record = 'the least frame that has the square'
read least_square = [0, 1, 0]
prove force(least_square, 1, five, 1)
# record = odd: true in every frame, so it cannot decide
read odd = [1, 1, 1]
prove force(odd, 1, five, "free")""")
print("\n".join(out))
