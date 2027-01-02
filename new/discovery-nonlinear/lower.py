"""Lower the coarsest reply partition. No GF(2) feature basis or dispatch input."""
from relation import *
from itertools import combinations
from collections import Counter
def pack(x,m):
    return sum(((x>>j)&1)<<k for k,j in enumerate(j for j in range(10) if m>>j&1))
def derive(Y):
    D,s,b=extract(Y)
    # Reserve 0 for all-zero residual, one label per remaining reply tuple.
    rows=[(0,)*len(D[0])]
    ids={rows[0]:0}
    for r in D:
        if r not in ids:ids[r]=len(rows);rows.append(r)
    A=[x for x,r in enumerate(D) if any(r)]
    cuts=[]
    for J in combinations(range(10),5):
        m=sum(1<<j for j in J)
        banks=[0]*32
        for x in A:banks[pack(x,1023^m)]|=1<<pack(x,m)
        if all(not u&(u+1) for u in banks):cuts.append((m,banks))
    # Base ordering. Identify duplicates at adjacent boundaries, if possible.
    m,banks=cuts[0]
    size=[v.bit_count() for v in banks]
    offset=[sum(size[:i])+1 for i in range(32)]
    order=sorted(A,key=lambda x:(pack(x,1023^m),pack(x,m)))
    assert all(i==offset[pack(x,m^1023)]+pack(x,m) for i,x in enumerate(order,1))
    R=[rows[0]]+[D[x] for x in order]
    assert len(R)<=256
    idx=[R.index(r) for r in D]
    base=[r[b] for r in R]
    diff=[[r[j]^v for r,v in zip(R,base)] for j in range(len(R[0]))]
    alphabet=sorted(set(sum(diff,[])))
    varying=[j for j,u in enumerate(diff) if any(u)]
    assert len(alphabet)<=256
    plan=dict(shift=s,idle=b,classes=len(rows),request_changes=varying,alphabet=len(alphabet),
              pins=m,cuts=[x for x,_ in cuts],size=size,offset=offset,order=order,aliases=[(i,R.index(r)) for i,r in enumerate(R) if R.index(r)!=i])
    assert all(base[idx[x]]^diff[j][idx[x]]^(x<<s)==Y[8*x+j] for x in range(1024) for j in range(8))
    return plan,idx,R,base,diff,alphabet
def arr(z):return '{'+','.join(hex(x)+'ULL' for x in z)+'}'
def wrap(name,lines):
    return '__attribute__((noinline,noclone)) static uint64_t '+name+'(unsigned x,unsigned a,unsigned *q){\n'+'\n'.join(lines)+'\n}'
class Memory:
    mode='symbol'
    def compile(self,name,Y):
        p,idx,R,B,diff,abc=derive(Y)
        lines=[]
        def array(k,z,w=8):
            lines.append(f'static const uint{8*w}_t {k}[]='+arr(z)+';')
            p['bytes']=p.get('bytes',0)+w*len(z)
        if self.mode=='raw':
            array('table',Y)
            lines.append('return table[x*8+a];')
        else:
            U=list(dict.fromkeys(R))
            ids=[U.index(R[i]) for i in idx]
            array('label',ids,1)
            lines.append('unsigned i=label[x];')
            if self.mode=='dense':
                array('table',[y for row in U for y in row])
                tail='table[i*8+a]'
            else:
                b=p['idle']
                array('base',[r[b] for r in U])
                if self.mode=='symbol':
                    array('symbol',[abc.index(y^r[b]) for r in U for y in r],1)
                    array('outcome',abc)
                    tail='base[i]^outcome[symbol[i*8+a]]'
                if self.mode=='split':
                    k=min((v&-v).bit_length()-1 for v in abc if v)
                    w=next(w for w in [1,2,4,8] if max(abc)>>k<1<<(8*w))
                    array('motion',[(y^r[b])>>k for r in U for y in r],w)
                    tail=f'base[i]^((uint64_t)motion[i*8+a]<<{k})'
            lines.append(f'return ((uint64_t)x<<{p["shift"]})^{tail};')
        return wrap(name,lines),p
class Dense(Memory):mode='dense'
class Split(Memory):mode='split'
class Raw(Memory):mode='raw'

