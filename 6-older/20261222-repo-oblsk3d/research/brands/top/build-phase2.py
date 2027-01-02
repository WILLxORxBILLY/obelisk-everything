#!/usr/bin/env python3
"""Build a provisional top-down scenario; this is not an empirical measurement."""
import json, math, hashlib, datetime
from pathlib import Path
import numpy as np
P=Path(__file__).resolve().parent
W=P.parent/'pair-input'/'WORKING-STORY.json'
b=W.read_bytes(); digest=hashlib.sha256(b).hexdigest()
assert digest=='c52a27cbb5d527ec36cdf23c7844fd5256dd926855aca95f06064e27c9769044'
w=json.loads(b)
# (h, azimuth in degrees, departure) are transparent hypothetical placements,
# not values extracted from the historical sources.
C={'CB01':(.83,0,.12),'CB03':(.68,320,.11),'CB04':(.45,55,.14),'CB06':(.16,145,.16),'CB07':(.23,175,.18),'CB08':(.69,195,.18),'CB09':(.43,245,.12),'CB10':(.22,285,.16)}
J={'JG01':(.83,0,.14),'JG03':(.69,25,.15),'JG04':(.18,180,.17),'JG05':(.72,195,.19),'JG10':(.22,285,.17)}
# Changes are absolute keyframes. Missing cells carry forward, null removes.
cu=[{},
 {'CB02':(.78,330,.18),'CB09':(.48,265,.17),'CB10':(.25,300,.21)},
 {'CB06':(.18,125,.18),'CB07':(.26,150,.25),'CB10':(.26,300,.24)},
 {'CB05':(.48,65,.30),'CB03':(.72,15,.18)},
 {'CB08':(.80,150,.34),'CB09':(.53,240,.26)},
 {'CB03':(.73,340,.15),'CB09':(.53,260,.18),'CB08':(.78,160,.29)},
 {'CB05':None,'CB04':(.48,60,.10),'CB03':(.71,350,.12),'CB08':(.77,170,.24)},
 {'CB07':(.25,160,.27),'CB06':(.18,130,.16),'CB09':(.48,255,.15)},
 {'CB07':(.24,170,.16),'CB10':(.24,285,.20),'CB02':(.75,350,.15)},
 {'CB03':(.68,330,.14),'CB10':(.23,290,.22),'CB08':(.72,180,.20)}]
ju=[{},
 {'JG02':(.80,330,.21),'JG08':(.28,300,.21),'JG09':(.50,60,.16),'JG10':(.25,300,.22)},
 {'JG08':(.31,315,.27),'JG04':(.19,190,.20),'JG09':(.52,45,.22)},
 {'JG06':(.49,70,.31),'JG03':(.77,35,.21)},
 {'JG12':(.78,150,.32),'JG05':(.77,165,.28)},
 {'JG07':(.31,95,.23),'JG06':(.48,75,.26),'JG03':(.74,30,.18)},
 {'JG08':(.28,310,.24),'JG10':(.24,290,.26),'JG04':(.19,185,.19)},
 {'JG11':(.30,85,.18),'JG07':(.31,95,.18),'JG08':(.26,300,.20),'JG06':(.48,70,.20)},
 {'JG09':(.49,70,.26),'JG10':(.23,280,.23),'JG05':(.75,175,.25)},
 {}]
