from pathlib import Path
from itertools import product
import json,subprocess,sys,tempfile,hashlib
def vec(x):return '['+','.join(map(str,x))+']'
def generate():
    lines=['model Signed { port [p,q] compare = [[0,1],[1,0]] }']
    def read(id,x):lines.append('read '+id+' = '+(x if isinstance(x,str) else vec(x)))
    sys.path.insert(0,str(Path(__file__).resolve().parent))
    from cubic import G,F,dot,S,span
    worlds=G+F
    for i,r in enumerate(S):read('s'+str(i),[dot(d,r) for d in worlds])
    read('valid',[int(d in G) for d in worlds])
    read('copy',[0]*52)
    lines+=['refute covers([s0,s1,s2,s3,s4],valid)','prove covers([s0,s1,s2,s3,s4,s5],valid)','refute covers(copy,s0)']
    # All candidate products, 10 transmissions and clean or any one flip.
    code=[1,2,4,8,16,32,3,29,46,54]
    for i,x in enumerate(code):
        read('wire'+str(i),[dot(d,span(x))^(e==i) for d,e in product(worlds,range(11))])
    wire=vec('wire'+str(i) for i in range(10))
    for i in range(6):
        read('out'+str(i),[dot(d,S[i]) for d,e in product(worlds,range(11))])
        lines.append(f'prove covers({wire},out{i})')
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    p=Path('Recover.obl')
    if '--write' in sys.argv:p.write_text(generate())
    assert generate()==p.read_text()
    print('Native source matches 52 candidates and 572 noisy transmissions')
    if len(sys.argv)>1:
        def run(f):
            z=subprocess.run([sys.argv[1],'run',str(f)],text=True,capture_output=True)
            assert z.stdout,z.stderr
            r=json.loads(z.stdout)['payload']
            assert r['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
            return r['result']
        a=run(p);j=a['judgments']
        assert a['all_satisfied'] and len(j)==9
        print(len(j),'native judgments,',sum(x['mode']=='refute' for x in j),'negative controls')
        with tempfile.TemporaryDirectory() as d:
            bad=Path(d)/'Reverse.obl'
            bad.write_text(generate().replace('refute covers','prove covers',1))
            assert not run(bad)['all_satisfied']
            print('Reversed demand rejected')
