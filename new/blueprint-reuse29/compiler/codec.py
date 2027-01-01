"""Separate native sender and unlabelled reverse. Inputs to inverse are precisely the receipt pins."""
import native as N
from native import Circuit,a
from fixtures import *
def emit(receipts,forward):
    t=hard(2,2,list(product([0,1],repeat=2)),True)
    plan=Plan(t,False)
    widths=[(len(L)-1).bit_length() for L in t.layers] if forward else plan.bits
    names=['Send','Undo']
    c=Circuit(sum(widths))
    rows=[sum([a.bits(x,w) for w,x in zip(widths,seq)],[]) for seq in receipts]
    # One-hot compiled from the generated local fibres. Synthesis has no access to rows.
    cols=[];j=2
    for w in widths:cols.append(list(range(j,j+w)));j+=w
    def equals(xs,val):
        z=1
        for j,x in enumerate(xs):z=c.mul(z,c.xor(x,1,(val>>j)&1))
        return z
    def flags(z):return {x:c.xor(*v) for x,v in z.items()}
    active={(0,0 if forward else t.target):1};outputs=[None]*len(widths)
    for i in (range(len(widths)) if forward else reversed(range(len(widths)))):
        dst=defaultdict(list);digs=[[] for _ in range(plan.bits[i] if forward else 2)]
        for (v,j),(u,k) in plan.forward[i].items():
            if not forward:v,u=u,v;j,k=k,j
            take=c.mul(active[v],equals(cols[i],j))
            dst[u].append(take)
            for r,col in enumerate(digs):
                if k>>r&1:col.append(take)
        active=flags(dst);outputs[i]=[c.xor(*col) for col in digs]
    bit=active[0,t.target if forward else 0];payload=[c.mul(bit,x) for x in sum(outputs,[])]
    alarm=c.xor(1,bit)
    proof=[f'prove force(r{alarm},1,r{payload[0]},0)',f'refute covers(r0,r{bit})']
    res=c.out(names[int(not forward)],rows,dict(valid=[bit],negative=[alarm],payload=payload),proof)
    return res
def split(x,widths):
    result=[]
    for w in widths:result.append(x%(1<<w));x>>=w
    assert not x
    return result
def main():
    t=hard(2,2,list(product([0,1],repeat=2)),True)
    p=Plan(t,False)
    paths=list(brute(t))
    assert len(paths)==7 and sum(p.bits)==4
    controls=[w[:i]+(b,)+w[i+1:] for w in paths for i in range(8) for b in range(4) if w[i]!=b]
    assert all(w not in paths for w in controls)
    m=emit(paths+controls,True)
    assert m['valid']==[1]*len(paths)+[0]*len(controls) and not any(m['payload'][len(paths):])
    codes=m['payload'][:len(paths)]
    assert len(set(codes))==len(paths)
    inputs=[split(x,p.bits) for x in codes+sorted(set(range(16))-set(codes))]
    # Inverse issued in a new evaluator with just four bits as inputs.
    r=emit(inputs,False)
    assert r['valid']==[1]*7+[0]*9 and not any(r['payload'][7:])
    for i,js in enumerate(paths):
        assert split(r['payload'][i],[2]*8)==p.undo((0,t.target),inputs[i])==list(js)
        assert t.play(js)==(t.target,1,0)
    print('Local receipt bits',p.bits,'unlabelled wires',codes,'rejected single-label mutations',len(controls))
    print('Seven recoveries, nine padded codes refused, globally packed lower and attainable',(len(paths)-1).bit_length())
    a.save('evidence/undo.json',a.native)
if __name__=='__main__':main()
