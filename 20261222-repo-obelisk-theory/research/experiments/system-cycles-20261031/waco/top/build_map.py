#!/usr/bin/env python3
"""Reproducible illustrative non-bridging sector-shadow probe, not historical inference."""
import copy, json, math, hashlib
from pathlib import Path

ROOT=Path(__file__).resolve().parent
WORK=ROOT.parent/'pair-input'/'WORKING-STORY.json'
w=json.loads(WORK.read_text())
assert hashlib.sha256(WORK.read_bytes()).hexdigest()=='0966c20ad4f211dee2d996de8fd9b96540452620b4fd429c02add8e00cdca85d'
# (h, degrees, d). Coordinates are constructed hypotheses, not observations.
base={
'C00':(.82,315,.12),'C01':(.78,345,.20),'C02':(.74,25,.16),
'C03':(.63,5,.20),'C04':(.58,175,.18),'C05':(.26,190,.16),
'C06':(.15,245,.12),'C07':(.22,125,.12),'C08':(.18,180,.13),
'C09':(.32,250,.14),'C10':(.49,80,.15),'C11':(.36,135,.18),
'C12':(.20,200,.12),'C15':(.48,180,.10)}
changes=[{},
{'C01':(.85,335,.30),'C04':(.65,165,.25),'C02':(.77,15,.19)},
{'C11':(.40,135,.28),'C09':(.32,265,.21),'C06':(.15,250,.16)},
{'C12':(.27,205,.52),'C05':(.28,195,.42),'C08':(.20,190,.32),'C13':(.49,305,.31),'C14':(.36,105,.37)},
{'C13':(.50,325,.37),'C14':(.40,105,.39),'C05':(.32,210,.35),'C06':(.16,260,.24)},
{'C02':(.80,30,.26),'C10':(.62,65,.28),'C14':(.39,110,.45),'C13':(.52,315,.39)},
{'C06':(.18,265,.53),'C08':(.22,190,.42),'C12':(.29,205,.56),'C13':(.49,320,.46)},
{'C05':(.34,205,.48),'C11':(.42,150,.40),'C14':(.40,115,.57),'C03':(.64,350,.29)},
{'C02':(.84,50,.30),'C10':(.68,72,.33),'C13':(.54,315,.35),'C14':(.43,105,.42),'C06':(.18,265,.58)},
{'C00':(.80,315,.12),'C03':None,'C01':None,'C02':None,'C04':None,'C05':None,'C06':None,'C07':None,'C08':None,'C09':None,'C10':None,'C11':None,'C12':None,'C13':None,'C14':None,'C15':None,'C16':(.45,80,.20),'C17':(.38,100,.24)},
{'C15':(.48,180,.14),'C16':(.53,70,.24),'C17':(.38,100,.24)}]
sem=[
{'upper':'Scriptural discernment C00 and prophetic claims C01/C02 form an upper global/input to global/output shoulder.','middle':'Household rules and collective study hold the local sector; recruitment/output and contact/input remain distinct.','lower':'Food input, shelter, work and care form a low local/input foundation.','sectors':'A porous input/local economy and an outward teaching sector coexist; no absolute isolation.','meaning':'Provisioning and work sustain study and community; study gives those routines a shared orientation.','rival':'Some routines may have weak religious salience and should be unplaced instead.'},
{'upper':'C01 rises and shifts toward global/input, with a larger stipulated departure for the exclusive-authority claim.','middle':'C04 height and local/output reach increase as rules govern family roles; C02 also shifts.','lower':'Care, food and work stay at baseline rather than mechanically matching authority.','sectors':'Upper global/input grows more pronounced while local arrangements follow a separate trajectory.','meaning':'Claimed prophetic authority can define permissible intimacy and leadership; household compliance, resistance and resources in turn determine enforcement capacity.','rival':'If exclusive authority is viewed as entirely compatible and unchanged in departure, the upper increase can reverse.'},
{'upper':'C01/C02 remain in the asserted religious frame; external investigation is not itself an internal high cell.','middle':'Defensive C11 moves outward in the local/output wedge; exchange C09 turns toward input.','lower':'Food-input C06 moves modestly outward; this is a stipulated relational change, not a scarcity measurement.','sectors':'A thicker defensive local/output patch and a distinct input contact patch form.','meaning':'Preparatory interpretation can direct work, money and equipment toward defense; scrutiny and acquisition affect the practical constraints under which the claim is enacted.','rival':'Investigation might alter contact without affecting compatibility, or preparedness may predate this snapshot.'},
{'upper':'High interpretation continues conditionally; it does not absorb injuries or turn every resident into a single believer.','middle':'New C13 negotiator communication and C14 safe passage appear, occupying distinct input/global and output sectors.','lower':'Illustrated injury response, care and shelter widen local/lower footprints after the raid.','sectors':'Low local/injury and new upper-middle communication sectors appear together; no hull bridge.','meaning':'External violence damages the routines by which claims can be lived; those with interpretive authority can frame the danger and influence negotiation and release.','rival':'Trauma alone does not show departure from A; if care remains faithful under loss, its d could fall rather than rise.'},
{'upper':'Upper prophetic shoulder is held fixed; strong claims may coexist with partial release.','middle':'Contact turns toward global/input, reflecting a narrower mediated channel; safe passage remains output-oriented.','lower':'Child-care and provisioning shift separately; partial releases do not imply the care cell vanishes.','sectors':'Input-channel shear and output passage create distinct wedges, not an FBI cell within the system.','meaning':'Control of messages and leadership decisions condition practical release; separation and reports of treatment feed back on families and negotiators.','rival':'If care practice is continued by dispersed families, removal of its Mount Carmel component is not full cessation.'},
{'upper':'Prophetic teaching C02 shifts slightly up and outward; it remains a claim, not Koresh at the apex.','middle':'C10 rises toward constitutive output, as the broadcast becomes tied to promise and religious duty.','lower':'Exit practice remains materially constrained; other low cells do not all move.','sectors':'Global/output bulges while an exit wedge retains distinct departure.','meaning':'A promised broadcast made interpretation a condition in a practical exit plan; the claimed instruction to wait redirected that plan, while the broadcast made the claim public.','rival':'The official account reports an alternate alleged plan; intent and whether a sincere exit would have occurred are unresolved.'},
{'upper':'The interpretive shoulder stays high without assuming height measures loudness or power.','middle':'C13 bends back toward mediated input and outward; contact may be more difficult while still practiced.','lower':'Food, shelter and medical practices widen the modeled lower input/local region under interruption and disagreement.','sectors':'Input/local low wedge grows relative to a held upper shoulder: a lower bulge or upper neck under this specific drawing.','meaning':'Control over deliveries and electricity changes whether care and study can be carried out; appeals to revelation and negotiation priorities affect release and bargaining over goods.','rival':'No fact establishes that interruption raises d; classify it as a stressor without geometric movement under a different A interpretation.'},
{'upper':'The hypothetical disagreement C03 gains departure without assuming a developed counter-elite; the leadership claim persists.','middle':'Protection, defense and safe-passage practices diverge rather than rotating as a block.','lower':'The lower care wedge remains broad; some departures change participation but do not automatically erase shared practices.','sectors':'Local defense and outward passage separate; a split means distinct patches, not proof of formal opposition.','meaning':'Enforcement and expulsion shape who can enact the community order; exits, arrests and the status of families feed back on the credibility and practical options of that order.','rival':'Evidence for actual organized internal opposition is insufficient; C03 is only a hypothetical disagreement placeholder.'},
{'upper':'C02 rises toward constitutive global/output as the manuscript links prophetic interpretation to a proposed exit.','middle':'C10 increases h toward doctrinal output; C13/C14 move inward in this stipulated scenario as written transmission and passage are joined.','lower':'Provisioning remains strained in the scenario, and its input footprint grows.','sectors':'Output shoulder reorients while low input expands; a local neck and low bulge coexist.','meaning':'The writing proposal offers a way for the interpretive elite to render duty as a deliverable before surrender; incomplete materials, time and tactical pressure determine whether that plan can be realized.','rival':'A promised precondition can be read as a genuine route, a delay, or both; the feasibility and effect of waiting remain unproven.'},
{'upper':'The model stops representing the leader-specific live authority and teaching practices, not every surviving religious belief.','middle':'Negotiation and exit-at-site practices cease in this illustrative instantaneous post-fire snapshot; C16 testimony and C17 legal defense enter.','lower':'Site-specific shelter, care, work, defense and provisioning cells cease as modeled site practices; individual survivors and family needs remain.','sectors':'Existing wedges contract or disappear while conditional survivor-output wedges appear.','meaning':'The FBI operation, fire and deaths destroy the material setting of the former order; surviving testimony and counsel cannot reconstruct its lost people or prove the apex operative.','rival':'If some practices persist in a different location under the same labels or A ceases, this selected continuation picture is invalid.'},
{'upper':'No surviving Koresh-specific authority is automatically recreated; the discernment norm persists only in the conditional survivor invocation.','middle':'Mutual worship is reintroduced as a survivor practice, alongside testimony and legal defense.','lower':'No site-wide provisioning or shelter is silently restored; surviving people still need care beyond this sampled map.','sectors':'Local collective observance and global/output memory create a dispersed, asymmetric orientation.','meaning':'Memorial, belief and legal struggle can reorganize around loss, while differences in interpretation may require another invocation entirely.','rival':'Surviving religious groups may not share the proposed A, and other communities may reject Koresh interpretations.'}]

