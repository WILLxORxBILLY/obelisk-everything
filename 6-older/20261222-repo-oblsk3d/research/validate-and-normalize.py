"""Read the paired maps, independently check domains/conversions and emit adapter-neutral story packets.
No empirical fitting, envelope/drawing choice, activation instrument or simulator is introduced.
"""
from pathlib import Path
import json,math,hashlib,collections
ROOT=Path(__file__).parent
CASES=['church','waco','board','brands','blm','kibbutz','fbi']
OUT=ROOT/'normalized';OUT.mkdir(exist_ok=True)
TOL=2e-8
manifest=[];results=[]
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for case in CASES:
    folder=ROOT/case
    source=folder/'bottom'/'MATCHED-MAP.json'
    if not source.exists():source=folder/'bottom'/'MAP.json'
    if not source.exists():results.append({'case':case,'error':'missing bottom map'});continue
    m=json.loads(source.read_text())
    canon=folder/'PAIR-CANONICAL-STORY.json'
    cm=json.loads(canon.read_text()) if canon.exists() else None
    stories={x['id']:x for x in cm.get('moments',[])} if cm else {}
    vocabulary=m.get('cells',m.get('cell_vocabulary',[]))
    known={str(x.get('id',x.get('cell_id'))):x for x in vocabulary} if isinstance(vocabulary,list) else vocabulary
    moments=[];errors=[];count=0;unplaced=0
    for moment in m['moments']:
        mid=moment['id'];items=moment.get('placements',moment.get('coordinates',moment.get('points',moment.get('cells',[]))))
        if not isinstance(items,list):errors.append([mid,'unsupported coordinate container',str(type(items))]);continue
        points=[];ids=[]
        for item in items:
            cid=item.get('cell_id',item.get('cell',item.get('id')))
            if not cid:errors.append([mid,'missing cell id']);continue
            ids.append(cid)
            if cid not in known:errors.append([mid,cid,'undefined cell identity'])
            if 'h' not in item:
                unplaced+=1;points.append({'cell_id':cid,'placement_status':item.get('status','unknown'),'source':item});continue
            h=item['h'];theta=item.get('theta_deg',item.get('theta_degrees'));d=item['d']
            if not all(isinstance(v,(int,float)) and not isinstance(v,bool) and math.isfinite(v) for v in [h,theta,d]):errors.append([mid,cid,'nonfinite or invalid number']);continue
            if not 0<=h<1:errors.append([mid,cid,'height out of bounds',h])
            if not 0<=theta<360:errors.append([mid,cid,'angle out of bounds',theta])
            if d<0:errors.append([mid,cid,'negative departure',d])
            r=1-h+d;x=r*math.cos(math.radians(theta));z=r*math.sin(math.radians(theta))
            for key,target in [('r',r),('x',x),('z',z)]:
                if key in item and not math.isclose(item[key],target,rel_tol=TOL,abs_tol=TOL):errors.append([mid,cid,'conversion mismatch',key,item[key],target])
            if r<1-h-TOL:errors.append([mid,cid,'inside forbidden cone'])
            points.append({'cell_id':cid,'h':h,'theta_deg':theta,'d':d,'r':r,'x':x,'z':z,'placement_status':'illustrative_stipulation_not_empirical_measurement','source':item})
            count+=1
        if len(ids)!=len(set(ids)):errors.append([mid,'duplicate cell identities'])
        story=stories.get(mid,moment)
        moments.append({'id':mid,'lane_id':moment.get('lane_id'),'title':story.get('title',moment.get('title')),'date_or_stage':story.get('date_or_stage',moment.get('date_or_stage')),'story':story.get('story',moment.get('story')),'points':points,'historical_L2':None,'gap':None,'L3':None,'V':None,'quantities_status':'not_calculated_not_empirical; see source map for separate toy L2 assumptions'})
    mids=[x['id'] for x in moments]
    if len(mids)!=len(set(mids)):errors.append(['duplicate moment identities'])
    if stories and set(stories)!=set(mids):errors.append(['canonical story/map moment set mismatch',sorted(stories),sorted(mids)])
    signatures=[]
    sha=digest(canon) if canon.exists() else None
    for role in ['bottom','top']:
        p=folder/role/'PAIR-SIGNOFF.json'
        if p.exists():
            s=json.loads(p.read_text());signatures.append({'role':role,'accepted_exact_canonical_story':s.get('agree') is True and s.get('canonical_story_sha256')==sha,'sha256':digest(p),'unresolved':s.get('unresolved',s.get('concrete_remaining_conflicts',[]))})
        else:signatures.append({'role':role,'accepted_exact_canonical_story':False,'status':'missing'})
    packet={'case':case,'status':'illustrative_semantic_storyboard_not_empirical_validation','source_map':str(source.relative_to(ROOT)),'source_map_sha256':digest(source),'canonical_story':str(canon.relative_to(ROOT)) if canon.exists() else None,'canonical_story_sha256':sha,'candidate_A':m.get('candidate_A'),'boundary':m.get('boundary',m.get('system_boundary')),'invocations':m.get('invocations'),'coordinate_semantics':{'h':'material enactment to constitutive order-defining ought; not social rank','azimuth':{'global':0,'output':90,'local':180,'input':270},'r':'1-h+d','d':'departure relative to this A; not moral badness or disagreement'},'cells':vocabulary,'moments':moments,'pair_signoffs':signatures,'limits':['Canonical story is reconciled; coordinate choices remain illustrative.','Cell identity and labels retain the semantically rich system; the 3D coordinates do not exhaust meaning.','No drawing rule, gap normalization, empirical activation or causal simulator is selected here.','Unknown/unplaced cells must never be silently turned into absence or numerical improvement.']}
    output=OUT/(case+'.json');output.write_text(json.dumps(packet,indent=2))
    row={'case':case,'moments':len(moments),'vocabulary_cells':len(known),'placements_checked':count,'unknown_or_unplaced_rows':unplaced,'canonical_story_both_signatures':len(signatures)==2 and all(x['accepted_exact_canonical_story'] for x in signatures),'errors':errors,'source_map':str(source.relative_to(ROOT)),'source_sha256':digest(source)}
    results.append(row);manifest.append({'path':str(output.relative_to(ROOT)),'sha256':digest(output)})
summary={'cases_expected':len(CASES),'cases_checked':len(results),'total_moments':sum(r.get('moments',0) for r in results),'total_coordinate_rows_checked':sum(r.get('placements_checked',0) for r in results),'all_coordinate_checks_pass':len(results)==len(CASES) and all(not r.get('errors') and 'error' not in r for r in results),'all_pairs_signed_identical_story':len(results)==len(CASES) and all(r.get('canonical_story_both_signatures') for r in results),'tolerance':TOL,'checks':['finite h/theta/d','0<=h<1','0<=theta<360','d>=0','r=1-h+d','Cartesian conversions where supplied','surface exclusion','known and unique per-moment cell IDs','unique moment IDs','canonical story/map moment sets','both signoffs exact SHA256'],'not_checked':['empirical coordinate validity','historical source truth','drawing-dependent volume','geometric parity of initial independent top maps','causal dynamics'],'results':results,'normalized_manifest':manifest}
(ROOT/'PARENT-VALIDATION.json').write_text(json.dumps(summary,indent=2))
print(json.dumps(summary,indent=2))
