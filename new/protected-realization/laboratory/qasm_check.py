"""Operator audit only. Does not execute a sampler."""
from qiskit import qasm2
from qiskit.quantum_info import Operator
from qiskit_ibm_runtime.fake_provider import FakeMarrakesh, FakeKingston
from qiskit import QuantumCircuit, transpile
from pathlib import Path
from math import pi
import sys
for basis in 'ZX':
    qc=qasm2.load(str(Path(sys.argv[1],f'portable_{basis}.qasm')))
    ref=QuantumCircuit(4)
    ref.rx(pi/2,0)
    ref.ry(-pi/2,1)
    ref.rzz(pi/4,0,1)
    ref.rx(-pi/2,0)
    ref.ry(pi/2,1)
    if basis=='X':
        for j in (0,1):ref.ry(-pi/2,j)
    assert Operator(qc.remove_final_measurements(inplace=False)).equiv(Operator(ref))
    for backend,layout in [(FakeMarrakesh(),[15,14,2,3]),(FakeKingston(),[117,105,2,3])]:
        isa=transpile(qc,backend,initial_layout=layout,optimization_level=0,seed_transpiler=7)
        slim=QuantumCircuit(4)
        measure={}
        cuts=0
        for op in isa.data:
            q=[layout.index(isa.find_bit(x).index) for x in op.qubits]
            if op.name=='measure':
                measure[q[0]]=isa.find_bit(op.clbits[0]).index
            elif op.name=='barrier':
                cuts+=1
                assert set(q)==set(range(4))
            else:
                assert set(q)<={0,1}
                slim.append(op.operation,q)
                if cuts==1 and op.name=='cz':raise AssertionError
        assert cuts==1+(basis=='X') and measure==dict(enumerate(range(4)))
        assert slim.count_ops()['cz']==2
        assert Operator(slim).equiv(Operator(ref))
        print(basis,backend.name,layout,dict(slim.count_ops()),'16 columns equivalent, no shots')
