from proof import *
import difflib
p=next(root.parent.glob('em-p2-c*/CarbonHelixProbe.lean'))
s=p.read_text().splitlines(True);before=''.join(s[:2400])+'\nend CarbonHelixStudy\n'
for j in [2375,2376,2395,2396]:
 assert 'simp only' in s[j-1]
 s[j-1]=s[j-1].rstrip()+' <;> rfl\n'
after=''.join(s[:2400])+'\nend CarbonHelixStudy\n'
q=root/'work/repairs/HelixPrefix.lean';q.write_text(after);q.with_suffix('.diff').write_text(''.join(difflib.unified_diff(before.splitlines(True),after.splitlines(True))))
run('Repair',q,210)
