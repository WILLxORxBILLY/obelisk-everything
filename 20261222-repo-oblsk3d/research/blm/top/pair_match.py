#!/usr/bin/env python3
"""Match top report to canonical bytes and inspect bottom placements, not volumes."""
from pathlib import Path
import json, hashlib, math
p=Path('/Users/founder/.hermes/artifacts/obelisk-system-cycles-20261031/blm')
t=p/'top'; canon_path=p/'PAIR-CANONICAL-STORY.json'; raw=canon_path.read_bytes()
sha=hashlib.sha256(raw).hexdigest(); assert sha=='e6a1b4782b1f89bda6ce67b04efdb942622a78827df2fe10104c27368ffa7947'
canon=json.loads(raw); mp=p/'bottom/MAP.json'; mapraw=mp.read_bytes(); m=json.loads(mapraw)
bottom=json.loads((p/'bottom/STORY-AGREEMENT.json').read_text()); top=json.loads((t/'STORY-AGREEMENT.json').read_text())
ids=[x['id'] for x in canon['moments']]
assert ids==[x['id'] for x in m['moments']]==[x['id'] for x in bottom['moments']]==[x['id'] for x in top['moments']]
assert all(x['story']==y['story'] for x,y in zip(canon['moments'],bottom['moments']))
assert all(x['story']==y['story'] for x,y in zip(canon['moments'],m['moments']))
C={moment['id']:{cell['cell_id']:cell for cell in moment['coordinates']} for moment in m['moments']}
assert sum(map(len,C.values()))==183
for moment in C.values():
 for c in moment.values():
  h,th,d=c['h'],c['theta_degrees'],c['d']; r=1-h+d
  assert 0<=h<1 and d>=0 and abs(c['x']-r*math.cos(math.radians(th)))<2e-8 and abs(c['z']-r*math.sin(math.radians(th)))<2e-8

def triple(moment,cell):
 q=C[moment].get(cell)
 return 'absent' if q is None else f"({q['h']:.3f}, {q['theta_degrees']:.1f}°, {q['d']:.3f})"
notes={
'M00':'The scenario has low C00/C05/C18 care and response, alongside high C09 proposal and middle C11 oversight. This is an existing differentiated baseline; no preceding gap sign exists.',
'M01':'Correct my earlier generic no-change possibility: the actual bottom snapshot interpolates changes already. C05 and C18 d rise from .380/.360 to .430/.425 while C00 d falls .120→.100, with h and azimuth also changing. These are imposed interpolation, not consequences measured from the killing.',
'M02':'At the emergency keyframe C00 is (.200,225°,.080), C05 (.220,125°,.480), and C18 (.240,115°,.490). Local/input care and local/output police response differ in direction and departure. Their distinct tent support and overlap require an actual drawing; the death, violence, or care does not determine d.',
'M03':'C11 becomes (.640,260°,.240) from (.607,251.7°,.260): a more constitutive, nearer-input, lower-d oversight reception in the stipulated map. Meanwhile C05 d .480→.463 and C00 d .080→.090; no uniform motion or computed whole-gap sign follows.',
'M04':'C09 is (.840,95°,.160), C16 (.720,95°,.290), C10 (.780,65°,.240). Contrary to any generic claim of an angular split of these rivals, C09 and C16 share 95° in this map, while C10 is 65°. They differ in height and d; only a calculated drawing can establish upper lobes or a neck.',
'M05':'C11 moves from (.670,267.5°,.230) to (.700,275°,.220): across the input pole toward global/input, while low C05 remains distinct. This represents locally received federal scrutiny, not the federal institution as a local cell. Height increase is order-defining role, not rank.',
'M06':'C19 enters only here at (.480,90°,.200), a mid-height output vote. C09 persists at (.820,115°,.180), and C16 at (.760,85°,.270); the modeled ballot event, not the people or proposal, exits next. Replacement of A is not implied.',
'M07':'C19 is absent; C11 is (.760,260°,.190), C09 (.787,121.7°,.187), and C04 is (.300,205°,.140). C04 is a broad practice, not the 2021 city team retroactively existing at M00. Its interpolation and continuity are scenario choices, and city service launch and DOJ staffing reports are separately sourced historical claims.',
'M08':'C17 is born at (.850,325°,.140), a high global/input state-order duty. C11 remains separate at (.760,257.5°,.185); C05 is (.270,150°,.360). This supports distinguishing formal duty from low implementation, not concluding effective compliance or any exact upper-gap increase.',
'M09':'C17 becomes (.830,330°,.160), C09 (.720,135°,.200), C11 (.760,255°,.180), C05 (.250,155°,.370). These are differentiated stipulated motions and a persistent order, not a demonstrated return or rebound. Late practical and movement persistence still need evidence.'
}
assert set(notes)==set(ids)
lines=['# Matched top-down report — Minneapolis, 2020–2023','',f'**Canonical story SHA-256:** `{sha}`. I accept this selected main arc, with the qualifications below. It is an application scenario, not theory adoption or historical coordinate calibration. The ten story passages below reproduce the selected canonical story; this is my signoff, not a claim the other role has signed.','', '**Coordinate basis actually inspected:** `bottom/MAP.json`, SHA-256 `'+hashlib.sha256(mapraw).hexdigest()+'`. The file contains 183 illustrative cell placements. No `bottom/MATCHED-MAP.json` was present at the one read in this turn; no polling. Top `MAP.json` remains my earlier conditional map, not a replacement for these placements. Candidate A is fixed conditionally: “Public safety in Minneapolis must protect Black life with equal public accountability.” Its actual operativity remains unknown.','', '## The shared sequence and coordinate-matched interpretation','']
for x in canon['moments']:
 lines += [f"### {x['id']} — {x['title']}",'',x['story'],'','**Top reading of the actual bottom map.** '+notes[x['id']],'']
