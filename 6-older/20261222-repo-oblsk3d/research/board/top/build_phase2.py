#!/usr/bin/env python3
"""Build the top-down fictional storyboard and correspondence artifacts."""
import json, hashlib, pathlib, math, datetime
P=pathlib.Path(__file__).resolve().parent
working=P.parent/'pair-input'/'WORKING-STORY.json'
wbytes=working.read_bytes(); digest=hashlib.sha256(wbytes).hexdigest()
assert digest=='be5f0926ab05a027a81bf46993387489211b36a16006393ca7f01416ff98768a'
w=json.loads(wbytes); ids=[m['id'] for m in w['moments']]
assert ids==[f'M{i:02}' for i in range(12)]
# Each row: reconciled event; upper; middle; lower; sectors; drivers; rivals.
rows=[
('Teachers use the approved history curriculum, repair and reuse materials, and the board adopts the ordinary budget and hears routine concerns. Families have unequal tutoring and translation access; normal schooling continues. Teachers and administrators prioritize dependable instruction, while families want both usable schooling and meaningful access to district decisions.',
 'Accountable governance, access and curriculum authority are standing normative cells; do not infer high departure from their high position.',
 'Adoption rules and board procedures are stable working arrangements, not empty just because no controversy dominates.',
 'Actual instruction, materials and family access are present but uneven; material practice is lower, not less important.',
 'Local/output practices concern lessons and district allocations; global/input obligations and guidance enter from the broader standards environment.',
 'Baseline only: no prior moment is supplied. A spread across bands and sectors is expected, but no volume or gap direction can be established.',
 'Different assignments of d can make the same description narrow or broad; absence of a hearing crowd does not imply absence of activation.'),
('Teachers and parents document obsolete materials and gaps in translation and family access. Some families also worry that difficult history is avoided; others fear stigmatizing or age-inappropriate instruction. Staff want workable lessons, and the finance officer warns that preparation time and materials are constrained.',
 'Access, student protection and instructional responsibility are interpreted more explicitly; a higher h for a particular articulated claim is a mapping hypothesis, not a count of its advocates.',
 'The existing consultation and procurement arrangements become visible as possible bottlenecks; their identities persist.',
 'Translation access and material availability are uneven and may move further from the candidate A even while schooling continues.',
 'More specific local needs and incoming family concerns engage the local/input quadrant; classroom output need not move with them.',
 'If lower access cells increase d while other drawn regions do not retract, a local gap increase is plausible; total change is not determined.',
 'A new disclosure of an old shortage may change knowledge rather than the underlying state; additional resources could offset the access departure.'),
('A staff committee proposes a revised history/civics unit using primary documents, structured discussion and safeguards. Inquiry advocates see a route to honest history and civic understanding; other families ask for age-appropriate presentation and an advance review or alternative. The draft is a proposal, not yet classroom instruction, and training costs remain to be decided.',
 'Source inquiry, family review and student protection become competing interpretations of educational duty, each potentially high without automatically conflicting with A.',
 'Curriculum adoption authority and the committee procedure connect those claims to a decision that can authorize or block a unit.',
 'Existing lessons and materials continue; an unapproved draft is not counted as a completed classroom output.',
 'General curricular guidance can mix global and input; the proposed district-specific unit points toward local/output, without equating political stance with angle.',
 'Upper-sector differentiation and a mid-band change are expected if the new claims and proposal are represented as cells; a bulge requires d and a drawing.',
 'Claims may be compatible and close to the cone even while their policy proposals differ; no total-gap sign follows.'),
('The board publishes the draft and opens consultation. Two overlapping parent-and-educator coalitions organize: one presses for broad inquiry and the other for advance review and an alternative assignment. Both include educators and reject harassment. Some members participate in both conversations, and a watchdog practice starts as they monitor the district process.',
 'Rival interpreters of duty seek to make their reading authoritative; their claim-cells, not the social rank of speakers, occupy upper bands.',
 'Comment and appointment rules control who can turn a claim into an agenda item or committee recommendation; the monitoring practice appears.',
 'Families spend time responding while teachers continue existing classes; participation capacity differs across households.',
 'Local/input family participation and output-facing board communication need not have the same direction; broader standards may inform either group.',
 'A sectoral fan of different directions is plausible, not automatically a split or increase in gap. Births add possible drawn contributions under a specified rule.',
 'The newly represented watchdog can fall under existing tent shadow, yielding no increase; two coalitions do not establish two geometric clusters.'),
('At the summer hearing more people seek to speak than the procedure permits. Interpretation and staff capacity are stretched and some families feel excluded. Administrators must choose how to allocate limited preparation and committee slots; board members disagree whether a faster decision or additional consultation better protects instruction.',
 'Competing constitutive claims concern who has authority to speak for students and how accountability should operate; none is high solely because its bearer holds office.',
 'The hearing and committee become an institutional choke point, with scarce slots linking authority claims to recruitment and recognition.',
 'Interpretation services and staff hours are strained; access for particular families is the concrete low-band consequence.',
 'Local/input access can worsen while global duty language and local/output agenda control remain active; these are distinct semantic sectors.',
 'A local middle or lower neck is a conditional shape metaphor if the chosen drawing and placements support it; it does not follow merely from constrained speaking slots.',
 'The same staffing bottleneck can coexist with upper widening, lower widening, or no detectable geometric neck; whole-gap sign remains unknown.'),
('A state advocacy organization circulates excerpts, some stripped of context, and an outside legal group offers review. The district obtains independent legal advice instead of treating either organization as a proxy for its families. Supporters and opponents each assess the intervention differently; classroom teaching still uses the old unit.',
 'Competing interpretations of general educational obligations and family rights may become more explicit, not automatically less compatible.',
 'Received advocacy and legal advice become a boundary-facing practice; district procedure decides whether and how to use them.',
 'Existing classroom output continues and staff divert time to reviewing the incoming materials.',
 'The content is input because it is received; it is global only insofar as its claim concerns general obligations, not merely because its sender lives elsewhere.',
 'An input-sector projection or rotation is plausible if the represented received messages change direction or d; a unilateral volume increase is not established.',
 'A received message might duplicate an existing drawn region or never become a represented cell; publicity is neither L2 nor a geometric measure.'),
('In October a cost estimate omitted from the board packet before the hearing comes to light. Available documents support that the administrator withheld it; at this stage the reason and motive remain unestablished. Both some unit supporters and some critics demand an inquiry; others ask for due process. No finding about the truth of curriculum materials follows from the omission.',
 'Accountability and due-process duties become focal and may pull in different directions, but the disclosure norm itself is not assumed to have moved outward merely because it was breached.',
 'The administrative omission is represented as a bounded action observed at this moment; committee oversight and disclosure practices are separate cells.',
 'The delayed cost estimate changes what the district knows about resources, not necessarily the amount already spent; teaching continues.',
 'A local/output disclosure failure concerns the district decision packet; general accountability principles may simultaneously occupy global-oriented positions.',
 'A transient action may add an outward feature only if judged placeable and assigned d; no breach produces a numerical departure by identity.',
 'The action may be judged incompatible and excluded from this A-space rather than given any d; it may also be represented as a historical event rather than an ongoing cell.'),
('The board pauses the proposed new unit, retains the existing curriculum, releases the estimate, commissions an independent audit and funds interim materials. Teachers continue lessons. Some families call the pause prudent, while others see capitulation; staff must do reporting alongside ordinary teaching.',
 'Disclosure and due process remain distinct upper duties; a procedural response need not settle substantive curriculum disagreements.',
 'Independent audit begins as a new oversight practice, and adoption is paused rather than abolished.',
 'Old instruction and interim materials continue while planned new-unit purchases are delayed; reporting consumes staff time.',
 'Audit receives evidence as input and produces findings later; continuing local/output instruction is not the same trajectory as the suspended proposal.',
 'A possible input/mid-band expansion and lower output-sector contraction can coexist; a local contraction does not imply whole-gap decrease.',
 'Whether the audit shadow adds volume or overlaps another depends on coordinates and drawing. Pause does not establish L1=0.'),
('At the scheduled January election two board seats change hands; an incumbent who retains a seat and one incoming member favor revised consultation, while another incoming member favors a narrower unit. The superintendent puts the administrator on leave pending process. Some former allies demand process reform without abandoning inquiry; some opponents accept parts of the unit but still want stronger review.',
 'Incumbent and counter-elite interpreters compete to define binding curricular and disclosure duties; replacement is a change in authorization, not elevation of a person to A.',
 'Control of two board seats, agenda-setting and committee appointments is redistributed; the leave changes an administrative role pending inquiry.',
 'Lessons and material provision continue under the existing unit, and access problems are not resolved by the election itself.',
 'Local decision-authority arrangements and output practices can move independently of global principles; electoral labels are not angular coordinates.',
 'A mid/upper shear is plausible when claims and institutional procedures change in different angular directions; a rigid-spin model would erase continued lower practices.',
 'The contested election does not itself establish elite overproduction, a split envelope, or departure changes; staffing and rule bottlenecks are the supported mechanisms.'),
('In March the audit confirms the estimate was withheld but cannot establish intent; the administrator resigns without a motive finding. The board adopts public cost disclosure, translated notice, a source-review period and an alternative assignment. It also revises procurement oversight and appoints a mixed committee. Some advocates object to the compromise; others remain involved to monitor it, and a separate group leaves the committee.',
 'The duty of public accountability is retained while parental review, inquiry and student protection remain disputable interpretations of the same candidate A.',
 'Audit findings and new committee, notice and disclosure rules redirect who can make and check decisions; dissenters retain oversight access unless they choose to exit.',
 'Translation, preparation and the alternative require budgeted staff time; the reform is not only an abstract norm.',
 'Input-facing translated notice and local/output disclosure rules can strengthen together while continuing controversies face different sectors.',
 'Conditional local narrowing is plausible where disclosure or access practices move inward with no replacement outward movement; the total remains underdetermined.',
 'Costs or limits on inquiry could widen another sector or band; revised rules do not entail universal agreement or a smaller measured gap.'),
('In autumn teachers teach the revised unit with existing staffing and a modest materials allocation. They publish learning objectives and use the alternative assignment policy. Some inquiry advocates object to the alternative and some review advocates remain dissatisfied with the content; teachers manage both in actual classroom time.',
 'Inquiry, access and family review remain active higher-order claims even after the board has made a policy decision.',
 'Adoption and oversight rules operate as arrangements connecting the settlement to teachers rather than vanishing after the vote.',
 'The new unit, materials and alternative assignment are implemented in the classroom; reduced resources make preparation a real constraint.',
 'District output changes in lessons and objectives, while ongoing family feedback remains input; neither pole means pro- or anti-curriculum.',
 'A lower/output redistribution or sector-specific narrowing is plausible if implemented practices receive lower d; continuing preparation strain can widen another region.',
 'Delivery is not proof of improved A-compatibility. Without placements and a drawing even its lower-band sign remains conditional.'),
('By the following spring the first annual review confirms that the procedures are in use. One parent coalition persists as a watchdog while another splinters; some families exit the district and trust remains uneven. The next budget still has to provide preparation and translation. The episode has a procedural endpoint, not a promise of permanent consensus or a return to its starting condition.',
 'Oversight, educational access and competing curricular duties continue; neither residual dissent nor departure of families proves the axiom has changed.',
 'Annual review becomes a continuing practice; watchdog monitoring persists and committee participation is reorganized.',
 'Family exit and the next staffing decision have material effects; exit from a district is not synonymous with opposition or measured apathy.',
 'Persistent input monitoring and district output provision may occupy different sectors; the resulting orientation can differ from baseline even at equal volume.',
 'A partial rebound in one sector is plausible if sustained procedures pull its cells inward, while the exit or resource burden widens another; no total sign follows.',
 'Institutional memory and damaged trust are trace affecting potential transitions, not extra directly added gap at fixed endpoints; future continuation is open.')]
