"""Print exact integer linear arithmetic as bit-parallel ordinary .obl primitives."""
from pathlib import Path
import sys, json
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import pair
BASIC="""model Bits {
 port [u,v]
 compare = [[0,1],[1,0]]
}
"""
class Emit:
    def __init__(self,columns):
        n=len(columns[0])
        self.code=[BASIC.rstrip()]
        self.cache={}
        self.bits={}
        self.issued=0
        self.products=0
        for k,column in enumerate([[0]*n,[1]*n]+columns):
            self.code.append('read i%d = [%s]'%(k,','.join(map(str,column))))
            self.bits[k]='i%d'%k
    def gate(self,i,j,mul=False):
        if i>j:i,j=j,i
        if mul:
            if i==0 or i==j:return i
            if i==1:return j
        else:
            if i==0:return j
            if i==j:return 0
        key=mul,i,j
        if key not in self.cache:
            k=len(self.bits)
            self.cache[key]=k
            self.bits[k]='g%d'%k
            self.code.append('read g%d = %s(%s,%s)'%(k,'change' if mul else 'other',
                             self.bits[i],self.bits[j]))
            self.products+=mul
            self.issued+=1
        return self.cache[key]
    def add(self,a,b):
        ov=0;u=[]
        for i,(x,y) in enumerate(zip(a,b,strict=True)):
            d=self.gate(x,y)
            u.append(self.gate(d,ov))
            if i+1<len(a):ov=self.gate(self.gate(x,y,True),self.gate(d,ov,True))
        return u
    def sum(self,terms,W):
        if not terms:return [0]*W
        while len(terms)>1:
            terms=[self.add(x,y) for x,y in zip(terms[::2],terms[1::2])]+([terms[-1]] if len(terms)%2 else [])
        return terms[0]
    def dot(self,coeff,words,W):
        p=[];n=[]
        for c,x in zip(coeff,words,strict=True):
            for s in range(abs(c).bit_length()):
                if abs(c)>>s&1:(p if c>0 else n).append(([0]*s+x+[0]*W)[:W])
        a=self.sum(p,W)
        if not n:return a
        b=self.sum(n,W)
        return self.add(a,self.add([self.gate(1,z) for z in b],[1]+[0]*(W-1)))
    def finish(self):
        return '\n'.join(self.code)+'\n'

def inverse(plan,data,M):
    # M declared total mass bound. Every selected tap contributes one integer per tick.
    bounds=[M]*11+[M*4**(j//2+1) for j in range(10)]
    widths=[b.bit_length() for b in bounds]
    cols=[];words=[]
    for i,w in enumerate(widths):
        start=2+len(cols)
        words.append(list(range(start,start+w)))
        assert all(0<=v[i]<=bounds[i] for v in data)
        cols.extend([[v[i]>>k&1 for v in data] for k in range(w)])
    E=Emit(cols)
    W=1+max(sum(abs(c)*b for c,b in zip(row,bounds)) for row in plan['inverse']).bit_length()
    outputs=[E.dot(row,words,W) for row in plan['inverse']]
    s=1
    for word in outputs:s=E.gate(s,E.gate(1,word[-1]),True)
    return E,dict(width=W,inputs=len(cols),products=E.products,sums=E.issued-E.products,
                  words=[[E.bits[u] for u in row] for row in outputs],accepted=E.bits[s])
def unpack(val,meta):
    W=meta['width']
    return list(zip(*[[sum(b<<i for i,b in enumerate(row))-((1<<W) if row[-1] else 0)
            for row in zip(*(val[k] for k in names))] for names in meta['words']]))

def contact(need,actual,values,armed):
    assert all(0<=w<2**22 for w in values)
    names=['u','v','pilot','gateA','gateB','siteA','siteB','reqA','reqB']
    names+=[f'id{i}' for i in range(5)]+[f'b{i}' for i in range(22)]
    gram=[[0]*len(names) for name in names]
    def join(a,b):
        i,j=names.index(a),names.index(b)
        gram[i][j]=gram[j][i]=1
    join('u','v')
    for j,l in enumerate('AB'):
        if armed[j]:join('gate'+l,'v')
        join('pilot','site'+l)
        for i in range(5):
            if need[j]>>i&1:join('req'+l,f'id{i}')
            if actual[j]>>i&1:join('site'+l,f'id{i}')
        for i in range(22):
            if values[j]>>i&1:join('site'+l,f'b{i}')
    data='model Tick {\n port ['+','.join(names)+']\n compare = '+json.dumps(gram,separators=(',',':'))+'\n}\n'
    code=['uv = other(u,v)','pv = other(pilot,v)']
    for l in 'AB':
        code.extend(f"""drive{l} = other(turn(pv,gate{l}),other(gate{l},turn(uv,gate{l})))
mid{l} = turn(drive{l},site{l})
rest{l} = turn(drive{l},mid{l})
fire{l} = other(turn(mid{l},rest{l}),turn(other(mid{l},u),rest{l}))
word{l} = other(turn(other(rest{l},v),fire{l}),other(fire{l},turn(uv,fire{l})))""".splitlines())
    code.extend(['case asks = [reqA,reqB]','case delivered = [wordA,wordB]',
         'read yes = [1,1]','read seen = compare(pilot,delivered)'])
    ok='seen'
    for i in range(5):
        code.extend([f'read got{i} = compare(id{i},delivered)',f'read ask{i} = compare(id{i},asks)',
                     f'read ok{i} = change({ok},other(yes,other(got{i},ask{i})))'])
        ok=f'ok{i}'
    for i in range(22):code.append(f'read bit{i} = compare(b{i},delivered)')
    return data,'\n'.join(code)+'\n'
