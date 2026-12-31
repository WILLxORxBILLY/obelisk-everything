"""Post-export check from standard Python only. Pass the unzipped root."""
from pathlib import Path
import hashlib, json, re, struct, sys

if not __debug__:
    raise RuntimeError("Assertions required")
root = Path(sys.argv[1]) / "new/observer-composition/witness"
body = (root/"Fold.obl").read_text().splitlines()
tape = (root/"fold.bin").read_bytes()
words = list(struct.iter_unpack("<HHB", tape))
assert len(words) == 56910 and words[:28455] == words[28455:][::-1]
assert len({(a,b) for a,b,t in words}) == 3364
assert sum(t for a,b,t in words) == 15520
assert max(max(a,b) for a,b,t in words) == 1423
assert all(a != b and a > 28 and t in (0,1) for a,b,t in words)
sites = [26,27,28,26,27,26,27,28,26,27]
positions = [(i,j) for i in range(5) for j in range(i+1,5)]
def walk(v):
    grid = [[0]*5 for _ in range(5)]
    for (i,j),val in zip(positions,v):
        grid[i][j] = grid[j][i] = val
    for count in (3,2,3,2,2):
        grid = [[sum(grid[x][y] for x,y in ((i-1,j),(i+1,j),(i,j-1),(i,j+1))
                     if x in range(5) and y in range(5))
                 for j in range(5)] for i in range(5)]
        for i in range(count):
            assert grid[i][i]%2 == 0
            yield grid[i][i]//2 % 7

h = [1,-2,2,1,-1,2,-2,1,2,-1]
p = [0,0,0,0,1,1,0,0,-1,0]
q = [1,-1,0,0,0,0,0,0,0,0]
s = list(walk(h))
raw = [i for a,b,c in list(zip(s,walk(p),walk(q)))[:10] for i in (2*a,b+8*c)]
names = ['axis'+str(i) for i in range(8)]+['raw'+str(i) for i in range(20)]
inputs = [1<<k for k in range(8)]+raw
def hit(x,y):
    return sum(((x>>i)&1)*((y>>(i^4))&1) for i in range(8))%2

assert body[1].strip() == 'port ['+','.join(names)+']'
assert json.loads(body[2].split('=',1)[1]) == [[hit(x,y) for y in inputs] for x in inputs]
assert body[4] == 'nilp = other(axis0,axis0)'
print("All 784 header entries agree with the independently evolved launch and both pilots.")
def parse(lines):
    slot = ['nilp']+names+['nilp']*(1424-29)
    start = 0
    for row in lines:
        if row.startswith('case sampled'):
            break
        lhs,rhs = row.split(' = ')
        end = int(lhs[1:])
        assert lhs == 'w'+str(end) and start < end <= len(words)
        dst = words[start][0]
        for pos in range(end-1,start-1,-1):
            mat = re.fullmatch(r'(turn|other)\((\w+),(.+)\)',rhs)
            assert mat, pos
            cmd,arg,rhs = mat.groups()
            a,b,t = words[pos]
            assert (a,slot[b],t) == (dst,arg,int(cmd=='turn')), pos
        assert slot[dst] == rhs
        slot[dst] = lhs
        start = end
    assert start == len(words)
parse(body[5:])
for token,repl in [('axis5','axis4'),('other','turn')]:
    changed = body[5:]
    changed[0] = changed[0].replace(token,repl,1)
    try:
        parse(changed)
    except AssertionError:
        print("Rejected altered nested call",token,"to",repl)
    else:
        raise AssertionError("missed mutation")
print("All 56,910 instructions match the nested native expressions. Literal inverse verified.")
def digits(v):
    return sum(b<<i for i,b in enumerate(v))
def simulate(split=False):
    x = [0]+inputs+[0]*(1424-29)
    if split:
        x[9] = x[11]
    old = x[:]
    active = []
    for pc,(dst,src,kind) in enumerate(words,1):
        a,b = x[dst],x[src]
        if not kind or hit(a,b):
            x[dst] ^= b
            if kind and b and dst in range(29,93):
                active.append((dst-28,b))
        if pc == 28455:
            assert x[203] == 1
            for j,site in enumerate(sites):
                r = 93+11*j
                assert digits(x[r:r+10]) == 1+16*site
                assert x[r+10] == 1 ^ (j%2) ^ (16*j) ^ old[9+2*j]
            found = [(digits(x[k:k+3])+3)%7-3 for k in range(204,234,3)]
            assert digits(x[234:237]) == list(walk(found))[-1]
            if split:
                assert found != h
                assert list(walk(found))[:10] == [s[1]]+s[1:10]
            else:
                assert found == h and digits(x[234:237]) == 6
    assert x == old and active == [(i,17) for i in sites+sites[::-1] for _ in range(2)]
    print("Accepted and restored", "split" if split else "actual", found)
simulate()
simulate(True)
print("Tape SHA-256",hashlib.sha256(tape).hexdigest())
