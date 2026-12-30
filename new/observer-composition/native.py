"""Write and test the F18 front end, including every single reversed verdict."""
from itertools import combinations
from pathlib import Path
import json, os, subprocess, tempfile

def source():
    text = """# Every exchange of two members of the five-axis frame.
model Five {
 port [a,b,c,d]
 compare = [[0,1,0,0],[1,0,0,0],[0,0,0,1],[0,0,1,0]]
}
p = other(a,b)
u = other(p,c)
v = other(p,d)
w = other(u,d)
case frame = [a,b,u,v,w]
read zero = [0,0,0,0,0]
"""
    names = list("abuvw")
    for i,j in combinations(range(5),2):
        x,y = names[i], names[j]
        r = x+y
        target = names.copy()
        target[i],target[j] = y,x
        text += f"t{r} = other({x},{y})\n"
        text += f"case out{r} = [" + ",".join(f"turn(t{r},{z})" for z in names) + "]\n"
        text += f"case aim{r} = [" + ",".join(target) + "]\n"
        for z in "abcd":
            text += (f"read err{r}{z} = other(compare({z},out{r}),compare({z},aim{r}))\n"
                     f"prove force(zero,0,err{r}{z},0)\n")
    return text + "refute covers(compare(a,frame),compare(b,frame))\n"

def run():
    program = source()
    path = Path('Five.obl')
    if not path.exists(): path.write_text(program)
    assert path.read_text() == program
    binary = os.environ['B']
    def check(p):
        return subprocess.run([binary,'run',str(p)],text=True,capture_output=True)
    good = check(path)
    assert good.returncode==0,good.stderr
    assert all(j["satisfied"] for j in json.loads(good.stdout)["payload"]["result"]["judgments"])
    lines = program.splitlines()
    n = 0
    with tempfile.TemporaryDirectory(dir='.') as work:
        alt = Path(work)/'Flip.obl'
        for i,l in enumerate(lines):
            if not l.startswith(('prove ','refute ')):continue
            v=('refute' if l.startswith('prove') else 'prove')+l[l.index(' '):]
            alt.write_text('\n'.join(lines[:i]+[v]+lines[i+1:])+'\n')
            trial=check(alt)
            assert trial.returncode==2,(l,trial.stderr)
            rows=json.loads(trial.stdout)["payload"]["result"]["judgments"]
            assert len(rows)==41 and [j["index"] for j in rows if not j["satisfied"]]==[n]
            n+=1
    print('native judgments',n,'baseline exit 0, single reversals exit 2 with sole rejected index',n)
if __name__=='__main__': run()
