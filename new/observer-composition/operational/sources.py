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
pins('dec','d92abba426b55635cc47e15e88d22c280556e9bf','recovery-20261228/reports',
     'Codex-midnight-to-morning-breakthrough-chain.md Codex-verbatim-load-bearing-excerpts.md THE-OPERATIONAL-SPINE.md')
pins('origin','6333ecd04aa99900458c8108a386f00ddcead457','new/relational-origin',
     'REPORT-15.md REPORT-16.md REPORT-17.md direction/Local.lean direction/Arrow.lean direction/Direction.lean direction/Orbit.lean direction/Orbit.obl')
pins('integration','c07104376417a36c17f66ba8b06975627c9276b8','new/integration/report-10',
     'README.md 01-normal.md 02-algebra.md 03-breaks.md 04-certificate.md 05-stars.md Toggle.lean Toggle.obl')
pins('entropy','324c6d2de2f7d851c151a7e967b0858a35eed4bb','new/entropy-geometric-frontier-20261228/action',
     'README.md Dynamics.md Control.md Extrema.md origin/Origin.md native/Native.md lean/Action.lean lean/Pulse.lean native/Menus.obl native/Plane.obl native/Packet.obl')
pins('blueprint','7a650b1dd9ef88da0cd58b28cefba864d8514d73','new/blueprint-exterior',
     'REPORT-07.md FACTOR.md INDEX.md PORTS.md NATIVE.md lean/Exterior.lean native/Plane.obl native/RankFour.obl native/Products.obl circuits/Join.obl circuits/Pair.obl')
pins('cut','fbc4b881932d40d26307a1499eeb9fbb1ac14144','new/relational-origin','REPORT-18.md persistence/Cut.lean persistence/DegreeTwo.obl persistence/Idle.obl persistence/Split.obl')
pins('triangle','f3787f8d29bc47dfc12c0d1dd4b415a5db00d1ed','new/entropy-geometric-frontier-20261228/triangle','Meridian.md pulse/Pulse.md')
pins('degree','059b91cb886d942d57efc267251c3b84bb495491','new/relational-origin','REPORT-19.md persistence/Degree.lean')
pins('scan','71b2f4498d796ef9c953e08d77555dae9cd1ceec','new/blueprint-scan','lean/README.md lean/Scan.lean')
pins('joint','f0fadb4e624d78769c1133a78305e45a3351b874','new/entropy-geometric-frontier-20261228/triangle','Packet.md native/Packet.obl native/RankFour.obl')
pins('join','ba6ed421e69fc883e488592bad55894e981bba55','new/relational-origin','REPORT-20.md REPORT-21.md persistence/control.py persistence/join.py exterior/Links.lean persistence/Echo.lean persistence/Join.lean persistence/Anonymous.obl')
pins('scan','955d643f2fb0a939497ce750f03a17fbd5e96e8e','new/blueprint-scan','REPORT-08.md PROOF.md')
pins('echo','d2b4a76509706cfbfdd8bc8a89b3d16a9c33a744','new/entropy-geometric-frontier-20261228/triangle','Closure.md Reading.md native/RankFour.obl echo.log')
f=Path('pins.tsv')
if os.environ.get('CHECK_REFS')=='1' and not f.exists():f.write_text('\n'.join(h)+'\n')
assert f.read_text().splitlines()==h
print('Source files verified',len(h))
if os.environ.get('CHECK_REFS')=='1':print('All source files matched the requested Git objects.')
