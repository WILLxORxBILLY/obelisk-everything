"""Native alternatives with explicit formation and scratch costs."""
from machine import *
from itertools import combinations

class Clique(Lift):
    def project(self,v):
        for a,b in [(64,128),(192,256),(192,512),(704,256)]:
            if a^b not in self.fixed:self.fixed[a^b]=self.sum(self.fixed[a],self.fixed[b])
        return self.sum(*(self.turn(self.fixed[k],v,'extract') for k in (64,128,448,704,960)))

def closure(n,extra):
    names=axes(len(metric(n)))+extra
    edges={a:None for a in names}
    while True:
        add={}
        for a,b in combinations(names,2):
            if a^b not in edges and a^b not in add and (cols(metric(n),a)&b).bit_count()&1:
                add[a^b]=(a,b)
        if not add:return edges
        edges.update(add);names.extend(add)

def products(n,variant):
    if n==8:
        return [(1,2),(2,8),(2,32),(4,64),(4,3),(16,7),(4,10),(128,14),(16,34),(128,50),(16,68),(128,84)]
    steps=closure(6,[323])
    got=set(axes(10)+[323]);out=[]
    def visit(k):
        if k in got:return
        a,b=steps[k]
        visit(a);visit(b);out.append((a,b));got.add(k)
    for v in ACTORS[variant]:visit(v)
    return out

class Paid(Lift):
    def __init__(self,n,u,q,variant,schedule,mode='ok',direct=True):
        super().__init__(n,u,q,variant,schedule,mode,direct)
        if n==6:
            self.v['bridge']=323;self.inputs=self.axes+self.sites+['ask','arg','reader','shadow']+self.aux+['bridge'];self.width['bridge']=0
            self.fixed[323]='bridge'
            profiles=[self.v[p] for p in self.inputs]
            mat=csv(csv(self.b(x,y) for y in profiles) for x in profiles)
            self.head=('model Installed {\n port '+csv(self.inputs)+'\n compare = '+mat+'\n}\n').encode()
    def prepare(self):
        for a,b in products(self.r,self.variant):
            assert self.b(a,b)
            self.fixed[a^b]=self.op('produce',self.fixed[a],self.fixed[b],value=a^b)
        self.actors=[self.fixed[a] for a in ACTORS[self.variant]]
        self.cut('actors')


def pack(raw,n,word):
    """Group solely the acceptance Boolean. Preserve every comparison and return check."""
    head,body=raw.split(b'}\n',1)
    rows=body.decode().splitlines()
    tree=dict(row.split(' = ') for row in rows)
    names=tree['read packet'][1:-1].split(',')
    admit=names[0]
    keys=['0','1']; bits=['0','1']; drop=set()
    def require(t):
        expr=tree[t]
        if expr in tree:
            drop.add(t);require(expr);return
        if expr.startswith('change('):
            a,b=expr[7:-1].split(',')
            drop.add(t);require(a);require(b)
        elif expr.startswith('covers('):
            a,b=expr[8:-2].split('],[')
            assert set(a.split(','))=={'0'} and b.endswith(',0')
            drop.add(t)
            b=b.split(',')[:-1];keys.extend(['0']*len(b));bits.extend(b)
        else:
            assert expr.startswith('compare('),expr
            keys.append('1');bits.append(t)
    require(admit)
    keep=[l for l in rows if l.split(' = ')[0] not in drop]
    if len(names)==2:
        last=keep.pop(-2)
        assert last.startswith(names[1]+' = change('+admit+',')
    packet=keep.pop()
    keep.append(admit+' = covers('+csv(keys)+','+csv(bits)+')')
    if len(names)==2:keep.append(last)
    keep.append(packet)
    assert all(not (set(re.findall(r'\b\w+\b',s))&(drop-{admit})) for s in keep)
    out=head+b'}\n'+('\n'.join(keep)+'\n').encode()
    ops=dict(sorted(Counter(re.findall(r'(\w+)\(', '\n'.join(keep))).items()))
    return out,dict(n=n,word=word,ops=ops,statements=len(keep),width=len(keys),
                    bytes=len(out),source=sha(out),turns=ops.get('turn',0)+ops.get('braid',0))

