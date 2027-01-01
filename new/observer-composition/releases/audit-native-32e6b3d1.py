"""Optional supplement. Run with Python 3 -B and pass the path printed after 'Replaying in'."""
import sys,os,json,tempfile,hashlib
from pathlib import Path
from zipfile import ZipFile
if not __debug__:raise RuntimeError('Assertions required')
work=Path(sys.argv[1]).resolve()
out=Path(__file__).resolve().parent
os.environ['B']=str(work/'target/release/obelisk-lang')
sys.path.insert(0,str(work/'observer-composition/relative'))
os.chdir(sys.path[0])
import seam as model
word='DXCXYXBXBYBYAXCDY'
fwd=word+'BABDCD'
model.tape=fwd+fwd[::-1]
model.cuts=[16,30]
assert all(model.move(v,word)==model.move(v,model.program['u'])for v in model.c)
assert [i for i in range(1,46)if model.c.index(model.move(model.c[0],model.tape[:i]))in model.sym]==model.cuts
data={}
with tempfile.TemporaryDirectory()as t:
    sys.argv=['supplement','--export',t]
    switched=model.change_word(1)
    for bank in 'EU':
        for tag,cmd,answer in [('One',model.tape,1),('Fault',switched,0)]:
            key=bank+tag
            row=model.native(bank,tag,cmd,answer)
            src=Path(t,key+'.obl').read_bytes()
            assert hashlib.sha256(src).hexdigest()==row['source']and row['target']==answer
            print(key,row['source'])
            data[key+'.obl']=src
    saved=out/'one-link-32e6b3d1.zip'
    if saved.is_file():
        with ZipFile(saved)as z:
            for name,raw in data.items():assert z.read(name)==raw
    else:
        for name,raw in data.items(): (out/name).write_bytes(raw)
print('Verified 4 programs, 8 reversed judgments, 2 banks.')
