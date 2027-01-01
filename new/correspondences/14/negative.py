from pathlib import Path
import subprocess,sys,tempfile
source=Path('ForkIndex.lean').read_text()
for a,b in [('= (d ^^ w) :=','= d :='),('^^ (fault && odd)) = d','^^ false) = d'),('dist a b < 4','dist a b < 2')]:
    assert source.count(a)==1
    with tempfile.TemporaryDirectory() as dst:
        p=Path(dst)/'False.lean'
        p.write_text(source.replace(a,b))
        r=subprocess.run([sys.argv[1],'--trust=0',str(p)],capture_output=True)
        assert r.returncode!=0 and b'error:' in r.stdout and b'decide' in r.stdout,r.stdout[:430]
        print('rejected',b)