# Explicit stand-in, NOT the established tent algorithm: for each cell add a narrow
# annular sector between cone radius 1-y and 1-y+d at 0<=y<=h, with fixed +/-30deg.
# Union by radial max; no inter-cell bridges. Exactly integrate piecewise over
# angular endpoints and cell-height endpoints. A conditional scalar demonstration.
width=math.pi/6
bands=[(0,.33),(.33,.66),(.66,1.)]
def volume(cells, lo=0., hi=1.):
    angles={0.,2*math.pi}
    for h,t,d in cells.values():
        a=math.radians(t)
        angles.add((a-width)%(2*math.pi));angles.add((a+width)%(2*math.pi))
    angles=sorted(angles)
    heights=sorted({lo,hi}|{h for h,t,d in cells.values() if lo<h<hi})
    out=0.
    for a,b in zip(angles,angles[1:]):
        mid=(a+b)/2
        for l,u in zip(heights,heights[1:]):
            ym=(l+u)/2
            eligible=[d for h,t,d in cells.values() if h>=ym and abs((mid-math.radians(t)+math.pi)%(2*math.pi)-math.pi)<=width]
            d=max(eligible,default=0.)
            # Integrate 1/2*((1-y+d)^2-(1-y)^2) dy da.
            out+=(b-a)*(d*((u-l)-(u*u-l*l)/2)+(d*d/2)*(u-l))
    return out
