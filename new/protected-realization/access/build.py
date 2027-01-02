"""Account-free circuit preparation and unitary checks. No submission layer."""
from pathlib import Path
from math import pi, isclose
import hashlib, json
from qiskit import QuantumCircuit, transpile, qasm2, qasm3
from qiskit.quantum_info import Operator

ROOT=Path(__file__).resolve().parent
ORDER='ZX'*8
HASH={'X':'ad3a095322f93c50829ee09eaebdf50c4e65653e078f973bbe1b62a032ba7a2e',
      'Z':'54c4e93b1d6c7a887574c6d8ca6d1f5b739d09a070c9066fab912e4bd7de5621'}
def require(ok,why):
    if not ok:raise ValueError(why)
def sha(s):
    return hashlib.sha256(s).hexdigest()
def source(axis,variant):
    require(axis in ('Z','X'),'basis')
    path=ROOT.parent/'laboratory'/f'portable_{axis}.qasm'
    require(sha(path.read_bytes())==HASH[axis],'source changed')
    old=qasm2.load(str(path))
    if variant=='portable':return old
    c=QuantumCircuit(4,4,name='S4_'+axis)
    if variant=='native':
        c.rx(pi/2,0)
        c.ry(-pi/2,1)
        c.rzz(pi/4,0,1)
        c.rx(-pi/2,0)
        c.ry(pi/2,1)
    elif variant=='tile':
        c.sdg(0)
        c.cx(0,1)
        c.h(0)
        c.t(0)
        c.h(0)
        c.cx(0,1)
        c.s(0)
    else:raise ValueError('variant')
    c.barrier()
    if axis=='X':
        for j in [0,1]:
            if variant=='tile':
                c.h(j)
                c.z(j)
            else:c.ry(-pi/2,j)
        c.barrier()
    c.measure(range(4),range(4))
    require(Operator(c.remove_final_measurements(inplace=False)).equiv(
        Operator(old.remove_final_measurements(inplace=False))),'original mismatch')
    return c
def compile_pair(backend,layout,variant):
    require(len(set(layout))==len(layout)==4 and all(0<=i<backend.num_qubits for i in layout),'layout')
    programs={}
    for axis in 'ZX':
        ref=source(axis,variant)
        isa=transpile(ref,backend,initial_layout=layout,optimization_level=0,seed_transpiler=7)
        measured=[]
        pieces=[QuantumCircuit(4)]
        for item in isa.data:
            q=[layout.index(isa.find_bit(v).index) for v in item.qubits]
            if item.name=='measure':
                measured.append((q[0],isa.find_bit(item.clbits[0]).index))
                continue
            require(not measured,'operations after readout')
            if item.name=='barrier':
                require(sorted(q)==list(range(4)),'barrier extent')
                pieces.append(QuantumCircuit(4))
            else:
                require(set(q)<={0,1},'spectators')
                pieces[-1].append(item.operation,q)
        require(len(pieces)==2+(axis=='X') and not pieces[-1].data,'actor cuts')
        require(sorted(measured)==list(enumerate(range(4))),'mapping')
        require(Operator(pieces[0]).equiv(Operator(source('Z','portable').remove_final_measurements(inplace=False))),'actor')
        if axis=='X':
            analysis=QuantumCircuit(4)
            for j in (0,1):analysis.ry(-pi/2,j)
            require(Operator(pieces[1]).equiv(Operator(analysis)),'analysis')
        if variant=='native':
            two=[op for op in pieces[0].data if len(op.qubits)==2]
            require(len(two)==1 and two[0].name=='rzz' and isclose(float(two[0].operation.params[0]),pi/4,abs_tol=1e-12),'native RZZ')
        programs[axis]=isa
    return programs
