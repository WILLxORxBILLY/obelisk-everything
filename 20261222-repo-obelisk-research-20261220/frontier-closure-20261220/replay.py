from proof import *
import difflib
src=root.parent/'em-p2-c4-helix-paulis/CarbonHelixProbe.lean'
p=root/'HelixPrefix.lean'
p.write_bytes((root.parent/'frontier-second-pass-20261220/work/repairs/HelixPrefix.lean').read_bytes())
a=p.read_text().splitlines(True)[:2400];b=(root/'FinalTail.lean').read_text().splitlines(True)[5:]
(root/'ExactChanges.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),a+b,fromfile='CarbonHelixProbe.lean',tofile='joined.lean')))
for f in ['HelixPrefix','FinalTail','OriginalTrie','Bridge','Equivalence']:
 if run('Clean',root/(f+'.lean'),900):break
