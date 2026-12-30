"""Run in the exclusion directory with Lean on PATH. Uses no study object cache."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os,re,subprocess,sys

root = Path(__file__).resolve().parent
math = Path(sys.argv[1]).resolve()
version = subprocess.check_output(['lean','--version']).decode().strip()
pin = subprocess.check_output(['git','-C',math,'rev-parse','HEAD']).decode().strip()
assert "611c117bfaf7b7ae1cfcf246ce6fba31e8f509e9" in version
assert pin=="fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
print(version,pin,sep='\n')
groups=[("../..","Protected Cube Dual Degree Uniform Gates Half Translate Bound","logs"),
        ("..","Promise Wrap Cap Cover Join Separate Local","logs"),
        ("../atlas/ramsey","Ramsey","."),("../atlas/history","History","."),("../atlas/native","PairFamily","."),
        ("../atlas","Order Independent Bridge Messages Switch OneBit","logs"),
        ("../witness","Fix Guard Trace Omit Tags","."),("../witness/blueprint","Stops","."),
        ("../bridge","CoverSide Separator Pull Tail Escape Common Sides","."),
        ("../sensitivity","Masked Fibre SignCost Tags4 Palette Arms Orbit","."),
        (".","Conflict Reserve Slots Headroom Stages",".")]
with TemporaryDirectory() as place:
    paths=[place,math/".lake/build/lib/lean",*sorted((math/".lake/packages").glob("*/.lake/build/lib/lean"))]
    env=dict(os.environ, LEAN_PATH=os.pathsep.join(map(str,paths)))
    cmd=['lean','-j2','-DwarningAsError=true']
    allmods=[]
    new=0
    for folder,mods,logs in groups:
        base=root/folder
        for name in mods.split():
            src=(base/(name+'.lean')).read_text()
            assert not re.search(r"\b(sorry|admit|native_decide|axiom|unsafe|run_cmd)\b",src)
            out=subprocess.check_output([*cmd,'-o',Path(place)/(name+'.olean'),name+'.lean'],cwd=base,env=env)
            assert out==(base/logs/(name+'.log')).read_bytes(),name
            deps=re.findall(rb"depends on axioms: \[([^]]*)\]",out)
            assert all(set(d.split(b", "))<={b"propext",b"Classical.choice",b"Quot.sound"} for d in deps)
            n=len(deps)+out.count(b"does not depend on any axioms")
            assert n==src.count("#print axioms ")>0
            if not folder.startswith('..'):
                new+=n
            allmods.append(name)
            print(name,n,"reports",flush=True)
    mixed=Path(place)/"Together.lean"
    mixed.write_text("".join("import "+m+"\n" for m in allmods))
    assert subprocess.check_output([*cmd,mixed],cwd=place,env=env)==b''
    print("PASS",len(allmods),"modules imported together,",new,"new reports")
