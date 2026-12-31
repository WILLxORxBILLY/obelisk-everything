"""Check the declared interface, all codes, and native output gates on every row."""
import json, hashlib, os, re, subprocess
from collections import Counter
from itertools import permutations, combinations
from pathlib import Path

def native(*cmd):
    p = subprocess.run([os.environ["B"],*cmd], check=True, stdout=subprocess.PIPE)
    resp=json.loads(p.stdout)["payload"]
    if cmd[-1].endswith('.obl'):
        assert resp['input']['source_sha256']==hashlib.sha256(Path(cmd[-1]).read_bytes()).hexdigest()
    return resp['result']

def make_three():
    # Gate positions in this script are accounting names. All command bits are explicit inputs.
    # Their read vectors enumerate all physical inputs, including unused state codes.
    s="""# One common updater. Supplied command has low bit b and high bit c.
model Updater {
 port [p,q]
 compare = [[0,1],[1,0]]
}
"""
    def read(x,col):
        return f"read {x} = "+json.dumps(col)+"\n"
    for i,name in enumerate("xyzbc"):
        s+=read(name,[(u>>i)&1 for u in range(32)])
    s+=read("one",[1]*32)
    s+="""read nc = other(c,one)
read t = change(other(x,z),other(y,z))
read u = change(nc,other(one,z))
read v = change(nc,other(x,y))
read w = change(c,t)
read h = change(other(one,b),other(y,u))
read i = change(b,v)
read j = change(b,w)
read yz = other(i,j)
read ox = other(other(x,h),yz)
read oy = other(y,yz)
read oz = other(z,j)
read zero = other(x,x)
"""
    out=[state3(i&7,i>>3) for i in range(32)]
    for i,name in enumerate("xyz"):
        s+=read('want'+name,[(v>>i)&1 for v in out])
        s+=f"prove force(zero,0,other(want{name},o{name}),0)\n"
    Path('Update.obl').write_text(s)
    assert s.count("change(")==7
    values=native('run','Update.obl')['values']
    assert out==packed(values,['ox','oy','oz'])
    return out

def state3(code,a):
    # Direct in-place logical implementation on all eight codewords.
    x,y,z=[(code>>i)&1 for i in range(3)]
    if a==0:x^=1^y^z
    if a==1:x,y=y,x
    if a==2:x^=y
    if a==3:
        x^=z
        y^=z
        z^=x&y
        x^=z
        y^=z
    return x+2*y+4*z

def packed(values,names):
    return [sum(b<<i for i,b in enumerate(row)) for row in zip(*(values[k] for k in names))]

def blocks(filename):
    ret=native('emit','lattice',filename+'.obl')
    assert hashlib.sha256(ret['bristol'].encode()).hexdigest()==ret['bristol_sha256']
    Path(filename+'.bristol').write_text(ret['bristol'])
    lst=[]
    for block in re.split(r'# --- NEXT_CIRCUIT_BLOCK j\d+ ---\n',ret['bristol']):
        lines=[x for x in block.splitlines() if x.strip()]
        length,count=map(int,lines[0].split())
        ni,no=[int(x.split()[1]) for x in lines[1:3]]
        gates=lines[3:]
        assert len(gates)==length and ni+length==count
        result=[]
        for z in range(1<<ni):
            v=[(z>>i)&1 for i in range(ni)]
            for g in gates:
                *params,op=g.split()
                a,b,*args,k=map(int,params)
                assert a==len(args) and b==1 and k==len(v)
                if op=='INV':val=v[args[0]]^1
                elif op=='AND':val=v[args[0]]&v[args[1]]
                elif op=='XOR':val=v[args[0]]^v[args[1]]
                else:raise ValueError(op)
                v.append(val)
            result.append(sum(c<<i for i,c in enumerate(v[-no:])))
        lst.append(dict(result=result,products=block.count("AND"),wires=count,inputs=ni,outputs=no))
    assert len(lst)==ret['summary']['roundtrip_simulated_circuits']
    return lst

