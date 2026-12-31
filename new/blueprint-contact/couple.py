"""Connect Report 11's actual Dense Open to the same responder in one file."""
import importlib.util
from access import *
def prior(file):
    spec=importlib.util.spec_from_file_location('previous',ROOT.parent/'blueprint-literal'/file)
    m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
    return m
def literal(c):
    # Retain all parameter probes as an installation check. No host values
    # drive the response. The six Open taps are connected below.
    tree=Tree()
    n=Native(tree)
    old=prior('machine.py')
    names=prior('peers/literal.py')
    end,w=old.program('Dense','Open')
    reg=n.prepare(end,[(0,c,68)])
    n.issue(reg,w);n.group('literalOpen')
    if c>=names.limit:
        z=0;payload=[0]*23
    else:
        k,x,z,_=names.unpack(c)
        payload=digits(x,6)+digits(z,6)+digits(k,4)+digits(x^z if k==1 else 0,6)+[1]
    n.rails('decoded',reg,digits(c,68)+payload+[0]*(end-91))
    n.contact(reg[74:80],z)
    n.issue(reg,inv(w));n.group('reverse')
    n.rails('held',reg,digits(c,68)+[0]*(end-68))
    return n

def compressed(t):
    n=Native(t)
    # Pack is an input-preserving XOR oracle. Retain the 19-bit result
    # on the success domain. Clear the coefficient bank via Expand, writing
    # its validity into the same status, then reconstruct with Expand.
    a,w=program('Pack');b,u=program('Expand')
    inputs=n.params
    pack=inputs+['p1']*(a-21)
    n.issue(pack,w)
    n.group('Pack')
    bits=digits(t.law,15)+digits(t.chart,6)
    n.rails('packcheck',pack[:21]+pack[40:],bits+[1]+[0]*(a-41))
    code=pack[21:40]
    expand=code+pack[:21]+pack[40:41]+['p1']*(b-41)
    n.issue(expand,u);n.group('Clear')
    n.rails('zero',expand[19:],[0]*(b-19))
    n.issue(expand,u);n.group('Expand')
    n.rails('recall',expand[19:],bits+[1]+[0]*(b-41))
    # Restore the compressed slot and the status. The rebuilt physical
    # wires are used by a new operation, without resubmitting any answers.
    redo=expand[19:40]+expand[:19]+expand[40:41]+['p1']*(a-41)
    n.issue(redo,inv(w));n.group('EraseIndex')
    n.rails('clean',redo,bits+[0]*(a-21))
    cap,z=t.describe(t.ten())[:2]
    end,fwd=program('Open')
    value=t.code(t.ten())
    reg=n.prepare(end,[(21,value,45)])
    reg[:21]=redo[:21]
    n.issue(reg,fwd);n.group('Open')
    n.rails('decoded',reg,bits+digits(value,45)+digits(z,6)+digits(cap,3)+[1]+[0]*(end-76))
    n.contact(reg[66:72],z)
    return n
if __name__=='__main__':
    for label,fn in [('IndexStd',lambda:compressed(Tree())),('IndexShift',lambda:compressed(Tree(*ALT))),
                     ('Literal',lambda:literal(11089)),('LiteralPad',lambda:literal((1<<68)-1))]:
        run(fn(),label,sys.argv[1],ROOT/'native/live','--record' in sys.argv)