assert len(cu)==len(ju)==10
cells={x['id']:x['meaning'] for x in w['cells']}
cells.update({'JG11':'Type 01 revealed production-intent vehicle artifact; born M17; not a customer delivery','JG12':'Public critic heritage interpretation as a constitutive claim, not all critics; born M14 in this selected representation'})
notes=[
'Routine is represented by separate high chain promise, mid logo and lower food and rooms. The baseline has no prior comparison.',
'Management turns feedback and viability into a chain-wide renewal rule and provision allocation. Staff and guests are not themselves moving upward as individuals.',
'Renewal instructions alter local rooms and food: the stipulated local/output mixture shifts toward output, increasing that sector while the local sector narrows. Guest experience may feed back into future decisions.',
'The simplified output mark is introduced while the older figure remains represented in other uses; this creates a new output lobe rather than a new A.',
'Guest and public heritage claims become competing constitutive interpretations, and feedback rises toward global rule-making. Loudness does not cause the stipulated d.',
'Management tries to make material continuity legible while still retaining the proposed mark; feedback and guest-claim placements shift rather than all cells spinning.',
'The company withdraws the simplified-mark practice and retains the old figure; the selected output lobe contracts while the interiors and food continue separately.',
'Restored familiar symbolism coexists with still-contested material premises; a local-band widening can offset an output-sector narrowing.',
'The 10-K records discontinuation of modern test-store remodels in fiscal Q1 2026; the selected local-premises protrusion contracts, not every store or modernization cell.',
'Continued service and later managerial transition preserve material and institutional residue; staffing, performance and resources can differ from baseline.',
'Established cars, service and heritage claims form a baseline with differentiated owner-local and chain-wide sectors; no prior gap is asserted.',
'Electric luxury becomes a new upper strategic claim; input capital, engineering and possible client recruitment move in distinct directions.',
'The 2024 firebreak narrows availability in the story while engineering provision and existing-owner service occupy separate cells; no mass exit is assumed.',
'The design elite articulates originality publicly and a campaign output appears before customer delivery; this creates an upper-to-middle shear.',
'An explicit rival heritage claim is born in the illustrative vocabulary, while continuing-owner expectations remain separate. Both can refer to A without an activation reading.',
'Type 00 concept birth puts an embodied design into the output sector; the symbolic campaign adjusts while this is still not a production vehicle.',
'Engineering and investment proceed while legacy service persists; input-sector expansion coexists with narrower global and local sectors.',
'Type 01 reveal creates a distinct production-intent vehicle cell and brings design and engineering placements closer under the illustrative A; no delivery is assumed.',
'Potential-client recruitment and UK resource translation continue; price and skill requirements shape access without identifying d with wealth.',
'Open commercial endpoint: carry the M18 illustrative configuration forward without inventing a new event; same gap is a scenario assumption, not a prediction of historical stasis.'
]
rivals=[
'Different unobserved baseline positions or cell populations change the entire starting profile.',
'If the viability claim were already represented or resources stayed nearer the cone, the rise could disappear.',
'If retained fixtures compensate for remodeling, local expansion could be smaller or reverse.',
'If the mark is close to the declared A or overlaps existing output support, whole-gap rise can vanish.',
'If critics are already represented by CB08 or place closer to A, upper expansion can be smaller.',
'If assurance fails to align with practice, feedback or heritage cells could expand instead.',
'If a fresh local or upper protrusion outweighs the removed logo, the whole gap could rise despite local output narrowing.',
'If premises align rather than diverge, the local band need not widen.',
'If discontinued tests left unresolved guest or capital departures elsewhere, total gap could rise despite local contraction.',
'A different CEO, continued stress or an unmodeled consumer split could yield a different endpoint.',
'Different legacy-service and heritage placements change the starting geometry.',
'If electric luxury is judged as fully compatible and absorbed by existing upper support, no large expansion follows.',
'If owner service grows or supply costs dominate, lower/input expansion may dominate; no inferred departure count.',
'If visual output is near A or overlaps existing supports, the campaign may not widen whole gap.',
'If the critic claim is already represented or non-placeable under a narrower A, the lobe or entire invocation changes.',
'If the concept increases incompatibility or causes a rival lobe, whole gap can rise rather than fall.',
'If provision improves and input placements approach the cone, input bulging can instead contract.',
'If revealed product conflicts with older expectations, or resource strains grow, the whole gap could expand.',
'If client recruitment succeeds without a new rift, the modeled output bump can contract.',
'If later orders, service, finance or delivery diverge from assumptions, either sign is possible.'
]
# Coherent story corrections are explicitly scoped to each preserved ID.
revised={
'M03':('18–19 August 2025','The fall campaign introduced a simplified logo and refreshed menu/brand identity. The company dates its release 19 August; AP describes it as released 18 August; the discrepancy is unresolved.'),
'M08':('Fiscal 2026 first quarter','The company later reported returning to its former logo and discontinuing modern test-store remodels in the first quarter of fiscal 2026. This does not imply all broader modernization ended.'),
'M09':('August–September 2026; business consequences remain open','The decision episode closed but operations, food/experience priorities and viability continued. David Deno became CEO effective 10 August 2026; the cause of this transition is not inferred. The company reported 655 stores operating on 11 September 2026.'),
'M12':('2024, before campaign','Management pursued a higher-end electric future and described an intentional firebreak in new-car sales; do not extend the timing to every market or infer owner exits.'),
'M17':('6 October 2026 New York / 7 October UK release','Jaguar unveiled the Type 01 electric four-door GT on 6 October in New York; JLR dated its announcement 7 October. Production, orders and first deliveries were planned for 2027, not yet completed.'),
'M18':('October 2026','JLR reported retraining, an intended UK production footprint, a £130,000 starting price and new-client aspirations; future production and client acceptance remain unproved.'),
'M19':('As of 31 October 2026','The strategy persisted through reveal, not a Cracker Barrel-style reversal. Production, orders, deliveries and audience acceptance remained unresolved; BBC reports that Jaguar and the campaign agency parted ways, without establishing their motive.')}
# Eight other narratives retain the partner's historical points, expanded to connect them.
expansions={
'M00':' Staff provision, familiar rooms, the retail offering and recurring customers materially maintain the country-hospitality claim without requiring every participant to agree on its meaning.',
'M01':' Management interprets weaker traffic and perceived deficits in food, value and convenience as a reason to reinvest in relevance; this diagnosis is not a customer census.',
'M02':' Menu and remodel interventions translate a chain-wide renewal program into local meals, labor and space, while guest experiences feed back into the next decision.',
'M04':' Some critics defend heritage, others object to appearance; public and political amplification must not be mistaken for a representative guest sample.',
'M05':' The old figure was said to remain on menus, signs and store uses, while management initially attempted reassurance without withdrawing the new logo.',
'M06':' Management announced that the new mark would go and the Old Timer remain; a specific output decision changed, not necessarily the entire plan or operative A.',
'M07':' The restored mark is distinguishable from menu, interior and capital trajectories; do not infer that every aspect of modernization ceased at the reversal.',
'M10':' Existing owners and service practices continue to matter independently of later aspirational clients and brand-level claims.',
'M11':' Management presents the all-electric pivot as a future for the marque; this strategy is a cell rather than the apex itself.',
'M13':' The new identity makes a design philosophy visible ahead of customer delivery and invokes originality as continuity with heritage.',
'M14':' Critics and defenders contest what the marque ought to mean; neither their audience share nor system-level activation is established.',
'M15':' The company presented Type 00 as a design concept and explicitly not a sale offer or final production specification.',
'M16':' Engineering, supply and legacy service have different timescales; a previously projected late-2025 reveal was a plan, not an achieved event.'}
stories=[]
for m in w['moments']:
    m=dict(m)
    if m['id'] in revised: m['date_or_stage'],m['story']=revised[m['id']]
    elif m['id'] in expansions: m['story']+=expansions[m['id']]
    stories.append(m)