assert len(rows)==12
corrections=[
 'Use the working-story/bottom candidate A and Year 1–Year 4 chronology, rather than the top seed’s narrower civic-life axiom and two-year timeline; civic inquiry is an application, not the apex.',
 'No pilot is authorized or running before the scandal: the proposed unit is paused and the prior curriculum continues at M07. The top seed’s approved pilot and pilot completion are withdrawn.',
 'At M06 the missing estimate is discovered; the independent audit reports in M09 and cannot establish intent. Withdraw the top seed’s intentional-chair finding and premature definitive motive.',
 'At M08 specify two incoming members, one favoring revised consultation and one favoring a narrower unit; a separate incumbent retains a seat and favors revised consultation. This clarifies the provisional election wording.',
 'At M09 add the top seed’s procurement oversight and mixed committee only as proposed compatible detail; keep translated notice, source review, alternative assignment, and resignation without motive finding from the working story.',
 'Use the bottom/working-story C00–C17 vocabulary, not the top seed’s conflicting C IDs; the withholding action is bounded at M06 as an observed past action, not assumed ongoing misconduct. Trace is separate.'
]
unresolved=[
 'This is the top worker’s assessment of the provisional spine; the partner has not necessarily read or accepted these corrections. Election clarification, M09 additions and the M06 action encoding require pair reconciliation.',
 'Whether the withholding action is placeable under the candidate A and, if so, its departure is unresolved; do not force incompatible material into A-space.',
 'The illustrative tent drawing and numerical placements are only the top worker’s scenario, not an empirically calibrated or pair-reconciled map; other rules and placements may produce different sector or whole-gap directions. The partner’s independently executed coordinates and checks have not been inspected.',
 'The exact activation evidence and aggregation are not supplied. A stipulated fictional L2 is illustrative only; no actual reading follows without readable endpoint L3 and all State Law conditions.'
]
moments=[]
for i,(m,row) in enumerate(zip(w['moments'],rows)):
 story,upper,middle,lower,sectors,drivers,rivals=row
 moments.append({'id':m['id'],'title':m['title'],'date_or_stage':m['date_or_stage'],'story':story,'prior_moment':None if i==0 else ids[i-1],
 'evidential_status':'synthetic stipulation; qualitative geometry is a conditional proposal',
 'expected_population_or_placement_changes':{'upper':upper,'middle':middle,'lower':lower},'angular_redistribution':sectors,
 'upper_gap_tendency':'underdetermined; see upper-band premise and conditional scenario',
 'middle_gap_tendency':'underdetermined; see middle-band premise and conditional scenario',
 'lower_gap_tendency':'underdetermined; see lower-band premise and conditional scenario',
 'whole_gap_direction':'underdetermined' if i else 'baseline_only',
 'whole_gap_conditions':drivers,'rival_possibilities':rivals})
