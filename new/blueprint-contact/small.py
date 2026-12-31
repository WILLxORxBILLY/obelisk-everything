"""Eleven names, a real line junction, two loads and inverse packet exchange."""
from access import *

def small(q):
    t=Tree(STD,q)
    n=Native(t)
    labels=[0,*range(1,9),16,32]
    matrix=json.loads(n.header.split('compare = ')[1].splitlines()[0])
    mm=[[matrix[i][j] for j in labels] for i in labels]
    n.header='model Small {\n port [p1,t1,t2,t3,t4,t5,t6,t7,t8,t16,t32]\n compare = '+json.dumps(mm,separators=(',',':'))+'\n}\n'
    n.lines.extend(['line leftArc = line(t2,t3)\n','line rightArc = line(t3,t1)\n','line parentArc = compose(leftArc,rightArc)\n','prove compose(leftArc,rightArc)\n'])
    n.expect('incident',[n.auto(n.turn('t1','t2')),n.auto(n.turn('t2','t3'))],[n.tag(3),n.tag(1)])
    n.group('production')
    # Fixed named stations 1 and 2. Their local coordinate bit is the
    # observed hit rail. No binding of a new name.
    c=digits(STD,15)+digits(q,6)
    fields=[];codes=[]
    for i in range(2):
        end,w=program('Load')
        a=n.prepare(end,[]);a[:21]=n.params;a[21+i]=n.params[0]
        n.issue(a,w);n.group('Load')
        code=t.code(1<<i) if not t.Q(1<<i) else 0
        n.rails('arm'+str(i),a,c+digits(1<<i,6)+digits(code,45)+[int(code!=0)]+[0]*(end-73))
        fields.extend(a[27:72]);codes.extend(digits(code,45))
    end,w=program('Join')
    reg=n.params+fields+['p1']*(end-111)
    n.issue(reg,w);n.group('Join')
    joined=([0]*90+digits(36,45)+[1]) if q==0 else (codes+[0]*46)
    n.rails('packet',reg,c+joined+[0]*(end-157))
    # Independent Split consumes only this packet, the sensed context,
    # prepared destination rails and its own clean validity bit.
    size,u=program('Split');assert size==end
    held=reg[156]
    if q: # On refusal, the transaction holds both arms. Split tests zero
          # with the held arms untouched. Bind the same clean banks in both.
        assert not joined[-1]
    x=n.params+['p1']*90+reg[111:156]+['p1']*(size-156)
    n.issue(x,u);n.group('Split')
    n.rails('decoded',x,c+(codes if not q else [0]*90)+[0]*45+[1-q]+[0]*(end-157))
    n.rails('held',reg[21:111]+[held],([0]*90 if not q else codes)+[1-q])
    return n
if __name__=='__main__':
    for q,s in enumerate(['Small','SmallShift']):
        run(small(q),s,sys.argv[1],ROOT/'native/live','--record' in sys.argv)
