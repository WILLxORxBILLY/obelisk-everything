#!/usr/bin/env python3
import ast, hashlib, json, math, pathlib
import numpy as np
P=pathlib.Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/fbi/top')
B=P.parent/'bottom/MAP.json'; C=P.parent/'PAIR-CANONICAL-STORY.json'
source=(P/'build_top_map.py').read_text(); tree=ast.parse(source)
node=next(n for n in tree.body if isinstance(n,ast.FunctionDef) and n.name=='profile')
ns={'math':math,'np':np}; exec(compile(ast.Module(body=[node],type_ignores=[]),'profile','exec'),ns)
profile=ns['profile']; bottom=json.loads(B.read_text()); canonical=json.loads(C.read_text())
assert [x['id'] for x in bottom['moments']]==[x['id'] for x in canonical['moments']]
def direction(v): return 'up' if v>1e-5 else 'down' if v < -1e-5 else 'same_within_1e-5'
out=[]
for i,m in enumerate(bottom['moments']):
    pts=m['points']; fine=profile(pts,72,216,60); coarse=profile(pts,48,144,40)
    row={'id':m['id'],'n':len(pts),'fine':fine,'coarse':coarse}
    if i:
        prev=out[-1]; row['whole']=direction(fine['total']-prev['fine']['total']); row['coarse_whole']=direction(coarse['total']-prev['coarse']['total'])
        row['bands']={k:direction(fine['bands'][k]-prev['fine']['bands'][k]) for k in fine['bands']}
        row['sectors']={k:direction(fine['sectors'][k]-prev['fine']['sectors'][k]) for k in fine['sectors']}
        row['coarse_bands']={k:direction(coarse['bands'][k]-prev['coarse']['bands'][k]) for k in coarse['bands']}
        row['coarse_sectors']={k:direction(coarse['sectors'][k]-prev['coarse']['sectors'][k]) for k in coarse['sectors']}
    out.append(row)
result={'source_bottom_map':str(B),'bottom_map_sha256':hashlib.sha256(B.read_bytes()).hexdigest(),'canonical_story_sha256':hashlib.sha256(C.read_bytes()).hexdigest(),'drawing':'union-of-separate-cell shadow/tents, same numerical profile as original top; no hull bridging','grids':'fine 72x216x60; coarse 48x144x40; not a formal error bound','status':'numerical illustration on bottom snapshot coordinates, not historical measurement','moments':out}
(P/'MATCHED-SHADOW.json').write_text(json.dumps(result,indent=2)+'\n')
for r in out:
 print(r['id'],r['n'],round(r['fine']['total'],6),r.get('whole','base'),r.get('bands',{}),r.get('sectors',{}),'coarse',r.get('coarse_whole','base'))
 print('grid disagreement',[(k,x) for k in ['bands','sectors'] for x in r.get(k,{}) if r[k][x]!=r['coarse_'+k][x]])