corrections=[
{'id':'M03','change':'Date disputed: Cracker Barrel release is dated 19 August; AP reports 18 August. Keep 18–19 August rather than accepting either without qualification.','sources':['5','14']},
{'id':'M08','change':'The FY2026 10-K reports former logo restoration and discontinuation of modern test-store remodels in fiscal Q1. This is more than unknown aftermath, but not all remodeling.','sources':['10']},
{'id':'M09','change':'September results report CEO David Deno effective 10 August 2026; the 10-K reports 655 stores operating on 11 September 2026. These later observations belong after fiscal Q1. Causation and L1/A replacement remain unestablished.','sources':['10','11']},
{'id':'M12','change':'Include the company-described 2024 new-car-sales firebreak while preserving uncertainty over scope and exit.','sources':['3']},
{'id':'M17','change':'Retain both local dates: 6 October New York launch and 7 October JLR UK announcement; 2027 production, orders and deliveries remain plans.','sources':['4','8']},
{'id':'M18','change':'Distinguish JLR-reported retraining and price from planned production or demonstrated market uptake.','sources':['8']},
{'id':'M19','change':'BBC reports the campaign agency and JLR parted ways; no unverified causal inference or manufactured reversal.','sources':['12']},
{'id':'crosswalk','change':'Adopt partner M00–M19 and C00–C09/J00–J09 instead of top seed M00–M17. Top seed C00–C08 map to M00–M06, M07, M09; top seed J00–J08 map to M10–M17, M19. Added M08 and M18 add later operation and industrial translation; aliases are lane moment IDs, not cell IDs.','sources':[]},
{'id':'cells','change':'Use partner CB01–CB10 and JG01–JG10; add JG11 Type 01 revealed artifact and JG12 selected critical interpretation. This makes the top seed’s separate product and critic identities explicit; subject to peer review.','sources':[]}]
unresolved=['Other worker has not accepted these proposed corrections; this is this role’s reconciliation, not bilateral agreement.', 'M03 18 versus 19 August press-release dating remains a source discrepancy.', 'M07 late August overlaps the M08 fiscal-Q1 period; the exact timing of remodel discontinuation within that window is not established.', 'Historical A operativity, actual placements, activation, gap and L3 are not measured.', 'Individual customer exits, product uptake, precise sales firebreak geography and completion of all 2027 plans remain unknown.', 'The polar tent diagnostic is a chosen illustrative drawing, not proven equivalent to the current viewer shadow or a selected theory rule.']
# Grid midpoint quadrature. Band and sector values sum to the sampled whole.
def integrate(state, nh, nt):
    h=(np.arange(nh)+.5)/nh; t=(np.arange(nt)+.5)*360/nt
    H=h[:,None]; T=t[None,:]; base=1-H
    peak=np.zeros((nh,nt))
    for h0,t0,d in state.values():
        delta=np.abs((T-t0+180)%360-180)
        v=d*np.maximum(0,1-np.abs(H-h0)/.24)*np.maximum(0,1-delta/55)
        np.maximum(peak,v,out=peak)
    contrib=.5*((base+peak)**2-base**2)*(1/nh)*(2*math.pi/nt)
    # polar sectors within +/-45 degrees of their named pole
    sector=np.floor(((t+45)%360)/90).astype(int)
    bnds=np.minimum((h*3).astype(int),2)
    bands=[float(contrib[bnds==i].sum()) for i in range(3)]
    sectors=[float(contrib[:,sector==i].sum()) for i in range(4)]
    joint=[[float(contrib[(bnds==b),:][:,sector==s].sum()) for s in range(4)] for b in range(3)]
    return {'whole':float(contrib.sum()), 'bands':bands, 'sectors':sectors,'band_sector':joint}
