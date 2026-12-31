"""Small public fixtures for the historical evaluator, plus type refusals."""
from pathlib import Path
import json
import hashlib
import sys
import subprocess as sp
root=Path(__file__).resolve().parents[1]


def rails():
    # Literal substitutions for the two settings of both live control rails.
    # CNOT and Toffoli on initially occupied recipients. Reversals tested too.
    src = """model Rails {
 port [p1,p2,p4,p8]
 compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]
}
p3 = other(p1,p2)
p5 = other(p1,p4)
read nil = [0,0,0,0,0,0,0,0]
"""
    for label,seq in [('cx','x358x5x5x853x3'),('ccx','x5x538x358y5x853y835y5y')]:
        cols=[[],[],[],[]]
        for i in range(8):
            x,y,b=i>>2,i>>1&1,i&1
            wire='p'+str(1+b)
            cols[0].append(wire)
            cols[1].append('p'+str(1+(b^(x if label=='cx' else (x&y)))))
            for j,part in enumerate([seq,seq[::-1]]):
                for k in part:
                    a={'x':x+1,'y':y+1}.get(k,k)
                    wire=f'turn(p{a},{wire})'
                cols[j+2].append(wire)
        for j,col in enumerate(cols):
            src+=f'case {label}{j} = ['+','.join(col)+']\n'
        for i,j in [(2,1),(3,0)]:
            for p in [1,2,4,8]:
                src+=f'prove force(nil,0,other(compare(p{p},{label}{i}),compare(p{p},{label}{j})),0)\n'
    return src.encode()


def audit(engine):
    assert rails()==(root/'native/Rails.obl').read_bytes()
    for path in ['peers/JunctionCheck.obl','native/Junction.obl','peers/Anonymous.obl',
                 'peers/Narrow.obl','native/Rails.obl','native/ProfileIsNotPort.obl']:
        file=root/path
        result=sp.run([engine,'run',file],capture_output=True)
        if 'ProfileIsNotPort' in path:
            assert result.returncode==2 and b'generated profiles are not boundary ports' in result.stderr
            print(path,2,result.stderr.decode().strip())
            continue
        result.check_returncode()
        obj=json.loads(result.stdout)
        v=obj['payload']['result']
        assert v['all_satisfied'] and all(j['satisfied'] for j in v['judgments'])
        assert hashlib.sha256(file.read_bytes()).hexdigest()==obj['payload']['input']['source_sha256']
        x=v['values']
        if path=='native/Junction.obl':
            assert x['side']==[0,1] and x['first']==x['second']
            for a,b in [('pq','leftq'),('qr','rightq'),('ps','lefts'),('sr','rights')]:
                assert x[a]==x[b]
        print(path,0,len(v['judgments']),obj['sha256'])


if __name__=='__main__':
    assert __debug__
    audit(sys.argv[1])
