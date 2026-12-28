from proof import *
import difflib
q=root/'work/repairs/HelixTail.lean';s=q.read_text().splitlines(True)
s[3107-1]=s[3107-1].rstrip()+' <;> rfl\n'
s[4396-1]='      change bits16AndSignsToTok4 (tok4SympBits (cl2ToTok4 c)) false false false false = some (withSigns4 (cl2ToTok4 c) ⟨false, false, false, false⟩) at h00\n'
s[4737-1]='  unfold optQecCostCH lookupTok4 at hrank ⊢\n  unfold optUnsignedCostCH at hrank\n'
s[4743-1]='    try dsimp only at hrank ⊢\n' if 'dsimp' in s[4743-1] else s[4743-1]
out=q.with_name('HelixRepaired.lean');out.write_text(''.join(s))
out.with_suffix('.diff').write_text(''.join(difflib.unified_diff(q.read_text().splitlines(True),s)))
run('Repair',out,420)