def quotient(Y):
    # One vector of offsets. Enumerate all admissible partitions for six-bit addressing.
    D,shift,b=extract(Y)
    live=[x for x,r in enumerate(D) if any(r)]
    zero=(0,)*len(D[0])
    counts=Counter(D[x] for x in live)
    cuts=[];tried=0
    for J in combinations(range(10),4):
        tried+=1
        m=sum(1<<j for j in J)
        groups=[{} for _ in range(64)]
        for x in live:groups[pack(x,1023^m)][pack(x,m)]=x
        if any(set(g)!=set(range(len(g))) for g in groups):continue
        # Repeated classes may overlap if the entire banks agree.
        banks=[tuple(D[g[j]] for j in range(len(g))) for g in groups]
        R=[zero];off=[];starts={}
        for bank in banks:
            if bank not in starts:
                starts[bank]=len(R) if bank else 0
                R.extend(bank)
            off.append(starts[bank])
        if len(R)==len(counts)+1:cuts.append((m,R,off,list(map(len,banks))))
    m,R,offset,size=cuts[0]
    idx=[]
    for x,r in enumerate(D):
        u,v=pack(x,m),pack(x,1023^m)
        idx.append(u+offset[v] if u<size[v] else 0)
        assert R[idx[-1]]==r
    assert len(set(R))==len(R)<=256
    base=[r[b] for r in R]
    diff=[[r[j]^v for r,v in zip(R,base)] for j in range(len(R[0]))]
    plan=dict(shift=shift,idle=b,classes=len(R),request_changes=[j for j,u in enumerate(diff) if any(u)],
              pins=m,cuts=[t[0] for t in cuts],tried=tried,size=size,offset=offset,labels=idx)
    return plan,idx,R,base,diff,None