agreement={'working_story_sha256':digest,'status':'agree_with_corrections','moments':[{'id':m['id'],'title':m['title'],'story':m['story']} for m in moments], 'corrections':corrections,'unresolved':unresolved}
(P/'STORY-AGREEMENT.json').write_text(json.dumps(agreement,indent=2,ensure_ascii=False)+'\n')
intro='''# Top-down report — Cedar Vale school district

## Status and reconciled story

**Synthetic/composite; proposed application, not history, empirical validation or pair ratification.** The frozen working spine is bottom-derived. I accept its broad candidate A, four-year chronology and M00–M11 order with the concrete corrections in STORY-AGREEMENT.md. The other worker has not signed this report. Candidate A is **accessible public education through accountable collective governance**. The earlier top-seed civic-life language is a classroom aim, not a restriction silently added to A. A is fixed for this invocation; continuing operation (L1=1) is stipulated for the story, not detected. A change of officeholder or a dispute about curriculum does not imply a new A. A genuinely different operative purpose would require another invocation.

The district comprises school provision and collective governance, including district-mediated family, educator and board practices. External organizations are outside it; only received standards, advocacy and advice enter the mapping. System-wide general principles are global, district-specific or particular practices local; principles may also extend beyond the district. What the district receives is input, what it produces output. Axes are not geography alone, nor agreement, factions or time. The story unfolds as follows.

'''
for m in moments:
 intro+=f"### {m['id']} — {m['title']} ({m['date_or_stage']})\n\n{m['story']}\n\n"
