from pathlib import Path
import subprocess,sys,tempfile
source=Path('Triple.lean').read_text()
for a,b in [("r.2.1.2)","false)"),("q r.1)","false)"),("act ax (act ax (live false))","act ax (live false)")]:
    assert source.count(a)==1
    with tempfile.TemporaryDirectory() as dst:
        path=Path(dst)/'False.lean';path.write_text(source.replace(a,b))
        r=subprocess.run([sys.argv[1],'--trust=0',str(path)],capture_output=True)
        assert r.returncode!=0 and b'error:' in r.stdout,r.stdout[:350]
        print("rejected",a,"to",b)
