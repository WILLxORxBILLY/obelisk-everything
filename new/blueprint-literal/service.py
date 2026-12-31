"""Sequential whole-device reservation. Fixed local pin numbers per entry point."""
import machine as m,space,json,csv,sys
from pathlib import Path

def main(dest):
    aux=[];devices=[]
    for s in m.SCHEMES:
        for op in ['Load','Open']:
            cuts,badplus,at=space.optimum(space.lifetime(s,op))
            row,info=m.ledger(s,op,*m.program(s,op,cuts))
            assert row['scratch']==badplus
            aux.append(dict(**row,**info,cuts=json.dumps(cuts),first_failure=at))
        for variant in ['full','cuts']:
            if variant=='full':
                a=list(csv.DictReader((m.DATA/'ledger.csv').open()))
                b=list(csv.DictReader((m.DATA/'words.csv').open()))
                ops=[{**p,'blocks':u['blocks']} for p,u in zip(a,b,strict=True) if p['scheme']==s]
            else:
                ops=[p for p in aux+list(csv.DictReader((m.DATA/'optimal.csv').open())) if p['scheme']==s]
            assert sorted(r['operation'] for r in ops)==sorted(m.OPS)
            size=max(int(q['slots']) for q in ops)
            b=(size-1).bit_length();d=(size+2).bit_length()
            def total(k):return sum(int(q[k]) for q in ops)
            def depth(k):return max(int(q[k]) for q in ops).bit_length()
            devices.append(dict(scheme=s,plan=variant,slots=size,coordinates=4*size,port_choices=3+size,
                                command=2,turn_pc=depth('turns'),flat_bits=(b+d)*total('turns'),
                                word_pc=depth('blocks'),word_bits=(4+3*b)*total('blocks'),
                                issue_positions=total('turns'),swaps=total('swaps')))
    m.table(dest/'aux.csv',aux)
    m.table(dest/'device.csv',devices)
if __name__=='__main__':main(Path(sys.argv[1]) if len(sys.argv)>1 else m.DATA)