intro+='''## Representation and upper-layer mechanisms

The coordinate semantics are h from material/practical 0 toward constitutive 1 (occupants strictly below 1), θ with global 0°, output 90°, local 180°, input 270°, and departure d≥0 beyond r=1−h. In plotting coordinates x=r cosθ, z=r sinθ. Each represented cell has one position per moment; labels identify cells, not agents or social groups. A is the apex and is not a leader. Height concerns what a particular represented claim or practice does in defining order: it is not wealth, office, moral worth, abstraction, popularity or noise. Norms and their implementation must not be collapsed; broad compatibility/placeability is distinct from the degree of departure. A scandal or an unpopular opinion is not a d value.

The contested upper layer is concrete here. Incumbent board members, administrators, educators and rival parent/educator interpreters try to authorize what counts as accessible, accountable education; challengers seek seats and agenda access. Hearing slots, committee membership, translation, trainer time and budget connect these constitutive claims to material access. The election and administrator's leave redistribute roles and authority. These are proposed social mechanisms of the fictional story, not an inference that all officeholders are high, that all parents share a position, or that an excess supply of elites caused the episode. Agents, in the theory, move cells toward target patterns and are not the cells or the coalitions themselves. Board procedural enforcement, families' monitoring and teachers' instructional choices are candidate agency descriptions, not measured agent decomposition or a target-change law.

**Working drawing:** tent/shadow is an unselected default; sector, Minkowski and fin remain candidates. No convex-hull bridge is authorized. The table-like moment entries below distinguish semantic hypotheses from computed shape. Upper/middle/lower are qualitative bands, not numeric thresholds. For each moment, all gap tendencies are *underdetermined* unless the conditional premise is explicitly imposed; births and stronger claims do not themselves produce larger volume. No coordinates, gap integration, L3 or V are computed in this top-down report.

## Moment-by-moment conditional morphology

'''
for m in moments:
 a=m['expected_population_or_placement_changes']
 intro+=f"### {m['id']} — {m['title']} (prior: {m['prior_moment'] or 'none'})\n\n"
 for label,key in [('Upper','upper'),('Middle','middle'),('Lower','lower')]: intro+=f"- **{label}:** {a[key]}\n"
 intro+=f"- **Angular sectors:** {m['angular_redistribution']}\n- **Shape and whole-gap hypothesis:** {m['whole_gap_conditions']}\n- **Rival / limit:** {m['rival_possibilities']}\n- **Whole-gap direction:** {m['whole_gap_direction'].replace('_',' ')}.\n\n"
