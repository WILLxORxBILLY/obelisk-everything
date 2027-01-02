"""Prepare locally verified QIR and a randomized execution order. No submission."""
from circuits import *
from pytket.qir import pytket_to_qir,QIRProfile,QIRFormat
from pyqir import Module,Context
import random,csv
def make(out):
    f=out/'qir';f.mkdir(exist_ok=True)
    rows=[]
    for key,c,m in menu():
        q=circuit_from_qasm_str((out/'qasm'/(key+'.qasm')).read_text())
        compiled=pytket_to_qir(q,key,QIRFormat.BINARY,profile=QIRProfile.PYTKET)
        mod=Module.from_bitcode(Context(),compiled)
        assert mod.verify() is None
        assert str(mod).count('call void @__quantum__qis__rzz__body(')==sum(a[0]=='ZZ' for a in c.ops)
        (f/(key+'.bc')).write_bytes(compiled)
        n=m['shots']
        for i in range(n//128):rows.append((key,i,128))
    assert sum(x[-1] for x in rows)==75776
    random.Random(72943).shuffle(rows)
    with (out/'order.csv').open('w') as g:
        w=csv.writer(g,lineterminator='\n')
        w.writerow(('experiment','batch','shots'))
        w.writerows(rows)
    print('292 QIR bitcodes locally verified,',len(rows),'interleaved batches')
if __name__=='__main__':make(Path(sys.argv[1]))
