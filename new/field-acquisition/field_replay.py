"""Replay actual F18 turns on the six-charge data subspace in the historical interpreter."""
import replay
from replay import Program
from synthesis import *

replay.OUTPUT=Path('synthesis-native')
def add(xs):
    if len(xs)==1:return xs[0]
    if not xs:return "other(b0,b0)"
    j=len(xs)//2
    return 'other('+add(xs[:j])+','+add(xs[j:])+')'

def odd_mod8(p,inputs):
    # Odd residues multiply modulo 8 via their two sign bits (-1 and 5).
    # Implement actual truncated multiplications instead of using the mask.
    d=p.const(1,3)
    for x,m in zip(inputs,P):
        v=[x if bit==p.o else p.z for bit in p.const(m%8,3)]
        v[0]=p.o
        d=p.product(d,v)[:3]
    return p.either(p.eq(d,3),p.eq(d,5))

def fixed_panel():
    p=Program(64)
    s=p.inputs(range(64),6)
    d=panel(P,OLD)
    answers=[]
    for j,(mask,q) in enumerate(zip(d['rows'],d['settings'])):
        coeff=[x%q for x in d['carrier']]

        field=p.inputs([d["F"]%q]*64,q.bit_length())
        p.assert0(p.xor(p.eq(field,1),p.o))
        # The host supplies reductions of the static public calibration
        # and its nonzero residue at each channel. No state answer table.
        local=[]
        for x,k in zip(s,coeff):
            r=p.inputs([k]*64,q.bit_length())
            sq=p.parity([p.eq(r,t) for t in sorted({i*i%q for i in range(1,q)})])
            local.append(p.mul(x,p.xor(sq,p.o)))
        y=p.parity(local)
        answers.append(y)
        p.assert0(p.xor(y,p.parity([x for i,x in enumerate(s) if mask>>i&1])))
    p.lines.append('prove covers(['+','.join(answers)+'],['+','.join(s)+'])')
    p.save('SharedField')

def moves(b,rows,name):
    n=6
    nums=list(range(64))
    ports=[f'{side}{i}' for side in ('a','b') for i in range(n)]
    matrix=[[int(abs(i-j)==n) for j in range(2*n)] for i in range(2*n)]
    p=Program(64)
    p.lines[0]='model Move {\n port ['+','.join(ports)+']\n compare = '+str(matrix)+'\n}'
    def profile(mask):
        return add([v for i,v in enumerate(ports) if mask>>i&1])
    def case(label,expressions):
        p.lines.append('case '+label+' = ['+','.join(expressions)+']')
    originals=[profile(s<<n) for s in nums]
    case('origin',originals)
    src=[p.put(f'compare({x},origin)',0) for x in ports[:n]]
    for j,a in enumerate(rows):
        actors=polar(a,b)
        if actors:
            for k,(u,v) in enumerate(actors):
                p.lines.append(f'z{j}x{k} = '+profile(u|(v<<n)))
        one=[f'turn(z{j}x0,{t})' for t in originals] if actors else originals
        forward=[f'turn(z{j}x1,{t})' for t in one] if actors else originals
        back=[f'turn(z{j}x0,turn(z{j}x1,{t}))' for t in forward] if actors else forward
        case(f'fly{j}',forward)
        case(f'undo{j}',back)
        now=[p.put(f'compare({x},fly{j})',0) for x in ports]
        for i,x in enumerate(ports):
            if i>=n:p.assert0(now[i])
            y=p.put(f'compare({x},undo{j})',0)
            p.assert0(p.xor(y,src[i] if i<n else p.z))
        want=p.parity([x for i,x in enumerate(src) if a>>i&1])
        got=p.parity([x for i,x in enumerate(now[:n]) if b>>i&1])
        p.assert0(p.xor(want,got))
        if b==63:
            p.assert0(p.xor(want,odd_mod8(p,now[:n])))
        elif j==0:
            # Check the fixed 313 setting through the actual Legendre rows.
            cand=p.inputs([313]*64,9)
            c=[p.leg(cand,q) for q in P]
            loc=[p.mul(x,t) for x,t in zip(now[:n],c)]
            obs=p.tree(p.either,loc+[p.parity(loc)],p.z)
            p.assert0(p.xor(want,obs))
        if j==0 and actors:
            case('halfway',one)
            leaked=p.put('compare(b'+str((a^b).bit_length()-1)+',halfway)',0)
            p.lines.append(f'refute force({p.z},0,{leaked},0)')
            # Over Q the inert norm would see OR, even after the legal pair.
            if b==63:
                wrong=p.tree(p.either,now[:n],p.z)
                p.lines.append(f'refute covers({wrong},{want})')
    p.save(name)
    st=replay.stats[name]
    st['depth_after_compare']=st.pop('depth')
    st['turn_occurrences']=p.text().count('turn(')
    st['other_occurrences']=st.pop('others')
    st['forward_turns']=sum(len(polar(a,b)) for a in rows)

if __name__=='__main__':
    moves(63,OLD,'DyadicRoute')
    moves(2,OLD,'Rational313')
    fixed_panel()
    Path('synthesis-native/receipts.json').write_text(json.dumps(replay.stats,indent=2)+'\n')
