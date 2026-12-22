#!/usr/bin/env python3
import json, pathlib, hashlib, datetime
p=pathlib.Path(__file__).resolve().parent
f=p.parent/'PAIR-CANONICAL-STORY.json'; raw=f.read_bytes(); sha=hashlib.sha256(raw).hexdigest()
assert sha=='bd9c97f31625f6218be93d3215dd949fbabdd7eec00490f148b424689d9d5c6c'
c=json.loads(raw); ms=c['moments']; assert [m['id'] for m in ms]==[f'M{i:02}' for i in range(12)]
conflicts=[
 'Original bottom report, map story and agreement assert an authorized preparatory pilot at M05 and its suspension at M07. Canonical story rejects that: no authorized pilot or new-unit classroom implementation before the scandal; M07 pauses the proposed unit. The bottom worker must independently issue its matched map assessment; no result is assumed here.',
 'The top and bottom numeric maps are different specifications. The top report’s tent-gap curve is only for its own numeric map and is withdrawn as a claim about the bottom map. No bottom-map union-volume calculation or equality check was performed in this signoff.',
 'At M06 the canonical story treats authenticity and responsibility as under investigation. A C13 nondisclosure state can be a provisionally placeable observation, not an established attribution to the administrator before the M09 audit. The action predates discovery and should not be depicted as first happening at M06.',
 'The top example stipulates L2=.70 on M03–M04; the bottom stipulates .65 on M00–M11. These are different windows and illustrative inputs, not identical paired readings. A single common activation input has not been selected.',
 'The tent is one unselected drawing candidate; individual social coordinates, C13 placeability, grid error bounds and normalization remain assumptions. No empirical validation, L3 or V is established.'
]
assess=[
('M00','Bottom C03=(.27,230°,.25), while top C03=(.20,220°,.30): the translation/access tent starts at a different height, bearing and departure. The former top baseline volume 0.2474 is not the bottom baseline.'),
('M01','Access and materials remain story-consistent placement hypotheses, but the old whole-gap increase is not a bottom-map result. A changed coordinate can be hidden by an existing tent, so no sign follows from one cell alone.'),
('M02','Competing duties rise in the bottom specification; do not transfer the top map’s upper-band expansion or global-sector increase without drawing its positions.'),
('M03','Bottom C07 is (.78,255°,.20); the top C07 is (.82,210°,.33). The parent-review duty has a substantially different local/input bearing and degree of departure, so the top’s sector shear and net increase are not established for the bottom map.'),
('M04','Bottom C03=(.27,245°,.46), top C03=(.20,230°,.68); bottom C02=(.23,205°,.36), top C02=(.12,115°,.42). Thus the top claim of a strong lower input/local expansion is not numerically matched: bottom material allocation points local/input rather than output. An access bottleneck is story, not a computed tent volume.'),
('M05','Outside advice is input to the district and the old curriculum continues. No pilot is authorized. Do not attribute the prior top input-sector +.0498 or whole +.0581 to bottom coordinates. Bottom must assess whether its preparatory-pilot assumptions affected placements.'),
('M06','Bottom C08=(.83,10°,.38), top C08=(.86,75°,.23). Bottom models the duty’s institutional enforceability as substantially more outward and more global; top moved its normative position differently. Its earlier output-only bulge and +.0762 are not bottom-map predictions. Responsibility remains provisional at discovery.'),
('M07','The canonical pause is of the unapproved unit, with old teaching retained. The bottom’s prior pilot-pause narrative is superseded. C13’s disappearance and audit birth do not alone establish the top map’s negative whole-gap sign: their tent regions can overlap other cells.'),
('M08','Two members are replaced, one pro-consultation and one pro-narrower unit; a continuing incumbent favors consultation. Upper agency changes through role authorization and mid-level decisions, not people literally at the apex. The top map’s local-to-output sector change is not verified for bottom.'),
('M09','Bottom C03=(.34,225°,.25) after translated notice; top C03=(.22,240°,.25). Although both stipulate reduced departure relative to their earlier placements, their different heights and directions prevent transferring the former total −.1366. A more inclusive upper procedural duty acts through funded translated access.'),
('M10','Bottom C01=(.21,105°,.17); top C01=(.23,95°,.13). Both locate actual teaching low and output-oriented, but the precise lower/output contraction and prior −.0462 are not computed for the bottom map.'),
('M11','Bottom C16=(.54,285°,.18); top C16=(.50,190°,.23). Monitoring is input-oriented in the bottom map but nearer local in the top map. Family exits are represented in each, but the top’s lower-local rebound and +.0626 are not automatically the bottom-map result.')]
assert [a for a,b in assess]==[m['id'] for m in ms]
report='# Matched top-down report — canonical fictional episode\n\n'
report+='**Signoff:** I agree to the parent-selected main arc bound to SHA-256 `'+sha+'`. This is one worker’s signoff, not a claim the bottom worker has signed. Original REPORT.md and MAP.json are retained as prior independent proposals. This edition supersedes their story and all numerical claims as descriptions of the partner map.\n\n'
report+='## Exact canonical main arc\n\n'
for m in ms: report+=f"### {m['id']} — {m['title']}\n\n{m['story']}\n\n"
report+='## Corrections and concrete remaining conflicts\n\n'+''.join(f'- {x}\n' for x in conflicts)+'\n'
report+='## Comparison to bottom map — specific conditional limits\n\n'
report+='The bottom MAP.json was read once, and the bottom report supplies its keyframe examples. The comparison below uses those actual reported anchors. The complete bottom volume was not recalculated in this bounded signoff: no parity, equality, or bottom whole-gap sign is claimed. Local placements are not themselves gap volumes.\n\n'
for i,t in assess: report+=f'**{i}.** {t}\n\n'
report+='''## What the common geometry can still say

Candidate A is accessible public education through accountable collective governance, stipulated operative throughout. Upper h represents the order-defining duties and their enforcement, not persons ranked by influence. Board incumbents and challengers compete over who may authorize curriculum and consultation; the bearing of their articulated duties has meaning. At the hearing those high claims are bottlenecked by seats, interpreter time and training capacity; after the negotiated rule, translated notice and teacher preparation make a constitutional bargain material. Access shortfalls in turn give reformers a reason to contest authority. This is a specified causal story, not proof that elite overproduction caused the dispute. C03, C07 and C08 have visibly different bottom/top placements; no rigid rotation or assumed split represents that differentiation.

For an actual comparison, apply the same declared tent/shadow rule to the **bottom worker’s final matched map**, run the same 90³ and 130³ midpoint quadrature and compare bands and angular sectors. Tent is a conditional working choice, not an adopted theory rule, and the hull of multiple cells is excluded. A same-volume rotation can still change global/input/local/output meaning; local narrowing does not guarantee total narrowing. Neither scandal nor disagreement gives departure by identity. A stipulated L2 is not inferred from turnout and L3 is a normalized endpoint decrease, not gap. Until a normalization and the required State Law conditions are supplied no V is computed.
'''
(p/'MATCHED-REPORT.md').write_text(report)
matched={'canonical_story_sha256':sha,'status':'canonical_story_agreed_top_only_bottom_map_not_numerically_recomputed',
 'main_arc':ms,'partner_map':'../bottom/MAP.json','partner_final_matched_map':'not assumed available; bottom worker responsible',
 'numerical_status':'Original top and bottom coordinates differ. Prior top gap curve is not a bottom-map curve. No pair-level numerical parity is asserted.',
 'moment_assessments':[{'id':i,'bottom_map_assessment':t} for i,t in assess], 'concrete_remaining_conflicts':conflicts}
(p/'MATCHED-MAP.json').write_text(json.dumps(matched,ensure_ascii=True,indent=2)+'\n')
sign={'canonical_story_sha256':sha,'agree':True,'role':'top','scope':'Parent-selected fictional main arc only; neither theory adoption nor numerical-map agreement.',
 'canonical_main_arc_exact':True,'concrete_remaining_conflicts':conflicts,'files':['MATCHED-REPORT.md','MATCHED-MAP.json','PAIR-SIGNOFF.json'],
 'checks':['Canonical source file SHA-256 equals requested digest','Main-arc moment objects copied directly from parsed canonical source','Top and bottom reports and story-agreement Markdown/JSON read','Both numeric maps read; concrete differing coordinates cross-checked with both reports','No partner volume recalculation claimed'],
 'completed_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat()}
assert all(m['story'] in report for m in ms)
assert json.loads((p/'MATCHED-MAP.json').read_text())['main_arc']==ms
(p/'PAIR-SIGNOFF.json').write_text(json.dumps(sign,ensure_ascii=False,indent=2)+'\n')
print(json.dumps({'canonical_story_sha256':sha,'agree':True,'canonical_moments':len(ms),'files':sign['files'],'conflicts':len(conflicts)},indent=2))