intro+='''## Counterexamples and checks a simulator must meet

1. **Equal volume, different meaning:** suppose every cell is rotated by 90° at fixed h and d and the selected drawing is rotationally equivariant around the reference cone. Its volume and gap are unchanged, but a cell formerly directed toward general obligations (global) is now directed toward district output. The geometry represents different meaning despite equal gap. This is a conditional symmetry example, not a prediction that this district rotates rigidly.
2. **Local is not whole:** a reduction in the shadow around lower local/input translation practice can coexist with a larger added upper or output region from another cell. If the added region exceeds the removed region, whole gap grows despite the local narrowing; if it is smaller, whole gap falls. Overlap and drawing matter, so there is no assigned net sign without actual region measurements.
3. **Rotation and opposition:** a 180° azimuth difference alone is insufficient. Compare A-centered vectors (x,h−1,z) by their dot product; only a negative result is formal opposition. No pair here is claimed to satisfy it.
4. **Specific falsifiers for this storyboard:** output that terminates old instruction at M07, shows the revised unit before M10, reports intentional misconduct as established at M06/M09, turns the election into replacement of A, or drops the continuing watchdog at M11 conflicts with the stipulated story. A plotted lower/output contraction claimed from the text alone fails unless that drawing and the actual coordinates yield it. A uniform rigid rotation of every cell fails the differentiated-trajectory hypothesis when it also erases the stipulated persistence of old instruction, ongoing oversight, and sector-specific change; the exact trajectory must still be checked against the eventual numeric map.
5. **Do not depict:** A as the superintendent or winning coalition; actors as fixed cell clusters; a 180° turn as automatic opposition; outside geographic origin as global; the scandal as an automatic d or L1 reset; any gap as moral achievement; an automatic closed cycle; hull bridges or a visually attractive neck with no drawing-based support.

## Activation, reading and trace

For one illustrative fictional window M03→M04, stipulate a fully observed case in which **L2=0.70** and L1=1 throughout: actors across the district recognize A as a consequential guiding reference even though they contest its meaning. The value is directly given as part of the fiction, not estimated from the described events. The number is a scenario input, not an estimator, empirical measurement, or derived from turnout, publicity or agreement. An opponent can be highly activated; the opposite is apathy, not opposition. Other windows' L2 is unspecified. L3 is normalized signed *decrease* in gap between endpoints, not the gap; no normalization or measured endpoint volume has been selected. Thus no L3 or V is supplied. V=L2×L3 requires fixed A, operativity throughout the window, known positive L2 and readable L3. Trace can affect transitions and later endpoints, not a reading directly at fixed endpoints and fixed measurement choices.

## Source and evidence boundaries

Read in full: `../../COMMON.md`, `../CASE.md`, `../../inputs/theory/CURRENT-POSITION.md`, `../../inputs/records/runs/20261030-head-handover/HANDOVER.md`; also read both phase-one seeds (Markdown and JSON) and the exact `../pair-input/WORKING-STORY.json` bound by SHA-256 in the agreement. Those frozen files establish the requested semantic contract and provenance, not historical evidence for this invented story. No external sources, volume computations, empirical instruments or partner agreement are asserted.
'''
(P/'REPORT.md').write_text(intro)
ag='# Story agreement — top worker\n\n**Status: agree with corrections**, not a claim of joint agreement. Working-story SHA-256: `'+digest+'`. The following is the connected reconciled sequence I propose for the pair.\n\n'
for m in moments: ag+=f"### {m['id']} — {m['title']} ({m['date_or_stage']})\n\n{m['story']}\n\n"
ag+='## Corrections to the provisional spine / prior top seed\n\n'+''.join(f'{i}. {x}\n' for i,x in enumerate(corrections,1))+'\n## Unresolved\n\n'+''.join(f'- {x}\n' for x in unresolved)
(P/'STORY-AGREEMENT.md').write_text(ag)
mapdata={'system':w['system'],'boundary':w['boundary'],'candidate_A':w['candidate_A'],'working_story_sha256':digest,'status':'top_worker_proposal_not_pair_ratification',
 'coordinate_convention':{'coordinates':'(x,h,z)','formula':'r=1-h+d; x=r*cos(theta); z=r*sin(theta)','domain':'0<=h<1; d>=0','azimuth_degrees':{'global':0,'output':90,'local':180,'input':270}},
 'drawing':'tent/shadow working default, not adopted; fin, sector, Minkowski are alternatives; no hull bridge',
 'cell_identity_source':'WORKING-STORY.json C00–C17; C13 observed historical action represented only at M06, not continuing misconduct',
 'cells':w['cells'],'moments':moments,
 'L2':{'window':'M03 to M04','value':0.70,'status':'explicit fictional stipulation, not an empirical estimate','other_windows':'unspecified'},
 'L3':'not computed: drawing, endpoint regions and normalization not selected','V':'not computed; State Law conditions include readable L3','unresolved':unresolved}
