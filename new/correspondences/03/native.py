from pathlib import Path
from itertools import product
import json,subprocess,sys,tempfile,hashlib
def vec(x):return '['+','.join(map(str,x))+']'
def generate():
    lines=['model Signed { port [p,q] compare = [[0,1],[1,0]] }']
    def read(id,x):lines.append('read '+id+' = '+(x if isinstance(x,str) else vec(x)))
    bits=list(product((0,1),repeat=4))
    for i,x in enumerate(['ux','uy','vx','vy']):read(x,[b[i] for b in bits])
    read('one',[1]*16)
    for name,expr in [('ab','change(ux,vy)'),('ba','change(uy,vx)'),('plus','change(ab,other(one,ba))'),('minus','change(ba,other(one,ab))'),('hit','other(ab,ba)')]:read(name,expr)
    w=[a*d-b*c for a,b,c,d in bits]
    for name,t in [('plus',[int(x>0) for x in w]),('minus',[int(x<0) for x in w]),('hit',[x%2 for x in w])]:
        lines.append(f'prove force({vec([0]*16)},0,other({name},{vec(t)}),0)')
    lines+=['refute covers(hit,plus)','prove covers([plus,minus],hit)']
    for i in range(6):read('b'+str(i),[b[i] for b in product((0,1),repeat=6)])
    for sensors in [[1,5],[0,1,2],list(range(6))]:
        for i in range(6):
            r=vec('b'+str(j) for j in sensors)
            lines.append(('prove' if i in sensors else 'refute')+f' covers({r},b{i})')
    return '\n'.join(lines)+'\n'
if __name__=='__main__':
    p=Path('Signed.obl')
    if '--write' in sys.argv:p.write_text(generate())
    assert generate()==p.read_text()
    print('Native source matches 16 binary pairs and 64 signed contexts')
    if len(sys.argv)>1:
        def run(f):
            z=subprocess.run([sys.argv[1],'run',str(f)],text=True,capture_output=True)
            assert z.stdout,z.stderr
            r=json.loads(z.stdout)['payload']
            assert r['input']['source_sha256']==hashlib.sha256(f.read_bytes()).hexdigest()
            return r['result']
        a=run(p);j=a['judgments']
        assert a['all_satisfied'] and len(j)==23
        print(len(j),'native judgments,',sum(x['mode']=='refute' for x in j),'negative controls')
        with tempfile.TemporaryDirectory() as d:
            bad=Path(d)/'Reverse.obl'
            bad.write_text(generate().replace('refute covers','prove covers',1))
            assert not run(bad)['all_satisfied']
            print('Reversed demand rejected')