profiles={
'C00':('high: a norm of scriptural discernment','global/input: scripture received as system-wide reference','low stipulated departure: broad discernment is provisionally closely compatible'),
'C01':('high: asserted authority to decide doctrine','global/input: who can interpret the common revelation','departure stipulates tension between broad discernment and one exclusive gatekeeper, not a moral verdict'),
'C02':('high: order-defining prophetic teaching','global/output: a message about the whole religious order','departure stipulates a particular interpretation that may or may not fit the broad A'),
'C03':('high-middle: possible interpretive disagreement','global: concerns the shared reading','hypothetical departure; an actual dissenter, their placeability and any organized counter-elite are unestablished'),
'C04':('middle-high: family arrangements as binding rules','local: particular household role allocation','departure stipulates a disputed implementation of the faith order, not a measurement of abuse'),
'C05':('low: immediate child and family care','local: needs of specific households','departure is a hypothetical relational mismatch, not a numerical score of danger or death'),
'C06':('low: food and water activity','local/input: supplies coming into community life','departure is a hypothetical compatibility judgment, not the quantity of food'),
'C07':('low: work and economic production','local/output: practical products and earnings','departure is a stipulated relation to the A, not income or work hours'),
'C08':('low: shelter and building upkeep','local: physical arrangements of community life','departure is a scenario judgment, not a measure of structural damage'),
'C09':('middle-low: exchange and contact','local/input: community receives practical contact and goods','departure is not social isolation or investigation intensity'),
'C10':('middle, rising if treated as doctrinal articulation','output/global: teaching or recruitment to others','departure is a stipulated fit of communication with A, not broadcast count'),
'C11':('middle-low: practical defensive preparation','local/output: enacted defense of community arrangements','departure is a stipulated relation to A, not legality or weapons quantity'),
'C12':('low: medical care','local: treatment of specific people','departure is a hypothetical normative relation, not injury severity'),
'C13':('middle: negotiative communication as an organized practice','input/global: mediation of messages and terms','departure is not number of phone calls, and excludes the FBI as an internal cell'),
'C14':('middle-low: concrete proposed passage and exit','output/local: people leaving a bounded practice','departure is a modeled relation of the passage arrangement to A, not the number who escape'),
'C15':('middle: communal worship and study as a practice','local: collective enactment by this community','low stipulated departure is not proof that participants agree'),
'C16':('middle: testimony and memorial practice','output/global: meaning and memory conveyed beyond a household','post-fire placeability and continuation under A are unknown'),
'C17':('middle-low: legal representation and defense practice','output: communications and responses in legal proceedings','post-fire placeability under A is unknown; external courts are not cells')}
state={}; prev=None; prev_bands=None; previous_state={}; rows=[]
for i,(delta,meta) in enumerate(zip(changes,sem)):
    state=copy.deepcopy(base if i==0 else state)
    for k,v in delta.items():
        if v is None: state.pop(k,None)
        else: state[k]=v
    assert all(0<=h<1 and 0<=t<360 and d>=0 for h,t,d in state.values())
    vols=[volume(state,l,u) for l,u in bands]; whole=sum(vols)
    delta_v=None if prev is None else whole-prev
    direction='baseline' if prev is None else ('up' if delta_v>1e-10 else 'down' if delta_v< -1e-10 else 'same')
    coords={}
    for id,(h,t,d) in state.items():
        r=1-h+d; a=math.radians(t)
        coords[id]={'h':h,'theta_degrees':t,'d':d,'x':round(r*math.cos(a),7),'z':round(r*math.sin(a),7)}
    rows.append({'id':w['moments'][i]['id'],'title':w['moments'][i]['title'],
        'date_or_stage':w['moments'][i]['date_or_stage'],'prior_moment':None if i==0 else w['moments'][i-1]['id'],
        'historical_evidence_status':'sourced event narrative; coordinates and envelope hypothetical'+(' and A operativity unknown' if i>=9 else ''),
        'population_placement_changes':meta['meaning'],'upper':meta['upper'],'middle':meta['middle'],'lower':meta['lower'],
        'angular_sectors':meta['sectors'],'rival_possibility':meta['rival'],
        'conditional_gap':{'unitless_band_volumes':dict(zip(['lower_0_to_0.33','middle_0.33_to_0.66','upper_0.66_to_1'],[round(x,8) for x in vols])),
          'band_tendencies':dict(zip(['lower','middle','upper'], [('baseline' if prev_bands is None else 'up' if v-p>1e-10 else 'down' if v-p< -1e-10 else 'same') for v,p in zip(vols,prev_bands or vols)])),
          'whole_gap':round(whole,8),'change_from_prior':None if prev is None else round(delta_v,8),'direction':direction,
          'conditions':'Illustrative coordinates, fixed-A assumption and explicitly defined 30-degree sector-shadow test only; not estimated history or a selected Obelisk drawing.'},
        'coordinate_facts':{'appeared':sorted(set(state)-set(previous_state)), 'ceased_in_scenario':sorted(set(previous_state)-set(state)), 'changed':sorted(k for k in set(state)&set(previous_state) if state[k]!=previous_state[k])},
        'present_cells':coords,'absent_or_unplaced':[c['id'] for c in w['cells'] if c['id'] not in state]})
    prev=whole; prev_bands=vols; previous_state=copy.deepcopy(state)