def snapshots(base, updates):
    state=dict(base); out=[]
    for update in updates:
        for k,v in update.items():
            if v is None: assert k in state; del state[k]
            else: state[k]=v
        out.append(dict(state))
    return out
states=snapshots(C,cu)+snapshots(J,ju)
assert len(states)==20
sec_names=['global','output','local','input']; band_names=['lower','middle','upper']
validation={'digest_matches':True,'moments':len(states),'coordinate_checks':0,'violations':[],'coarse_grid':[120,360],'fine_grid':[240,720],'maximum_absolute_grid_difference':0,'sign_disagreements':[]}
measure=[]
for st in states:
    for k,(h,t,d) in st.items():
        r=1-h+d; x=r*math.cos(math.radians(t)); z=r*math.sin(math.radians(t))
        validation['coordinate_checks']+=1
        if not(0<=h<1 and 0<=t<360 and d>=0 and abs(math.hypot(x,z)-r)<1e-10 and r>=1-h-1e-10): validation['violations'].append(k)
    a=integrate(st,120,360); q=integrate(st,240,720); measure.append((a,q))
    validation['maximum_absolute_grid_difference']=max(validation['maximum_absolute_grid_difference'],abs(a['whole']-q['whole']))
assert not validation['violations']
def direction(delta,tol=0.000003):
    return 'same' if abs(delta)<1e-15 else ('up' if delta>tol else 'down' if delta < -tol else 'underdetermined_numerically')
def turn(v,tol=.000003):
    return 'up' if v>tol else 'down' if v < -tol else 'approximately unchanged'
