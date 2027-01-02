"""Helios proposal. Angles in half turns. Local readout is in site order."""
from model import *
import json,math
from pytket import Circuit
from pytket.circuit import OpType
from pytket.qasm import circuit_to_qasm_str,circuit_from_qasm_str
from pytket.extensions.quantinuum import QuantinuumBackend

# Elementary rotations in units of pi, always using positive RZZ.
class Seq:
    def __init__(self,n):
        self.n=n;self.ops=[]
    def x(self,i,t):self.ops.append(('Rx',t,i))
    def y(self,i,t):self.ops.append(('Ry',t,i))
    def z(self,i,t):self.ops.append(('Rz',t,i))
    def h(self,i):self.z(i,1);self.y(i,.5)
    def zz(self,i,k,t):self.ops.append(('ZZ',t,i,k))
    def cz(self,i,k):self.z(i,-.5);self.z(k,-.5);self.zz(i,k,.5)
    def cx(self,i,k):self.h(k);self.cz(i,k);self.h(k)
    def measure(self,i,b):
        if b=='X':self.y(i,-.5)
        if b=='Y':self.x(i,.5)
    def turn(self,a,t=.5,offset=0):
        v,s=section(a)
        i,k=pair(v)
        for q in [i,k]:
            sign=-1 if q==i and ((t<0)^bool(s)) else 1
            if name(v)[q]=='Y':self.x(offset+q,.5*sign)
            elif name(v)[q]=='X':self.y(offset+q,-.5*sign)
            elif sign==-1:self.x(offset+q,1)
        self.zz(offset+i,offset+k,abs(t))
        for q in [i,k]:
            sign=-1 if q==i and ((t<0)^bool(s)) else 1
            if name(v)[q]=='Y':self.x(offset+q,-.5*sign)
            elif name(v)[q]=='X':self.y(offset+q,.5*sign)
            elif sign==-1:self.x(offset+q,-1)
    def stage(self):self.ops.append(('barrier',))
    def circuit(self,read=True):
        c=Circuit(self.n,self.n if read else 0)
        for op,*p in self.ops:
            if op=='barrier':c.add_barrier(list(range(self.n)));continue
            t,*w=p
            if op=='ZZ':c.ZZPhase(t,*w)
            elif op=='Rz':c.Rz(t,*w)
            else:c.PhasedX(t,.5 if op=='Ry' else 0,*w)
        if read:
            if self.ops[-1][0]!='barrier':c.add_barrier(list(range(self.n)))
            c.measure_all()
        return c
def joint_data(c,j,t0,flip=False):
    for t in (.25,-.25):
        c.turn(1,t,t0)
        c.turn(7,-t if flip else t,t0)
        c.cz(j,t0)
def Kbody(c,flip=False):
    for u,v in ops:c.cx(u,v)
    joint_data(c,0,24,flip)
def ktest(setting,variant):
    c=Seq(28)
    c.h(0)
    for u,v in [(0,3),(0,1),(3,6),(3,4)]:c.cx(u,v)
    c.x(24,-.5) # +Y
    c.h(26)
    c.stage()
    if variant=='phase':c.z(0,1)
    Kbody(c,variant=='wrong')
    c.stage()
    c.h(26)
    for i in [25,26]:c.z(i,.5)
    c.measure(24,'Y')
    if setting.startswith('D'):
        a,b='ZZ' if setting=='D0' else 'XX'
    else:
        for i in bits(237):c.measure(i,'X')
        a,b=setting
    c.measure(25,a);c.measure(26,b)
    return c
def basis_test(a,m,i):
    # Two complementary product bases. Leave one endpoint in the axis
    # eigenbasis and put the other at a right angle. Decode to expected i.
    c=Seq(4)
    p,q=pair(section(a)[0])
    if m:p,q=q,p
    for k in range(4):
        if (i>>k)&1:c.x(k,1)
        if k!=p and (k==q or m):c.h(k)
    # Local basis change for RZZ. Keep these outside the actor boundary.
    for k in pair(section(a)[0]):
        if name(section(a)[0])[k]=='X':c.y(k,.5)
        if name(section(a)[0])[k]=='Y':c.x(k,-.5)
    c.stage()
    c.turn(a)
    c.stage()
    for k in pair(section(a)[0]):c.measure(k,name(section(a)[0])[k])
    c.measure(q,'Y')
    for k in range(4):
        if k not in (p,q) and m:c.measure(k,'X')
    return c,i^(((i>>p)&1)<<q)
def probe(t,axis):
    c=Seq(4)
    if t:c.turn(1,t)
    c.stage()
    for i in range(2):c.measure(i,axis)
    return c
def menu():
    for a in E:
        for m,i in product(range(2),range(16)):
            c,o=basis_test(a,m,i)
            yield f'A{a}_{m}_{i}',c,dict(kind='actor',a=a,m=m,i=i,target=o,shots=128)
    for n in range(9):
        for axis in ('Z','X'):
            yield f'S{n}_{axis}',probe(n/16,axis),dict(kind='scan',step=n,axis=axis,shots=1024 if n==4 else 256)
    for v in ('main','phase','wrong'):
        for s in ('D0','D1','XX','XZ','ZX','ZZ'):
            yield f'K_{v}_{s}',ktest(s,v),dict(kind='K',variant=v,setting=s,shots=4096 if v=='main' else 1024)
def export(out):
    backend=QuantinuumBackend(device_name='Helios-1',machine_debug=True)
    qdir=out/'qasm';qdir.mkdir(exist_ok=True)
    cases={}
    def save(n,c):
        q=c.circuit()
        assert backend.valid_circuit(q)
        s=circuit_to_qasm_str(q,header='hqslib1')
        qr=circuit_from_qasm_str(s)
        assert backend.valid_circuit(qr)
        assert qr.n_qubits==q.n_qubits and qr.n_gates==q.n_gates
        (qdir/(n+'.qasm')).write_text(s)
    for n,c,m in menu():
        save(n,c)
        cases[n]=dict(**m,sites=c.n,native=c.ops)
    (out/'manifest.json').write_text(json.dumps(cases,separators=(',',':'))+'\n')
    # Also export measurement-free calibrated primitives.
    for a in [*E,7,'stop','K']:
        c=Seq(28 if a=='K' else 4)
        if a=='K':Kbody(c)
        else:c.turn(1 if a=='stop' else a,.25 if a=='stop' else .5)
        q=c.circuit(False)
        assert backend.valid_circuit(q)
        (qdir/('body_'+str(a)+'.qasm')).write_text(circuit_to_qasm_str(q,header='hqslib1'))
    print('local pytket syntax and gate predicate checks',len(cases),'cases',sum(m['shots'] for m in cases.values()),'shots; 11 bodies')
if __name__=='__main__':export(Path(sys.argv[1]))
