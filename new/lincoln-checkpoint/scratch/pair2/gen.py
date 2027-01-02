# Writes the .obl text only. obelisk-lang evaluates compare, produce, other, change and decides every judgment.
import sys, itertools
out=[]; r=int(sys.argv[1]) if sys.argv[1].isdigit() else 0
def orr(a,b): return f"other(other({a}, {b}), change({a}, {b}))"
if r:
    n=2*r; ports=[f"p{i+1}" for i in range(n)]
    cmp=[[1 if (i^1)==j else 0 for j in range(n)] for i in range(n)]
    out.append(f"# {r} other pairs: everything one round makes from the mutually other start")
    out.append(f"model Frame {{\n  port [{', '.join(ports)}]\n  compare = {cmp}\n}}\nv0 = other(p1, p1)")
    s=[];d=0
    for k in range(r): s+=[d^(1<<2*k),d^(2<<2*k)]; d^=3<<2*k
    s.append(d); m=len(s)
    for i,v in enumerate(s):
        e="v0"
        for b in range(n):
            if v>>b&1: e=f"other({ports[b]}, {e})"
        out.append(f"x{i} = {e}")
    made=[f"x{i}" for i in range(m)]
    for i,j in itertools.combinations(range(m),2):
        out.append(f"t{i}_{j} = produce(x{i}, x{j})"); made.append(f"t{i}_{j}")
    out.append(f"case made = [{', '.join(made)}]")
    for b in range(n): out.append(f"read c{b} = compare({ports[b]}, made)")
    out.append("read zero = compare(v0, made)")
    e="c0"
    for b in range(1,n): e=orr(e,f"c{b}")
    # build OR stepwise to keep terms small
    out.append("read o0 = c0")
    for b in range(1,n): out.append(f"read o{b} = {orr(f'o{b-1}',f'c{b}')}")
    out.append(f"read nothing = other(o{n-1}, {[1]*len(made)})")
    out.append("prove force(zero, 0, nothing, 0)")       # none of them is 'neither'
    out.append(f"read name = {list(range(len(made)))}")
    # two pairs or more: every meaning made is new. One pair: each trace repeats a meaning already there.
    out.append(f"{'refute' if r==1 else 'prove'} covers([{', '.join(f'c{b}' for b in range(n))}], name)")
    # conserved charge (step 23): q = 1 on the first 2r items. Coordinates of v in x0..x(2r-1):
    # v's coordinate i is B(y_i, v) with y_i dual; use y_i = x_i + (sum of all others) -> B(y_i, x_j) = [i=j] when 2r is even
    for i in range(n):
        e="v0"
        for j in range(n):
            if j!=i: e=f"other(x{j}, {e})"
        out.append(f"y{i} = {e}")
    def q(name,dom):
        L=[f"compare(y{i}, {dom})" for i in range(n)]
        for i in range(n): out.append(f"read {name}_k{i} = {L[i]}")
        # q = sum k_i + sum_{i<j} k_i k_j, accumulated
        out.append(f"read {name}_s0 = {name}_k0"); out.append(f"read {name}_q0 = {name}_k0")
        for i in range(1,n):
            out.append(f"read {name}_q{i} = other(other({name}_q{i-1}, {name}_k{i}), change({name}_s{i-1}, {name}_k{i}))")
            out.append(f"read {name}_s{i} = other({name}_s{i-1}, {name}_k{i})")
        return f"{name}_q{n-1}"
    Q=q("m","made"); out.append(f"read charge = {Q}")
    out.append(f"read uncharged = other(charge, {[1]*len(made)})")
    if r in(1,3):  # every member carries the charge, so step 23 keeps the process inside it
        out.append("prove force(zero, 0, uncharged, 0)")
        N=1<<n
        for v in range(1,N):
            e="v0"
            for b in range(n):
                if v>>b&1: e=f"other({ports[b]}, {e})"
            out.append(f"a{v} = {e}")
        out.append(f"case all = [v0, {', '.join(f'a{v}' for v in range(1,N))}]")
        out.append("read allzero = compare(v0, all)")
        QA=q("g","all"); out.append(f"read whole = {QA}")
        # which profiles are uncharged: the script states them, the language decides
        def B(x,y): return sum(((x>>2*k)&1)*((y>>2*k+1)&1)+((x>>2*k+1)&1)*((y>>2*k)&1) for k in range(r))%2
        reach=set(s)|{a^b for a,b in itertools.combinations(s,2)}
        out.append(f"read reached = {[1 if v in reach else 0 for v in range(N)]}")
        out.append("read gap = other(whole, reached)")
        out.append("prove force(allzero, 0, gap, 0)")   # charged = reached, exactly
        print(r,'pairs reached',len(reach),'of',N-1,file=sys.stderr)
    else:         # no charge is shared by all: nothing blocks
        out.append('prove force(zero, 0, uncharged, "free")')
else:
    out.append("""# The question, decided by Force.
# Cases: frames with one, two, three, four other pairs. Columns come from gen 1/2/3, Pairs.lean and sweep.py.
model Frames {
  case [one, two, three, four]
}
read exactly_two = [0, 1, 0, 0]
read second = [0, 1, 1, 1]
read third = [0, 0, 1, 1]
# 1. the chain: its all-size steps hold in every one of these frames
read chain = [0, 0, 0, 0]
prove force(chain, 0, second, "free")
prove force(chain, 0, third, "free")
prove force(chain, 0, exactly_two, "free")
# 2. the chain run from its supplied start, the first pair, stays in the first pair
read from_first_pair = [1, 0, 0, 0]
prove force(from_first_pair, 1, second, 0)
# 3. the chain's own receiver sits in the four-pair frame
read receiver = [0, 0, 0, 1]
prove force(receiver, 1, third, 1)
prove force(receiver, 1, exactly_two, 0)
# 4. premise A: two different things, neither of them nothing, can be silent to each other
read A = [0, 1, 1, 1]
prove force(A, 1, second, 1)
prove force(A, 1, exactly_two, "free")
# 5. premise B: from a mutually other start, performing reaches everything the frame can mean
read B = [1, 1, 0, 0]
prove force(B, 1, third, 0)
prove force(B, 1, exactly_two, "free")
# 6. A and B together
read AB = change(A, B)
prove force(AB, 1, exactly_two, 1)
prove covers([A, B], exactly_two)
refute covers(A, exactly_two)
refute covers(B, exactly_two)""")
print("\n".join(out))