result=[]; table=[]
for i,(m,st,note,rival) in enumerate(zip(stories,states,notes,rivals)):
    base=i in (0,10); q=measure[i][1]; prev=None if base else i-1
    old=None if base else states[prev]
    changed=[] if base else [k for k in sorted(set(old)|set(st)) if old.get(k)!=st.get(k)]
    births=[] if base else sorted(set(st)-set(old)); exits=[] if base else sorted(set(old)-set(st))
    placements=[]
    for k,(h,t,d) in sorted(st.items()):
        r=1-h+d
        placements.append({'cell_id':k,'h':h,'theta_degrees':t,'d':d,'x':round(r*math.cos(math.radians(t)),8),'z':round(r*math.sin(math.radians(t)),8)})
    if base:
        whole='baseline'; delta=None; bd={k:'baseline' for k in band_names}; sd={k:'baseline' for k in sec_names}
        morphology='baseline bands L/M/U: '+ '/'.join(f'{v:.5f}' for v in q['bands'])+'; sectors G/O/L/I: '+ '/'.join(f'{v:.5f}' for v in q['sectors'])
        joint_tendency={b:{s:'baseline' for s in sec_names} for b in band_names}
        joint_display='baseline'
    else:
        previous=measure[prev][1]; delta=q['whole']-previous['whole']; whole=direction(delta)
        coarse_sign=direction(measure[i][0]['whole']-measure[prev][0]['whole'])
        if coarse_sign!=whole: validation['sign_disagreements'].append({'id':m['id'],'coarse':coarse_sign,'fine':whole})
        bd={k:turn(v-u) for k,u,v in zip(band_names,previous['bands'],q['bands'])}
        sd={k:turn(v-u) for k,u,v in zip(sec_names,previous['sectors'],q['sectors'])}
        morphology='bands L/M/U: '+ '/'.join(bd[k] for k in band_names)+'; sectors G/O/L/I: '+ '/'.join(sd[k] for k in sec_names)
        joint_tendency={}
        for bidx,bname in enumerate(band_names):
            joint_tendency[bname]={}
            for sidx,sname in enumerate(sec_names):
                fine=q['band_sector'][bidx][sidx]-previous['band_sector'][bidx][sidx]
                coarse=measure[i][0]['band_sector'][bidx][sidx]-measure[prev][0]['band_sector'][bidx][sidx]
                # Threshold small signals; where grids conflict call them unresolved.
                label=turn(fine,0.00001)
                if fine*coarse < 0 and abs(fine)>0.00001 and abs(coarse)>0.00001: label='underdetermined numerically'
                joint_tendency[bname][sname]=label
        sym={'up':'+','down':'−','approximately unchanged':'~','underdetermined numerically':'?'}
        joint_display=' / '.join(''.join(sym[joint_tendency[b][s]] for s in sec_names) for b in ['upper','middle','lower'])
    obj={'id':m['id'],'lane_id':m['lane_id'],'title':m['title'],'date_or_stage':m['date_or_stage'],'prior_moment':None if base else stories[prev]['id'],'story':m['story'],'population_placement_changes':{'births_in_representation':births,'exits_in_representation':exits,'changed_cells':changed,'present_cells':sorted(st)},'placements_h_theta_d_x_z':placements,'angular_redistribution':sd,'upper_gap_tendency':bd['upper'],'middle_gap_tendency':bd['middle'],'lower_gap_tendency':bd['lower'],'band_gap_volumes':dict(zip(band_names,q['bands'])),'sector_gap_volumes':dict(zip(sec_names,q['sectors'])),'illustrative_total_gap':q['whole'],'illustrative_gap_change':delta,'whole_gap_expectation':whole,'condition':'Stipulated placements and polar tent diagnostic with hard max, common quadrature grid and fixed A; not observed historical volume.','rival_possibility':rival,'shape_and_semantic_interpretation':note,'evidential_status':'Historical events sourced in REPORT; coordinate placements and resulting morphology are illustrative judgments, not measurements.','historical_whole_gap_expectation':'underdetermined: no historical coordinate measurement or selected drawing','historical_L2':None,'historical_L3':None}
    obj['band_sector_gap_volumes']={b:{s:q['band_sector'][bi][si] for si,s in enumerate(sec_names)} for bi,b in enumerate(band_names)}
    obj['band_sector_tendencies']=joint_tendency
    result.append(obj)
    sign='baseline' if base else f'{whole} ({delta:+.5f})'
    table.append(f"| {m['id']} / {m['lane_id']} | {sign} | {morphology}; U/M/L × G/O/L/I: {joint_display} | {note} |")