def closure(view,perms):
    def pack(cols):
        d={}
        return [d.setdefault(t,len(d)) for t in zip(*cols)]
    old=pack([view])
    stages=[old]
    while True:
        new=pack([old]+[[old[i] for i in p] for p in perms])
        if old==new:return stages
        stages.append(new)
        old=new

def count_codes():
    profile=Counter()
    perm=list(range(5))
    for label in permutations(range(8),5):
        def cancels(indices):
            a,b,c,d=[label[i] for i in indices]
            return a^b^c^d==0
        blocks=[I for I in combinations(range(5),4) if cancels(I)]
        assert len(blocks)==1
        group=blocks[0]
        apex=next(i for i in range(5) if i not in group)
        bad=sum(not cancels([p[i] for i in group]) for p in trans)
        assert bad==(1 if apex in (0,4) else 2)
        profile[apex]+=1
    assert sum(profile.values())==6720
    return dict(profile)

entries=native('dict')['entries']
names="model port line case word bit read compare other change branch turn braid produce witness compose compile enact covers force switch perp cancel derive reuse reversible build encode decide perp_inf prove refute".split()
assert [(r['index'],r['token'],r['paid_change_cost']) for r in entries]==[(i,n,int(i in [10,11,16])) for i,n in enumerate(names,1)]
qfiles={name:native("emit",name,"Quotient.obl") for name in ("quantum","lattice")}
assert all(x['summary']['roundtrip_simulated_circuits']==0 for x in qfiles.values())
assert qfiles['lattice']['bristol'].startswith('0 ') and 'qubit[' not in qfiles['quantum']['qasm3']
assert not [l for l in qfiles['lattice']['prs'].splitlines() if l and not l.startswith('//')]
Path('diagnostic.json').write_text(json.dumps(qfiles,indent=2,sort_keys=True)+'\n')
v=native("run","Five.obl")['values']
trans=v['machine']['transitions']
for j in range(4):
    target=list(range(5))
    target[j],target[j+1]=target[j+1],target[j]
    assert trans[j]==target
ladder=closure(v['z'],trans)
assert list(map(lambda row:len(set(row)),ladder))==[2,3,4,5]
three=packed(v,'xyz')
four=packed(v,'xyzu')
assert three==[0,1,2,3,4] and four==[0,1,2,11,4]
load=blocks('Five')
for i,(names,output) in enumerate([(['x','y','z'],v['u']),(['x','y','raw'],three),(['x','y','raw'],four),(['x','y','raw','r'],four),(['x','y','z'],v['z']),(['x','y','z','u'],[1,2,4,8,16])]):
    assert [load[i]['result'][x] for x in packed(v,names)]==output
assert [g['products'] for g in load]==[1,0,1,0,0,0]
for filename,labels,w in [('Three',three,3),('Four',four,4)]:
    gs=blocks(filename)
    assert [b['products'] for b in gs]==([0,0,0,1,0,1] if w==3 else [0]*5)
    for a in range(4):
        update=gs[a]['result']
        assert all(update[update[k]]==k for k in range(1<<w))
        assert all(update[k]==labels[trans[a][i]] for i,k in enumerate(labels))
        if w==3:assert update==[state3(k,a) for k in range(8)]
    assert [gs[4]['result'][k] for k in labels]==v['z']
    if w==3:
        for k in range(8):
            assert gs[5]['result'][k]==sum(gs[i]['result'][k]<<(3*i) for i in range(5))
out=make_three()
d=dict(labels3=three,labels4=four,view=v['z'],transitions=trans,ladder=ladder,apex=count_codes(),command_table=out,entries=len(entries))
print('32 flags checked. Diagnostic-only quotient, 17 Bristol blocks, all physical words, 6720 injections and 32 updater rows passed.')
Path('data.json').write_text(json.dumps(d,indent=2)+'\n')