(P/'MAP.json').write_text(json.dumps(mapdata,indent=2,ensure_ascii=False)+'\n')
# Test the written artifacts and bindings before producing COMPLETE.
a=json.loads((P/'STORY-AGREEMENT.json').read_text()); mp=json.loads((P/'MAP.json').read_text())
assert a['working_story_sha256']==mp['working_story_sha256']==digest
assert [x['id'] for x in a['moments']]==[x['id'] for x in mp['moments']]==ids
assert len({c['id'] for c in mp['cells']})==len(mp['cells'])==18
assert all(all(k in m for k in ('upper_gap_tendency','middle_gap_tendency','lower_gap_tendency','angular_redistribution','whole_gap_direction','whole_gap_conditions','rival_possibilities','prior_moment','evidential_status')) for m in mp['moments'])
assert all((P/n).is_file() for n in ('STORY-SEED.md','STORY-SEED.json','PHASE1.json','REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json'))
complete={'status':'phase2_top_complete_pending_pair_reconciliation','role':'top','working_story_sha256':digest,'files':['STORY-SEED.md','STORY-SEED.json','PHASE1.json','REPORT.md','MAP.json','STORY-AGREEMENT.md','STORY-AGREEMENT.json','build_phase2.py','COMPLETE.json'], 'checks_actually_run':['SHA-256 frozen working story equals requested digest','read both seed markdown and JSON plus frozen working spine','JSON parsed; 12 ordered moment IDs match working story in both phase2 JSON files','18 unique working-story cell IDs','all moment morphology and direction fields present','named files exist before COMPLETE.json was written'], 'not_run':['numeric volume integration','bottom worker coordinate/domain checks','peer acceptance or joint reconciliation','empirical validation'], 'unresolved':unresolved,'completed_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat()}
(P/'COMPLETE.json').write_text(json.dumps(complete,indent=2,ensure_ascii=False)+'\n')
print(json.dumps({'status':complete['status'],'working_story_sha256':digest,'moments':len(moments),'cells':len(mp['cells']),'files':complete['files']},indent=2))