class Registers:
    mode='byte';exact=False;early=False;tree=False
    def compile(self,name,Y):
        p,idx,R,B,diff,abc=(quotient if self.exact else derive)(Y)
        L=[];counts=Counter();vectors=set()
        def op(kind,e):
            v='v'+str(len(L));L.append('V '+v+'='+e+';');counts[kind]+=1
            return v
        def vec(z):
            data=bytes(z)
            assert len(data)<=64
            v=struct.unpack('<8Q',data.ljust(64,b'\0'))
            vectors.add(v)
            return '_mm512_set_epi64('+arr(v[::-1])[1:-1]+')'
        def lookup(z,i,high):
            assert len(z)<=256
            u=[vec(z[j:j+64]) for j in range(0,256,64)]
            t=[op('pair',f'_mm512_permutex2var_epi8({u[j]},{i},{u[j+1]})') for j in (0,2)]
            return op('join',f'_mm512_mask_blend_epi32({high},{t[0]},{t[1]})')
        def combine(terms):
            while len(terms)>1:
                terms=[(m|n,op('move',f'_mm512_mask_blend_epi64({n},{x},{y})')) for (m,x),(n,y) in zip(terms[::2],terms[1::2])]+(terms[-1:] if len(terms)%2 else [])
            return terms[0][1]
        def unpack(z,i,high):
            return [(1<<j,lookup([(x>>(8*j))&255 for x in z],i,high)) for j in range(8) if any(x>>(j*8)&255 for x in z)]
        m=p['pins']
        t,u=[op('pins',f'_mm512_set1_epi8(_pext_u32(x,{j}))') for j in (m,1023^m)]
        size,off=[op('prefix',f'_mm512_permutexvar_epi8({u},{vec(p[k])})') for k in ['size','offset']]
        if self.early:
            L.append(f'__mmask64 live=_mm512_cmplt_epu8_mask({t},{size});')
            i=op('index',f'_mm512_maskz_add_epi8(live,{t},{off})')
            L.append(f'__mmask16 high=_mm512_movepi32_mask({i}), active=65535;')
        else:
            i=op('index',f'_mm512_add_epi8({t},{off})')
            L.append(f'__mmask16 high=_mm512_movepi32_mask({i}), active=_mm512_cmplt_epu32_mask({t},{size});')
        stat=unpack(B,i,'high')
        base=combine(stat+[(255^sum(m for m,_ in stat),'_mm512_setzero_si512()')])
        if self.mode=='byte':
            a=op('cmd','_mm512_set1_epi64(a)')
            symbols=[(1<<j,lookup([abc.index(v) for v in diff[j]],i,'high')) for j in p['request_changes']]
            s=combine(symbols+[(255^sum(m for m,_ in symbols),'_mm512_setzero_si512()')])
            c=op('take',f'_mm512_permutexvar_epi64({a},{s})')
            L.append(f'__mmask16 h=_mm512_movepi32_mask({c});')
            parts=unpack(abc,c,'h')
            delta=combine(parts+[(255^sum(m for m,_ in parts),'_mm512_setzero_si512()')])
        else:
            def lit(d):
                # Equal bit columns need only one wire. Copy to their support.
                cols={}
                for j in range(64):
                    column=tuple(v>>j&1 for v in d)
                    if any(column):cols[column]=cols.get(column,0)|(1<<j)
                return list(cols.items())
            def expand(d):
                cols=lit(d);terms=[]
                for b in range(0,len(cols),8):
                    group=cols[b:b+8]
                    z=[sum(col[k]<<j for j,(col,_) in enumerate(group)) for k in range(len(R))]
                    u=lookup(z,i,'high')
                    mat=vec([sum(((mask>>(8*lane+7-j))&1)<<k for k,(_,mask) in enumerate(group)) for lane in range(8) for j in range(8)])
                    terms.append(op('copy',f'_mm512_gf2p8affine_epi64_epi8({u},{mat},0)'))
                return xor(terms)
            def xor(terms):
                while len(terms)>=3:
                    x,y,z=terms[:3];terms=terms[3:]+[op('xor3',f'_mm512_ternarylogic_epi32({x},{y},{z},0x96)')]
                return terms[0] if len(terms)==1 else op('xor',f'_mm512_xor_si512({terms[0]},{terms[1]})')
            p['distinct']=[len(lit(d)) for d in diff]
            if self.mode=='literal':
                terms=[]
                for j in p['request_changes']:
                    v=expand(diff[j])
                    terms.append(op('mask',f'_mm512_maskz_mov_epi32(-((int)(a=={j})),{v})'))
                delta=xor(terms)
            if self.mode=='merge' and self.tree:
                terms=[expand(d) if any(d) else '_mm512_setzero_si512()' for d in diff]
                for bit in (1,2,4):
                    terms=[op('mask',f'_mm512_mask_blend_epi32(-!!(a&{bit}),{x},{y})') if x!=y else x for x,y in zip(terms[::2],terms[1::2])]
                delta=terms[0]
            if self.mode=='merge' and not self.tree:
                delta='_mm512_setzero_si512()'
                for j in p['request_changes']:
                    v=expand(diff[j])
                    delta=op('mask',f'_mm512_mask_blend_epi32(-((int)(a=={j})),{delta},{v})')
            if self.mode=='aligned':
                # Group small alphabets by exact common support masks.
                js=[j for j in p['request_changes'] if p['distinct'][j]<=8]
                big,=[j for j in p['request_changes'] if j not in js]
                W=[lit(diff[j]) for j in js]
                shared=set.intersection(*(set(m for c,m in row) for row in W))
                union=sorted(set.union(*(set(m for c,m in row) for row in W)))
                slots=[m for m in union if m.bit_count()==1]
                assert len(slots)<8 and all(sum(m not in slots for c,m in row)==1 for row in W)
                lane=[];maps={}
                for j,row in zip(js,W):
                    Ls=[m for c,m in row if m not in slots]+slots
                    maps[j]=Ls
                    z=[sum(col[k]<<Ls.index(m) for col,m in row) for k in range(len(R))]
                    lane.append((1<<j,lookup(z,i,'high')))
                s=combine(lane+[(255^sum(m for m,_ in lane),'_mm512_setzero_si512()')])
                a=op('cmd','_mm512_set1_epi64(a)')
                c=op('take',f'_mm512_permutexvar_epi64({a},{s})')
                def matrix(group):
                    return [sum(((mask>>(8*lane+7-j))&1)<<k for k,mask in enumerate(group)) for lane in range(8) for j in range(8)]
                template=matrix([0]+slots)
                # Bit 0 copies to command-specific positions. Select matrices by request.
                var=[matrix([maps[j][0]]) if j in js else [0]*64 for j in range(8)]
                mats=[]
                for t in range(8):
                    z=sum([v[8*t:8*t+8] for v in var],[])
                    if any(z):mats.append((1<<t,op('map',f'_mm512_permutexvar_epi64({a},{vec(z)})')))
                v=combine(mats+[(255^sum(m for m,_ in mats),'_mm512_setzero_si512()')])
                w=xor([v,vec(template)])
                forward=op('copy',f'_mm512_gf2p8affine_epi64_epi8({c},{w},0)')
                pop=expand(diff[big])
                delta=op('mask',f'_mm512_mask_blend_epi32(-((int)(a=={big})),{forward},{pop})')
        r=op('gate',f'_mm512_maskz_xor_epi32(active,{base},{delta})')
        L.append(f'return ((uint64_t)x<<{p["shift"]})^(uint64_t)_mm_cvtsi128_si64(_mm512_cvtepi64_epi8({r}));')
        p.update(ops=counts,vectors=len(vectors))
        return wrap(name,L),p

class Literal(Registers):mode='literal'
class Merge(Registers):mode='merge'
class Aligned(Registers):mode='aligned'

class Exact(Merge):exact=True
class Early(Exact):early=True
class Tree(Exact):tree=True
class Both(Tree):early=True