# Test invariance using continuous symmetry numerically with same heights/departures,
# and use a 90 degree whole-grid rotation to avoid interpolation artifacts.
test=states[4]; rotated={k:(h,(t+90)%360,d) for k,(h,t,d) in test.items()}
before=integrate(test,240,720)['whole']; after=integrate(rotated,240,720)['whole']
validation['rigid_rotation_90_degrees']={'before':before,'after':after,'difference':after-before,'passed':abs(after-before)<1e-12}
# Formal A-centered dot product example; same h, d, opposite horizontal angles.
h=.5; d=.1; r=1-h+d; dot=(1-h)**2-r*r
validation['opposition_example']={'h':h,'d':d,'theta_pair':[0,180],'A_centered_dot':dot,'formal_opposition':dot<0}
validation['passed']=not validation['violations'] and not validation['sign_disagreements'] and validation['rigid_rotation_90_degrees']['passed']
# Leave sign disagreements visible instead of silently claiming numerical proof.
mapobj={'system':w['system'],'candidate_A':w['candidate_A'],'boundary':w['boundary'],'invocations':[{'id':'C','moments':['M00','M09'],'A_fixed_assumption':True,'L1':'unknown historically'},{'id':'J','moments':['M10','M19'],'A_fixed_assumption':True,'L1':'unknown historically'}], 'working_story_sha256':digest,'drawing':{'name':'illustrative polar hard-max tent diagnostic','status':'application stipulation; not proven the viewer shadow or adopted drawing','formula':'R(h,theta)=1-h+max_i d_i max(0,1-|h-h_i|/.24) max(0,1-angular_distance(theta,theta_i)/55deg); integrate .5*(R^2-(1-h)^2) dh dtheta','quadrature':'midpoints; 120x360 compared to 240x720','vertical_bands':{'lower':'[0,1/3)','middle':'[1/3,2/3)','upper':'[2/3,1]'},'sectors':'within 45 degrees of global 0, output 90, local 180, input 270','no_hull_bridge':True},'cells':[{'id':k,'meaning':v} for k,v in cells.items()],'moments':result,'unresolved':unresolved}
(P/'MAP.json').write_text(json.dumps(mapobj,indent=2,ensure_ascii=False)+'\n')
agreement={'working_story_sha256':digest,'status':'agree_with_corrections','moments':[{'id':m['id'],'title':m['title'],'story':m['story']} for m in stories],'corrections':corrections,'unresolved':unresolved}
(P/'STORY-AGREEMENT.json').write_text(json.dumps(agreement,indent=2,ensure_ascii=False)+'\n')
md=['# Story reconciliation — top role','',f'**Status:** agree with corrections to `{digest}`. This is my role’s assessment, not a claim of the counterpart’s acceptance. The common M00–M19 keys and lane aliases remain; the two A-spaces do not merge.','', '## Specific changes and provenance','']
for c in corrections: md.append(f"- **{c['id']}:** {c['change']}" + (f" Sources [{'], ['.join(c['sources'])}]." if c['sources'] else ''))
md+=['','## Reconciled connected story by preserved moment','']
for m in stories: md.append(f"- **{m['id']} / {m['lane_id']} — {m['title']} ({m['date_or_stage']}):** {m['story']}")
md+=['','## Unresolved','']+['- '+u for u in unresolved]+['','## Sources','']
(P/'STORY-AGREEMENT.md').write_text('\n'.join(md)+'\n')
report=P/'REPORT.md'; txt=report.read_text()
start='<!-- BEGIN_GENERATED_TABLE -->'; end='<!-- END_GENERATED_TABLE -->'
if start not in txt or end not in txt: raise SystemExit('table delimiters absent; refusing to overwrite report')
tabletext='| Moment | Whole conditional gap Δ | Height and angular sectors | Meaning and placement evolution |\n|---|---|---|---|\n'+'\n'.join(table)
a,b=txt.split(start,1); _,c=b.split(end,1)
txt=a+start+'\n'+tabletext+'\n'+end+c
report.write_text(txt)
(P/'VALIDATION.json').write_text(json.dumps(validation,indent=2)+'\n')
print(json.dumps({'moments':len(result),'cells':len(cells),'coordinate_checks':validation['coordinate_checks'],'grid_error_max':validation['maximum_absolute_grid_difference'],'sign_disagreements':validation['sign_disagreements'],'validation_passed':validation['passed'],'signs':[(x['id'],x['whole_gap_expectation']) for x in result]},indent=2))
