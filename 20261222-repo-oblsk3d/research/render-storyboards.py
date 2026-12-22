from pathlib import Path
import json,re
ROOT=Path(__file__).parent
# Parent's connective semantic reading, separate from preserved paired-worker source bytes.
SEMANTICS={
'church':[
'Ordinary maintenance spans the whole height: the gospel obligation and congregational authority organize money, meals, youth work and repairs. The reference is consequential before anyone fights publicly.',
'The lower input layer loses slack while the upper succession arrangement is ambiguous. Scarce volunteers and repair money make rival priorities consequential; they are not just background scenery.',
'The new officeholder inherits an office and its accountability rule, not the apex itself. Recruitment is an incoming commitment; the call supplies authority that will later be contested.',
'Two interpretations of faithful service differentiate: a general outward mission and particular local obligations. Their directional divergence is meaningful even before much money or practice changes.',
'The upper disagreement reaches the middle allocation machinery. A proposed transfer can change decision practice without pretending the pantry has already lost its supplies.',
'The dispute becomes one about who can make an interpretation binding. Petition and recruitment are different input/output channels through which rival claims seek institutional force.',
'The conflict now crosses heights: formal authorization changes staffing and actual provisioning. The sanction is loss of a role, not deletion of the person or the whole pantry.',
'The compromise attempts to connect a general mission, local minimum provision and enforceable approval procedures. It is a new joint arrangement, not a uniform inward contraction.',
'The pastor appeals above the restriction while still claiming a form of congregational accountability. This is the narrow-A hinge: categorical abandonment of that accountability would require another invocation.',
'The authority contest sorts people and resources into two organizations. The original church keeps its property and reference; role-specific practices and support leave. The departed fellowship needs its own invocation.',
'Upper rules are rewritten to prevent recurrence while lower labor and provisioning are rebuilt. Institutional repair and material weakness coexist; a calmer meeting does not restore missing volunteers.',
'The remade church is smaller and financially thinner, with changed procedures and residual ties. It is not the baseline spun back into place, and fewer disputes are not automatically apathy.'
],
'waco':[
'Begin with ordinary care, labor, worship and outside ties, not a featureless isolated cult. Constitutive commitments are sustained through everyday material work.',
'Prophetic authority becomes more consequential for household roles and bodily safety. High placement belongs to the binding claim; the person, the enacted household rules and the harms are distinct.',
'External investigation and weapons-related practice place new demands on internal interpretation and resource choices. Federal suspicion does not itself measure the community’s distance from its reference.',
'The raid is a material discontinuity: injuries, deaths, care and negotiation become urgent. Do not animate casualties as inward motion or improved compatibility.',
'The perimeter constrains inputs, communication and physical options, while releases change household composition. Such a configuration can narrow in one sector while material vulnerability increases elsewhere.',
'The timing of exit is governed by a reported divine instruction. An upper constitutive interpretation redirects an immediately actionable material agreement; formal opposition and activation are not inferred from resistance.',
'Two distinct external mechanisms—negotiation and coercive pressure—interact with internal interpretation and care. The resulting strains are not a single cell turning through a generic crisis angle.',
'Releases, expulsions, voluntary exits and constrained remaining are different transitions. Preserve those identities; disappearing points cannot stand for a unanimous change of mind.',
'The manuscript links revelation, writing, interlocutors and a proposed physical exit. Whether this was a viable route or delay is disputed; show the competing interpretations without inventing the counterfactual.',
'Show destruction and deaths explicitly, with unknown surviving commitments left unknown. No complete post-fire geometry is supplied: an empty point set must not be read as zero gap, peace or restored fit.',
'Memory, testimony, legal proceedings and divergent surviving interpretations can persist without the site’s material system. Determine continuity separately from repetition of a name or preservation of a doctrine.'
],
'board':[
'Classrooms, budgets and complaint channels enact educational and governance obligations. Baseline inequality already gives the system structure; it is not an unstrained cone awaiting a scandal.',
'Local experience and material shortages travel upward into claims about what education should provide. Their visibility is an information change, not proof that the problems began at discovery.',
'The unit is still a proposed output. Competing inquiry and safeguarding obligations can both be high and highly activated without either abandoning public education.',
'Families and educators organize across, not simply into, occupational camps. Limited committee and training places constrain whose interpretation becomes an authorized program.',
'An overloaded input channel makes participation unequal while the concealed estimate already exists. Distinguish the social state from what observers currently know about it.',
'External advocacy and legal advice reorient incoming information and generalize the argument. Ordinary teaching continues; no pilot has been authorized in this selected story.',
'Disclosure cuts across the content coalitions: accountable process becomes the immediate upper issue. The omission predates discovery; responsibility and motive cannot be treated as settled yet.',
'The pause affects the proposal, not schooling itself. Investigation and disclosure may improve one rule while consuming time and delaying practical purchases elsewhere.',
'Authority is redistributed by election, leave and coalition sorting. Replacing officeholders does not move A; revised accountability demands can cut across substantive curriculum preferences.',
'New disclosure and access rules must bind a smaller affordable unit. One administrator leaves; the institution persists, and intent remains unproved despite the established omission.',
'The negotiated ought becomes actual classroom output, alternative assignments and teacher preparation. Residual opposition is compatible with ongoing provision and does not mechanically force departure outward.',
'Monitoring, splintering, family exit and the next budget sustain a changed configuration. The episode closes with institutional residue, not unanimous consensus or a return to the old state.'
],
'brands':[
'Country hospitality is enacted in food, labor, premises and repeat encounters; the logo is only one carrier. Keep practical local provision distinct from a chain-wide identity norm.',
'Market information is taken up as an upper claim that renewal is necessary to preserve viability. The diagnosis changes strategic obligations before every outlet has materially changed.',
'The managerial interpretation begins directing capital, menus and premises. Upper policy and low local practice therefore move at different rates and in different directions.',
'A new symbolic output is added while some old uses persist. The managerial claim of continuity and the artifact’s reception must not be collapsed into one coordinate.',
'Guest inheritance claims become more public and constitutive; public critics are a separate population. This is a route from local experience toward a generalized output claim, not merely louder sentiment.',
'Leadership first attempts interpretive repair and receives feedback rather than immediately reversing the artifact. Listening channels and retained practices are distinct cells.',
'The formal decision reverses, but the initial snapshot does not delete all new-logo artifacts. An upper concession and the speed of physical implementation are different transitions.',
'The modeled primary new-mark policy exits; meals, premises and the wider renewal problem remain. Reduced symbolic protrusion does not imply company-wide recovery.',
'The correction reaches capital and outlet practice: remodels pause and kitchen priorities change. This is feedback from contested identity into material allocation, not only a logo snapping back.',
'The bounded logo/test-remodel decisions are complete while business outcomes remain open. The illustrative map holds other cells and moves premises modestly inward; that is a specification, not a recovery measurement.',
'A fresh invocation begins for Jaguar: inherited design, owners, cars, dealers and service carry its identity. No arrow or gap comparison is valid across the restaurant/automaker boundary.',
'The electric-luxury program supplies a new high-level ought that must recruit capital and technical capability. It is a strategy under the candidate reference, not automatically a new reference.',
'The UK new-car sales channel stops while existing-owner service remains separately represented. This material firebreak has a precise boundary; do not erase all Jaguar activity worldwide.',
'The campaign projects a future identity before a customer-deliverable car exists. The important shape is vertical and directional differentiation between constitutive promise, symbolic output and engineering input.',
'Owners, critics and defenders do not constitute a single audience. Upper interpretations compete for authority, while public attention cannot establish either customer migration or activation.',
'Type 00 adds a tangible design witness but not production or deliveries. A low/mid output can substantiate a high claim while adding geometric footprint rather than necessarily shrinking the gap.',
'Engineering, investment and service must sustain the time between the identity claim and its commercial embodiment. Waiting is not a frozen empty interval; held keyframes are explicit modeling assumptions.',
'The revealed Type 01 is a new output identity, distinct from the concept and from sold cars. On the supplied bottom coordinates the diagnostic gap increases here; a product reveal is not automatically an inward move.',
'Industrial plans, training and pricing translate strategy toward production and prospective clients. Company plans and statements are not completed purchases or demonstrated commercial fit.',
'The selected commercial endpoint is open. The toy holds M18’s points, so deterministic drawing gives the same gap; that is not a forecast of future stasis, success or collapse.'
],
'blm':[
'The local ecology contains sustained care, enforcement, accountability organizing and unequal treatment before 2020. Do not treat the triggering event as creation of Black political agency.',
'A particular murder and its video challenge what public safety means and whom it protects. Harm, recognition and the dissemination of evidence are distinct; none is automatically a gap improvement.',
'Care, protest, enforcement, emergency response and property destruction have distinct actors and practices. Material provisioning and order-defining demands intensify together, rather than the whole system floating upward.',
'National attention and state legal intervention enter local institutions through different channels. They can empower local claims, create implementation burdens and change who is heard without constituting one movement organization.',
'Competing oughts about safety seek control of budgets, staffing and authorized institutional form. A resident can want both accountability and immediate protection; do not encode a forced binary allegiance.',
'The conviction is a specific criminal judgment, while a federal institutional investigation opens a different process. A victory in one output does not settle the constitutive design of public safety.',
'One charter route loses at the ballot; the demand, organizers and existing institution persist. The vote is a dated decision cell, not a reading of every voter’s purpose or disappearance of the reference.',
'Formal findings and reform commitments must become staff, training, records and services. An unarmed response program and staffing attrition can coexist; lower capacity need not track rhetorical commitment.',
'State duties and oversight become binding, with separate federal findings. An order’s upper institutional position is not proof of lower compliance or a completed federal decree.',
'End at an open local observation: ongoing care, policing, organizing and implementation. Do not depict either total movement collapse or final harmony simply because national attention changed.'
],
'kibbutz':[
'Equal standing is maintained through pooled earnings, common decisions, meals and care. The constitutive norm has lower material carriers; ideal and practice are not two disconnected populations.',
'External opportunity and unequal access to specialist roles expose a retention problem. Scarcity of recognized roles and care recognition may give rival claims leverage without proving elite overproduction.',
'Credit and debt pressures strike incoming resources and provisioning. The shock does not by itself decide whether equality is the problem or what the community should become.',
'Financial expertise gains institutional leverage while assembly scrutiny persists and some members leave. Distinguish practical accounting from the claim that experts should set binding rules.',
'Expertise, recognition and care become contested bottlenecks. Some people can threaten exit because their skills command outside income; others depend more heavily on common provision.',
'Two constitutional accounts compete under a broad mutual-responsibility reference: equal shares versus differential reward with guarantees. Both can be intensely activated; a thinner high layer is not simply a better society.',
'The vote changes the authorized rule, not all household practices instantaneously. If strict equal pooling was A rather than one interpretation of broad care, this is the boundary for a new invocation.',
'The earnings pool ends in the selected map while levy, minimum protection, charges and appeals are different surviving/new practices. Do not falsely retain the old pool under a new name.',
'Exit and retention sort people but do not delete every practice they supported. Claims about membership and fair care remain high as the distribution of income and responsibilities changes below.',
'Experience feeds back into new safeguards, contributions and care recognition. The emerging hybrid combines changed material flows with stronger or revised constitutional guarantees, not uniform descent in height.',
'The next generation maintains the hybrid and inherits its identity dispute. Name continuity cannot decide whether mutual care preserves equality or converts it into charity; keep the strict-A alternative explicit.'
],
'fbi':[
'Constitutional protection and security claims are attached to files, staffing and employment review. The proposed reference is not Hoover or the FBI’s self-description.',
'Repeated screening converts a general security duty into employment consequences. Personnel, evidence handling and adjudicative rules are a cross-height mechanism, not one high elite point.',
'McCarthy supplies an external political claim that vigilance is inadequate. The senator, headquarters, field agents and investigated people occupy different roles; do not merge them into one actor.',
'The censure weakens one prominent claimant without dismantling case machinery. In the matched toy the upper band contracts while total gap grows: a political reversal is not an institutional reset.',
'An authorization to disrupt adds a different practice from gathering information. High threat interpretations direct field outputs whose relation to the constitutional reference must be justified independently.',
'Targets and programs differentiate, and informant access exposes a separate operational tension. A useful source may participate in violence; that does not make every informant action COINTELPRO.',
'Broader targeting links headquarters threat classifications to local interventions and reports. Preserve the investigated groups’ own purposes rather than adopting the state’s labels as narrator truth.',
'Files, approvals, secrecy and retained relationships reproduce capacity. The stipulated anchors are held here, so the gap is unchanged even though repeated action and accumulated trace can affect future transitions.',
'Documents become public inputs challenging the machinery they once served. The matched map adds disclosure without deleting the earlier operations, so its diagnostic gap rises rather than instantly collapsing.',
'The formal captioned program exits, but a distinct case-by-case exception pathway remains. This is neither complete institutional disappearance nor evidence of full continuity under another name.',
'Leadership succession and external inquiry redistribute interpretive authority while files and consequences persist. Oversight adds its own high duties and middle review machinery.',
'New standards must be enacted through review and field behavior. The toy’s selected gap declines, but publication of rules alone establishes neither compliance nor redress; later history is outside this cycle.'
]}
TITLES={'church':'1. A local church and its new pastor','waco':'2. Branch Davidians at Mount Carmel / Waco','board':'3. One school district’s curriculum and governance conflict','brands':'4. Two brand-identity crises: Cracker Barrel and Jaguar','blm':'5. Minneapolis: Black life, public safety and accountable institutions','kibbutz':'6. A kibbutz moving toward privatization','fbi':'7. FBI anti-subversion: McCarthyism through COINTELPRO and oversight'}
STATUS={'church':'Constructed local story; not an observed congregation.','waco':'Historical episode with contested claims and unknown post-fire state.','board':'Constructed local story; no authorized pilot before the scandal.','brands':'Two distinct historical systems and invocations; Jaguar commercial endpoint remains open.','blm':'Source-grounded local ecology, 2015–2023; not the whole movement or one nonprofit.','kibbutz':'Source-grounded synthetic composite, not one measured historical kibbutz.','fbi':'Bounded institutional history, 1947–1976; not a claim McCarthy and the FBI are identical.'}
text='''# Obelisk: seven system stories, moment by moment

## What this is

Will asked for full system cycles whose geometry means something—not abstract shapes wobbling. Fourteen native Desktop agents (`gpt-6.1-terra`, high) worked in seven pairs: common story first, meticulous coordinates and top-down morphology second. Both authors of every case explicitly signed the same canonical-story SHA-256. Four further native Desktop agents checked history, semantics and geometry. The checker dispositions and final acceptance limits belong in `FINAL-REVIEW.md`; this story text does not silently upgrade their findings into approval.

The **story** paragraphs below follow the selected paired narrative, with explicit final-review corrections and qualifications where needed; compact source numbers are removed to avoid ambiguous cross-case numbering. Unchanged canonical JSON preserves exactly what the pair signed. Historical source ledgers stay in each case’s bottom and top REPORT.md. The **geometric meaning** paragraphs are a separately attributed parent synthesis. They state the causal/semantic relationship the display must preserve; they do not claim a geometric shape causes the historical behavior. Exact coordinates and identities are in `normalized/<case>.json`, with links and hashes back to the originals. Explicit checker corrections in FINAL-REVIEW.md take precedence for implementation.

## How to read the space

The normalized display is `(x,h,z)`. Height runs from material/practical embodiment toward constitutive, order-defining **ought**; occupants stay below the apex. This is why an elite or counter-elite layer matters: claims about who may authoritatively define the common order can direct appointments, budgets, sanctions, recruitment and practical work. A high-ranking person’s clerical act can be low, while a marginal dissenter’s binding constitutional claim can be high. People are not assigned one permanent height by social class.

The four azimuthal poles are **global 0°, output 90°, local 180°, input 270°**, relative to the declared system. Receiving a challenge, proclaiming a general rule, supplying an output, and responding to a particular local obligation are different orientations. Rotating between them changes meaning even if the cone’s symmetry leaves volume unchanged. Departures `d` are relative to the particular A, not outrage, moral wrongness or publicity; `r=1-h+d`. Cells are semantically labelled identities projected into these display coordinates, not a claim that three numbers exhaust high-dimensional meaning.

A is fixed within an invocation and is not a leader. A leadership purge, election loss or backlash need not replace the reference. Opposing an interpretation of A need not be apathy: **L2 concerns recognition of A as existential and consequential.** No historical activation scores are inferred from attention, protests or violence. The additional envelope region is the gap; L3 is normalized signed endpoint gap decrease, not the gap itself. No universal drawing or normalization is selected here. Drawing-dependent numerical examples stay conditional, and initial top maps cannot be substituted for the matched bottom map.

Elite competition is shown where the story supplies an actual route from claim to control and provision. **Elite overproduction is not established as a cause in these dossiers.** It would require a documented expansion of aspirants relative to binding roles/resources, followed through to competition, exclusion and consequences—not simply a crowded upper drawing.

'''
count=0
for case,notes in SEMANTICS.items():
 packet=json.loads((ROOT/'normalized'/(case+'.json')).read_text());moments=packet['moments']
 assert len(notes)==len(moments),(case,len(notes),len(moments))
 text+='\n# '+TITLES[case]+'\n\n**Status:** '+STATUS[case]+'\n\n'
 a=packet['candidate_A']
 if isinstance(a,dict):
  text+='**Separate candidate references:**\n\n'+'\n'.join('- **'+k+':** '+v for k,v in a.items())+'\n\n'
 else:text+='**Candidate fixed reference:** '+a+'\n\n'
 text+='The reference is an application proposal, not a newly adopted theory ruling or proof it governed every historical participant.\n\n'
 for m,note in zip(moments,notes):
  if case=='brands' and m['id']=='M00':text+='## Cracker Barrel — separate restaurant-brand invocation\n\n'
  if case=='brands' and m['id']=='M10':text+='## Jaguar — separate automotive-brand invocation\n\n'
  story=re.sub(r'\[\d+\]','',m['story'])
  if case=='waco' and m['id']=='M00':
   story+=' M00 and M01 are overlapping analytic moments, not evidence that all routine community life preceded leadership consolidation.'
  if case=='waco' and m['id']=='M04':
   story='This is an overlapping early perimeter/release interval: four children had already left on February 28. '+story
  if case=='waco' and m['id']=='M09':
   story+=' The 2000 Danforth investigation concluded that government agents did not start the fire and that certain Davidians did; some survivors disputed the government account. Its finding and its separate criticism of undisclosed pyrotechnic rounds must not be conflated, nor attributed to every resident.'
  if case=='brands' and m['id']=='M08':
   story+=' The company statement is datelined September 17, 2025, reproduced on a page headed October 1; that page does not by itself establish the decision date.'
  if case=='fbi' and m['id']=='M09':
   story=story.replace('while later similar action is represented separately and only where reported','while later similar acts are reported in the narrative but not individually placed; the separate C20 cell represents only an exception-authorization pathway')
  if case=='blm' and m['id']=='M06':
   story+=' This closes the specific ballot attempt; the subsequent 2023 implementation follow-through remains open.'
  if case=='church' and m['id']=='M08':
   story+=' The coordinate for this override claim is conditional on the call supplying meaningful and revocable congregational accountability. A mere assertion does not settle placeability; categorical rejection belongs outside this A’s invocation.'
  if case=='kibbutz' and m['id']=='M05':
   story+=' Disagreement with the hybrid is not itself departure from broad shared responsibility: the supplied radial shifts of the equality and care norms remain unresolved illustrative choices.'
  text+=f"### {m['id']} — {m['title']}\n\n{story}\n\n**Geometric meaning.** {note}\n\n"
  count+=1
 text+=f'**Technical companions:** `{case}/bottom/REPORT.md`, `{case}/top/REPORT.md`, both `MATCHED-REPORT.md` supplements, and `normalized/{case}.json`. Original reports are retained as evidence; later matched and final-review corrections govern the chosen main arc.\n\n'