out={'status':'top_down_conditional_storyboard_not_empirical_measurement','system':w['system'],'candidate_A':w['candidate_A'],'boundary':w['boundary'],
     'working_story_sha256':hashlib.sha256(WORK.read_bytes()).hexdigest(),'cells':w['cells'],
     'cell_identity_rule':'In this illustrative sample C01–C15 refer to their practice or claim as enacted by the organized pre-fire Mount Carmel community, not every version elsewhere. M09 cessation is a hypothetical end of those particular site-organized practices, not universal end of beliefs or persons. C00 norm and new C16/C17 are hypothesized to persist or emerge conditional on the same A. C15 reappears in M10 only as an explicit hypothesis of the same practice continuing among survivors; the continuity is not established. Absence means absent OR unplaced under this scenario, not proven historical nonexistence.',
     'cell_placement_rationale':{k:dict(zip(['height','azimuth','departure'],v)) for k,v in profiles.items()},
     'coordinate_meanings':{'h':'material 0 to constitutive 1, never rank or moral value','theta':'global 0, output 90, local 180, input 270 degrees; mixtures allowed','d':'stipulated departure from compatibility with proposed A; not hardship or extremism','r':'1-h+d','xyz':'(r*cos(theta), h, r*sin(theta))'},
     'toy_drawing':{'type':'explicit non-bridging sector-shadow probe; not claimed identical to working tent/shadow', 'rule':'For each cell (h,theta,d), at each height y from 0 to h include radial annular sector 1-y <= r <= 1-y+d within angular distance 30 degrees of theta; take union by maximum d, and include cone. Cone-subtracted gap is exactly integrated. Angular boundaries are measure zero. Finite and non-bridging.', 'half_width_degrees':30,'bands':bands,'status':'application-specific demonstration only; drawing choice unselected'},
     'L2':'unknown historically, not inferred from violence, attendance or speech','L3':'not supplied as historical reading; toy raw differences are not normalized L3',
     'V':'not computed; State Law requires fixed operative A, positive known L2 and readable endpoints',
     'moments':rows,'unresolved':w['unresolved']}
(ROOT/'MAP.json').write_text(json.dumps(out,indent=2,ensure_ascii=False)+'\n')
print('id  lower      middle     upper      whole       change     direction')
for row in rows:
    q=row['conditional_gap']; v=list(q['unitless_band_volumes'].values()); print(row['id'],*(f'{x:.6f}' for x in v),f"{q['whole_gap']:.6f}",str(q['change_from_prior']),q['direction'])
# Check every coordinate reconstruction and deterministic integrals.
for row in rows:
    for c in row['present_cells'].values():
        h,t,d=c['h'],c['theta_degrees'],c['d']; r=1-h+d
        assert 0<=h<1 and d>=0 and math.isclose(math.hypot(c['x'],c['z']),r,abs_tol=1e-6)
        assert math.isclose((math.degrees(math.atan2(c['z'],c['x']))%360),t,abs_tol=1e-4)
    q=row['conditional_gap']; assert abs(sum(q['unitless_band_volumes'].values())-q['whole_gap'])<3e-8
assert len(rows)==11 and [r['id'] for r in rows]==[f'M{i:02}' for i in range(11)]
print('VALIDATION PASS: 11 matching moments; every present point in domain, reconstructed radius and angle; band integrals sum to whole.')