lines += ['## Corrections, branches and limits','',
'1. **Staffing is evidenced, not merely possible.** My initial report said concrete staffing shortages were not established by *my checked evidence*. The bottom report cites DOJ’s 2023 findings for hundreds of MPD officer departures since 2020 and insufficient replacement recruiting. Accept this as the cited DOJ-reported staffing constraint, not as a finding of its cause, every agency’s shortage, elite overproduction or a measured geometric outcome. Bottom also cites the city for the December 2021 behavioral crisis-response launch; the service may request backup. Those are additions to the canonical M07 main arc, not an alternate date or a claim the same city program existed at M00.',
'2. **My top map had 18 labels; bottom has 20.** The matched case adopts bottom C18 as distinct police crowd response and C19 as the vote-only event, while C17 specifically means 2023 state settlement duties. Top C17’s broader provisional “compliance and monitoring” label is not identical. C12–C14 denote locally received national framing or donations, not occupants outside the system. These are exact vocabulary differences, not evidence of disagreement over the event.',
'3. **Main arc versus branches.** The canonical story is the main sequence. Alternative plausible placements, different levels of persistence or changing an axiom are explicitly branches, not extra competing main events. The equal-humanity wording in my seed is related to, but not necessarily equivalent to, the equal-accountability A selected here. A genuine replacement needs a new invocation.',
'4. **What is and is not derived.** The ten readings use actual h, θ and d in the bottom map; a script independently checked all 183 displayed points against r=1−h+d and the Cartesian formula. A one-point birth or exit does not alone determine tent support, because coverage by other cells in the same snapshot and the actual drawing matter. I did not calculate a tent/shadow envelope, band volumes, or whole-gap signs. My earlier every-moment “underdetermined” statements are not a numerical fit to this particular coordinate set. Precisely unresolved are the overlap/outer-support calculation at each height and sector, the chosen common drawing and hence each transition’s volume sign; equally, a sector rotation alone cannot decide volume. Conditional possibilities in the initial top MAP remain named alternatives, not asserted results for the bottom map.',
'5. **Meaning of upper structure.** City officials, police representatives, movement advocates and oversight interpreters compete to specify safety and enforceable duties, which connect to actual roles, training and material provision. A position is high because the represented claim defines order, not because its holder is powerful or morally good. Evidence for recruitment difficulty does not itself establish elite overproduction, a purge or replacement of governing elites.',
'6. **Historical reading unavailable.** Every plotted coordinate is illustrative, not a historical measurement. L2 is unknown and cannot be inferred from protest size, votes or staffing. L3 is normalized signed gap decrease, not the gap. With operativity and measurement unresolved, no historical V or State Law verdict is claimed. No convex-hull bridge; tent/shadow remains a working default, not an adopted selection.',
'', '## Evidence and sources','',
'The canonical narrative uses the state/municipal timeline, city ballot results and locally situated interviews, with additional bottom-report sources for the city crisis-response program and DOJ staffing. The bottom report’s citations supply those two particulars; I did not independently reread the linked PDF documents in this signoff turn.','',
'- Minnesota human-rights investigation: https://mn.gov/mdhr/mpd/about/index.jsp',
'- City ballot question and result: https://vote.minneapolismn.gov/results-data/election-results/2021/ballot-questions/',
'- City state-investigation timeline: https://www.minneapolismn.gov/resident-services/public-safety/police-public-safety/investigations-settlement-agreement/investigations/mdhr/',
'- Participant interview project (situated account): https://turtleroad.org/2020/07/07/minneapolis-uprising/',
'- DOJ findings, cited by bottom for staffing: https://www.justice.gov/d9/2023-06/minneapolis_findings_report.pdf',
'- City crisis-response program, cited by bottom: https://www.minneapolismn.gov/media/-www-content-assets/documents/BCR-Infographic-2.2.22.pdf','']
(t/'MATCHED-REPORT.md').write_text('\n'.join(lines))
signoff={'canonical_story_sha256':sha,'agree':True,'corrections':['My prior report did not have direct staffing evidence; bottom cites DOJ for officer departures and insufficient recruitment, which I accept as a source-attributed constraint, not proof of its cause or elite overproduction.','Canonical M07 includes the December 2021 crisis-response launch and distinguishes April 2022 findings from July 2022 principles; neither implies the city program existed before launch.','The bottom map adds C18 crowd response and C19 vote-only; C17 is the specific state settlement duty. Earlier top C17 was broader.','My generic M01 possibility of unchanged positions is not the actual bottom coordinate sequence: interpolation changes multiple cells. In M04 C09 and C16 share 95°, so angular separation of those two is not an actual map fact.'], 'unresolved':['No tent/shadow volume or band/sector outer-support calculation was performed on the 183 bottom placements; whole-gap transition signs and numerical parity remain unknown.','A operativity, empirical coordinates, activation, effective compliance and actual local funding/attrition remain unknown.','Bottom MATCHED-MAP.json did not exist when read once; no later-edition parity is claimed.','Partner signoff is not claimed or inspected.']}
(t/'PAIR-SIGNOFF.json').write_text(json.dumps(signoff,indent=2,ensure_ascii=False)+'\n')
print('SHA',sha,'moments',len(ids),'coords',sum(map(len,C.values())),'bottom_MAP',hashlib.sha256(mapraw).hexdigest(),'all cartesian checks passed; signoff true')
