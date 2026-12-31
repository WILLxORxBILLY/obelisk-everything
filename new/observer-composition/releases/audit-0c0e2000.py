"""Independent post-export check. Python standard library only. Run without -O."""
import ast, hashlib, json, re, struct, sys
from pathlib import Path
if not __debug__:
    raise RuntimeError("Assertions required")
root=Path(sys.argv[1])/'new/observer-composition/service'
raw=(root/'program.bin').read_bytes()
text=(root/'Group.obl').read_text()
words=list(struct.iter_unpack('<HHB',raw))
assert len(words)==33050
assert words[16525:]==words[:16525][::-1]
assert len(set((a,b) for a,b,t in words))==5589
assert sum(c for a,b,c in words)==8532
assert max(max(a,b) for a,b,c in words)==1848
assert all(a!=b and c in (0,1) for a,b,c in words)
# Check the literal comparison header and calibrated input for Twin1.
lines=text.splitlines()
names=lines[1].split('[',1)[1].split(']')[0].split(',')
assert names==['r'+str(i) for i in range(1,64)]+['actor']
axes=[1<<k for k in range(8)]
values=axes+[3 if i==26 else 1 if i==27 else 37*i%256 for i in range(9,64)]+[83]
def hit(u,v):
    return (((u>>4)&v)^((v>>4)&u)).bit_count()%2
assert json.loads(lines[2].split('=',1)[1])==[[hit(u,v) for v in values] for u in values]
env=dict(zip(names,values))
def eval_setup(node):
    if isinstance(node,ast.Name):
        return env[node.id]
    assert isinstance(node,ast.Call) and node.func.id=='other' and len(node.args)==2
    return eval_setup(node.args[0])^eval_setup(node.args[1])
for row in lines[4:15]:
    key,val=row.split(' = ')
    env[key]=eval_setup(ast.parse(val,mode='eval').body)
assert env['address']==26 and env['nilp']==env['wired']==0
assert [env['axis'+str(i)] for i in range(8)]==axes
# Parse from the outside inward. Check every source binding against the last
# assignment to the physical slot. A grouped expression has a single target.
def check(rows):
    slot=['nilp']+['axis'+str(k) for k in range(8)]+names+['address']+['nilp']*(1849-74)
    start=0
    for row in rows:
        if row.startswith('case observed'):
            break
        lhs,rhs=row.split(' = ')
        end=int(lhs[1:])
        assert lhs=='w'+str(end) and start<end<=len(words)
        dst=words[start][0]
        for pos in range(end-1,start-1,-1):
            mat=re.fullmatch(r'(turn|other)\((\w+),(.+)\)',rhs)
            assert mat, pos
            cmd,arg,rhs=mat.groups()
            a,b,t=words[pos]
            assert (a,slot[b],t)==(dst,arg,int(cmd=='turn')), pos
        assert rhs==slot[dst]
        slot[dst]=lhs
        start=end
    assert start==len(words)
check(lines[15:])
print("Header verified against all 4096 entries. Address 26 and actor 83.")
print("All 33050 ordered slot instructions agree with native source, including the 16525-step literal inverse.")
print("1849 allocated slots, 5589 directed pairs, 8532 turns, 24518 sums.")
for token,repl in [('axis5','axis4'),('other','turn')]:
    changed=lines[15:]
    changed[0]=changed[0].replace(token,repl,1)
    try:
        check(changed)
    except AssertionError:
        print("Rejected altered nested call",token,"to",repl)
    else:
        raise AssertionError("missed mutation")
print("Tape SHA-256",hashlib.sha256(raw).hexdigest())
