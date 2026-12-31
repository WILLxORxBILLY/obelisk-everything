"""Replay byte identities without Git. Source check adds comparison with the pinned objects."""
import subprocess as sp, os, hashlib
from pathlib import Path
h=[]
def pins(team,rev,d,paths):
    for file in paths.split():
        f=Path('peer')/team/Path(file).name
        ref=rev+':'+d+'/'+file
        if os.environ.get('CHECK_REFS')=='1':
            x=sp.check_output(['git','show',ref])
            if not f.is_file():
                f.parent.mkdir(parents=True,exist_ok=True)
                f.write_bytes(x)
            assert f.read_bytes()==x,ref
        h.append('\t'.join([str(f),hashlib.sha256(f.read_bytes()).hexdigest(),rev,d+'/'+file]))
pins('origin','178d65827210d60fc7b802af8938880bd38f8bf4','new/relational-origin','REPORT-22.md REPORT-23.md persistence/JunctionCheck.obl persistence/Half.lean persistence/Halves.obl persistence/TwoBitsOnEdges.obl')
pins('scan','0504bc0f59790fc3d7e4403e6638b57cae6dacb7','new/blueprint-joint','REPORT-09.md PROOF.md lean/Joint.lean')
pins('entropy','05f968ac3ff4eae628b3183975ecf84b255c3e3a','new/entropy-geometric-frontier-20261228/triangle','Reading.md Closure.md native/RankFour.obl')
pins('integration','da84c804e83f735fb75ae5033493254aa84c1a13','new/integration/report-11','01-path.md')
f=Path('pins.tsv')
if os.environ.get('CHECK_REFS')=='1' and not f.exists():f.write_text('\n'.join(h)+'\n')
assert f.read_text().splitlines()==h
print('Source files verified',len(h))
if os.environ.get('CHECK_REFS')=='1':print('All source files matched the requested Git objects.')