text+='''# The common dynamic without erasing the differences

The recurring link is not “a crisis makes a shape expand.” A maintained order ties constitutive claims to roles, rules and material practices. A disruption changes what those commitments require; rival interpretations seek authorization, recruit support, allocate scarce resources and meet practical feedback. Sorting may remove a claimant without removing the apparatus, change practices without changing a broad reference, or destroy the material system without proving its surviving commitments disappeared.

The seven dossiers therefore do **not** share one mandatory ending. The church splits and rebuilds. The school district replaces a responsible administrator while continuing schooling. Cracker Barrel reverses specific branding and remodel decisions. Jaguar continues an open commercial transformation. Minneapolis carries an unfinished safety/accountability struggle into legal duties and implementation. The kibbutz maintains a disputed hybrid. The FBI loses one political claimant, reproduces covert machinery, then undergoes exposure, termination and oversight. Waco ends in catastrophic material destruction with differentiated survival and memory.

Those differences must remain visible in the geometry: changes at different heights, turns between input/output and local/global, cells that appear or end for specified reasons, and residual structures that do not reset just because the headline event has passed. A full story is not necessarily a closed periodic orbit.
'''
p=ROOT/'STORIES.md';p.write_text(text)
print(json.dumps({'output':str(p),'moments':count,'cases':len(SEMANTICS),'bytes':p.stat().st_size}))
