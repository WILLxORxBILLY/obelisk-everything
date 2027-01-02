"""Pack the Pluto engine's saved states into an offline model viewer; no simulation happens here.

Run from the repository root with the lab Python. Numerical outputs remain authoritative;
the single-page viewer contains explicitly quantized spatial readings and full-precision scalar readings.
"""
from __future__ import annotations
import argparse
import base64
import csv
import gzip
import hashlib
import html
import io
import json
import math
from collections import Counter
from datetime import date, timedelta
from pathlib import Path
import numpy as np

if __package__:
    from .model_io import load_model
else:
    from model_io import load_model
from PIL import Image, ImageDraw

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
AXIOM = 'Pluto is the ninth planet'
COMPACT = dict(ensure_ascii=False, separators=(',', ':'), allow_nan=False)
LABELS = {'historical':'Source-conditioned · α = 0', 'no_drive':'No observations · α = 0',
          'semantic_blind':'Same events, content ignored · α = 0', 'alpha_plus_one':'Source-conditioned · α = +1',
          'plus_one_no_drive':'No observations · α = +1', 'plus_one_blind':'Same events, content ignored · α = +1'}
AXES = ['2 Re ρ₀₁','−2 Im ρ₀₁','ρ₀₀−ρ₁₁']
WITHHELD = 'wiki-71593296-lead'
CONTROL_LABEL = 'Omit just the Aug 24 passage · α = 0'

def compressed(data):
    return base64.b64encode(gzip.compress(data,compresslevel=9,mtime=0)).decode('ascii')

def read(path):
    return json.loads(path.read_text(encoding='utf-8'))

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def activities(path):
    windows = [('vote','Aug–Sep 2006',date(2006,8,14),date(2006,9,4)), ('flyby','July 2015',date(2015,7,10),date(2015,7,19))]
    with path.open(encoding='utf-8', newline='') as f: records=list(csv.DictReader(f))
    ids={r['oldid'] for r in records}; assert len(ids)==len(records)
    counts=Counter((r['window'],r['timestamp'][:10]) for r in records)
    groups=[]
    for key,label,start,end in windows:
        days = [(start+timedelta(days=i)).isoformat() for i in range((end-start).days)]
        groups.append({'label':label,'dates':days,'counts':[counts[key,d] for d in days]})
    assert sum(sum(g['counts']) for g in groups)==len(records)
    return {'groups':groups,'note':f"{len(records):,} surviving public revisions on {len({r['pageid'] for r in records})} followed page IDs. Each bar is one UTC day on a shared count scale. The periods are separate; editing activity is not a stance or a semantic write."}

def google(folder):
    trends=read(folder/'trends.json'); series=trends.get('series')
    if series is not None: raise ValueError('New same-request series: add a verified, unit-aware display for this schema')
    result={'status':'No comparable Google Trends index series was recovered. Missing is not zero. Google’s separate historical publications give context only:', 'witnesses':[]}
    # The July item's report week does not establish the underlying counting period or geographical scope.
    # Pull verbatim primary-source descriptions from the data; never infer a missing number from a graphic.
    srcs={s['id']:s for s in trends['sources']}
    for w in trends['witnesses']:
        s=srcs[w['source_id']]
        if w['measure']=='gaining_query_rank':
            result['witnesses'].append({'text':f"{w['period']['label']}: ‘{w['label']}’ ranked #{w['value']} in Top 15 Gaining Queries. Not a search count.",'url':s['url']})
        elif w['measure']=='reported_search_count_lower_bound' and not any(p['url']==s['url'] for p in result['witnesses']):
            result['witnesses'].append({'text':f"{w['period']['label']}: “{s['quote']}” The counting interval and geography are unspecified.",'url':s['url']})
    if not result['witnesses']: raise ValueError('Missing sparse Google witnesses')
    return result

def timeline_record(f,model,passage_index):
    keys=f['source_keys']; passages=[passage_index[k] for k in keys if k in passage_index]
    clock={'segment':f['segment'],'reset':f['reset']}
    if not passages:
        src=model['sources'][keys[0]]
        activity=src['kind']=='revision_metadata_only'
        return {**clock,'id':f['id'],'period':f['period'],'date':str(f['date'] or ''),'role':f['label'],'quote':(f"{src['count']:,} recorded edits across the followed pages on this UTC date. No passage was sampled here." if activity else 'The stipulated starting state, before any source observation.'),'url':'','cite':('English Wikipedia revision metadata · daily aggregate' if activity else 'Simulated state · not a historical source'),'context':src.get('note',''),'keys':keys,'oldid':'','additional':[]}
    p=passages[0];ann=p['annotation']; oldid=str(p['oldid']);role=ann['role'].replace('_',' ').capitalize()
    return {**clock,'id':f['id'],'period':f['period'],'date':str(f['date'] or p['timestamp']),'role':role,'quote':p['quote'],'url':p['source_url'],'cite':f"{p['page']} · revision {oldid}",'context':ann['rationale'],'keys':keys,'oldid':oldid,
            'additional':[{'role':q['annotation']['role'].replace('_',' ').capitalize(),'quote':q['quote'],'context':q['annotation']['rationale'],'cite':f"{q['page']} · {q['oldid']}",'url':q['source_url']} for q in passages[1:]]}

def action(f,b):
    ops=f.get('operations',[])
    if not ops: return 'No new observation. This is the saved model state.'
    return 'Model operation: '+' · '.join(str(o.get('reason') or o.get('kind') or 'model step').replace('_',' ') for o in ops)

def corpus_index(folder):
    rows=[json.loads(s) for s in (folder/'passages.jsonl').read_text().splitlines() if s.strip()]
    out={r['id']:r for r in rows}; assert len(out)==len(rows)
    return out

def assemble(model_path, folder, withheld_path=None):
    model=load_model(model_path)
    if model['axiom']!=AXIOM: raise ValueError('Wrong reference')
    branches=model['branches']; labels=dict(LABELS); assert set(branches)==set(labels)
    if model['withheld']: raise ValueError('Principal manifest already withholds a passage')
    if withheld_path is not None:
        control=load_model(withheld_path)
        if control['withheld']!=[WITHHELD] or any(control[k]!=model[k] for k in ('axiom','configuration','fit_sha256','cells','probes','sources','coverage','projection')):
            raise ValueError('Unmatched withholding intervention: source, physical geometry, model law or fitting changed')
        branch=control['branches']['historical']; branch_frames=branch['frames']; j=next(i for i,f in enumerate(branch_frames) if f['id']==WITHHELD)
        if not any(op.get('category')=='withheld' for op in branch_frames[j]['operations']): raise ValueError('Withholding did not reach the named operation')
        for f,g in zip(branch_frames[:j],branches['historical']['frames'][:j],strict=True):
            if any(f[k]!=g[k] for k in ('id','density','activation','hilbert','reading','operations')): raise ValueError('Counterfactual diverges before the withheld observation')
        branches['omit_passage']=branch; labels['omit_passage']=CONTROL_LABEL; del control
    names=list(branches)
    hist=branches['historical']['frames']; probes=np.asarray(model['probes']['xyz'],float)
    assert probes.ndim==2 and probes.shape[1]==3 and np.all((probes[:,2]>=0)&(probes[:,2]<1)) and np.all(np.hypot(probes[:,0],probes[:,1])<1-probes[:,2])
    xyz=probes.tolist(); shape=(12,8,28); assert math.prod(shape)==len(xyz); table=corpus_index(folder)
    timeline=[timeline_record(f,model,table) for f in hist]; ids=[f['id'] for f in hist]; assert len(ids)==len(set(ids))
    vols={}; max_cell=0.; all_points=[]
    for b in names:
        frames=branches[b]['frames']; assert [f['id'] for f in frames]==ids,(b,'clock')
        a=np.asarray([f['density'] for f in frames],float); assert a.shape==(len(ids),len(xyz)) and np.isfinite(a).all() and np.min(a)>=0
        vols[b]=a;max_cell=max(max_cell,max(max(f['activation']) for f in frames));all_points.extend(f['hilbert'] for f in frames if f['hilbert'] is not None)
    vals=np.concatenate([a.ravel() for a in vols.values()]);positive=vals[vals>0]; assert positive.size
    knee=float(np.quantile(positive,.5));cap=float(np.quantile(positive,.975)); store=math.log1p(float(vals.max())/knee); branches_out={}; errors={}
    row_ids={}
    for b,a in vols.items():
        q=np.rint(np.log1p(a/knee)*65535/store).astype('<u2'); decoded=knee*np.expm1(q.astype(float)/65535*store)
        # Include the browser's final Float32 conversion in the reported display error.
        decoded=decoded.astype(np.float32).astype(float)
        errors[b]=float(np.max(np.abs(a-decoded))); sparse=[]
        for f in branches[b]['frames']:
            sparse.append({k:f[k] for k in ('id','activation','active','hilbert','reading')}|{'action':action(f,b),'operations':f['operations']})
        # Deduplicate exact display rows, never the simulator's float64 outputs.
        rows=[row_ids.setdefault(row.tobytes(),len(row_ids)) for row in q]
        branches_out[b]={'label':labels[b],'rows':rows,'frames_z':compressed(json.dumps(sparse,**COMPACT).encode())}
    bank=np.frombuffer(b''.join(row_ids),dtype='<u2').reshape(-1,len(xyz))
    offsets=np.diff(bank,axis=1,prepend=np.zeros((len(bank),1),dtype='<u2')).astype('<u2')
    planes=offsets.view('u1').reshape(len(bank),len(xyz),2).transpose(2,0,1)
    row_bank={'rows':len(bank),'codec':'delta-u16le-byteplanes-gzip','data':compressed(planes.tobytes())}
    hp=np.asarray(all_points,float);lo=hp.min(axis=0);hi=hp.max(axis=0); center=(lo+hi)/2;span=max(1e-10,np.linalg.norm((hi-lo)/2))*1.14
    cell_out=[dict(c,short=f'Cell {i+1}') for i,c in enumerate(model['cells'])]; n=len(cell_out)
    cal=read(folder/'calibration/manifest.json');opening=next((i for i,t in enumerate(timeline) if t['oldid']=='71593296' or '71593296' in ' '.join(t['keys'])),None)
    if opening is None: opening=next(i for i,t in enumerate(timeline) if t['url'])
    out={'schema':'pluto-view/1','principal':model['principal'],'opening':opening,'axiom':AXIOM,'timeline':timeline,'cells':cell_out,'grid':{'xyz':xyz,'shape':shape},'scale':{'cap':cap,'knee':knee,'storage_log':store,'activation_cap':max_cell or 1.,'decoded_max_abs_error':errors},'branches':branches_out,
         'projection':{'caption':'Normalized two-cell block','short':'Fixed observables · not cone coordinates','axes':AXES,'center':center.tolist(),'span':float(span)},
         'activity':activities(folder/'activity.csv'),'attention':google(folder),'lineage':{'model_sha256':sha(model_path),'passages_sha256':sha(folder/'passages.jsonl'),'activity_sha256':sha(folder/'activity.csv'),'trends_sha256':sha(folder/'trends.json')},
         'methods':[f"The calibration packet contains {cal['records']} cleaned text units from {len(cal['pages'])} pre-2005 Wikipedia revisions. One part fits a lexical map; another checks it. The {n} exterior sites are then fixed. They are learned addresses, not containers for articles; their activation is Tr(R Eᵢ).",
                    'The quoted text is observed. Its interpretation and its conversion into an observation operator are declared modeling choices. Edit counts and Google attention are not stance estimates.',
                    'A never moves or changes. The principal run stipulates the apex condition p = 0 (α = 0). A separate α = +1 run tests dependence on that choice; neither number was inferred from the sentence.',
                    'The section and 3D view use the same fixed interior grid and intensity diag(Q R Q†). The color ramp uses a single log scale across branches and dates, clipping the upper 2.5% of positive sampled values for display only. Click to read a value; the unquantized data are authoritative.',
                    'The Hilbert view shows three expectations of a fixed two-cell block normalized by the total excitation, not a location in physical space and not the complete state. Gaps between separate periods are not connected.',
                    'L2 is excitation relative to the declared capacity. L3 is loss of active coherent organization; D = L2(1 − L3). These describe the simulated state, not a historical truth probability. L3 has no value at rest.']}
    if withheld_path is not None: out['lineage']['withheld_model_sha256']=sha(withheld_path)
    out['row_bank']=row_bank
    diffs=np.concatenate([np.abs(vols[b]-vols['plus_one_no_drive' if b in ('alpha_plus_one','plus_one_blind','plus_one_no_drive') else 'no_drive']).ravel() for b in names]); pos=diffs[diffs>0]
    out['scale']['delta_cap']=float(np.quantile(pos,.975)) if len(pos) else cap
    out['scale']['delta_knee']=float(np.quantile(pos,.5)) if len(pos) else knee
    out['evidence']=[{'id':r['id'],'page':r['page'],'date':r['timestamp'],'quote':r['quote'],'role':r['annotation']['role'].replace('_',' ').capitalize(),'scope':r['annotation']['scope'],'voice':r['annotation']['voice'],'rank':r['annotation']['rank'],'candidates':r['annotation']['candidates'],'why':r['annotation']['rationale'],'url':r['source_url'],'diff':r['diff_url'],'parent':r['parentid'],'eligible':r['admission']['eligible'],'admission_note':r['admission']['reason']} for r in table.values()]
    out['methods'].append('Difference mode subtracts the no-observation run with the same α at the same sampled point and step. It has its own shared signed log scale; positive is amber, negative is blue-green. Values are differences of display-decoded densities; scientific tests use lossless arrays.')
    return out, vols['historical'][opening]

def poster(view, density):
    """Saved no-script opening frame. Projection of *the same* grid, not an artist's stand-in."""
    w,h=850,480; im=Image.new('RGB',(w,h),(16,23,19));d=ImageDraw.Draw(im,'RGBA');yaw,el=.48,.32;scale=min(w*.376,h*.61)
    def pt(x,y,z):
        depth=x*math.sin(yaw)+y*math.cos(yaw);return w*.5+scale*(math.cos(yaw)*x-math.sin(yaw)*y),h*.628-scale*(math.cos(el)*z-math.sin(el)*depth),math.cos(el)*depth+math.sin(el)*z
    def cyl(r,t,h): return pt(r*math.cos(t),r*math.sin(t),h)
    def cir(p,r,c): x,y=p[:2]; d.ellipse((x-r,y-r,x+r,y+r),fill=c)
    for z in np.arange(7)/7:
        d.line([cyl(1-z,a,z)[:2] for a in np.linspace(0,2*math.pi,100)],fill=(113,147,126,90),width=1)
    for t in np.arange(14)*2*math.pi/14:d.line([cyl(1,t,0)[:2],pt(0,0,1)[:2]],fill=(126,157,134,56),width=1)
    colors=np.array([[36,48,44],[46,74,71],[59,131,132],[127,181,164],[219,166,103],[255,231,181]]);xx=[0,.13,.35,.57,.78,1];sc=view['scale'];k=sc['knee'];cap=sc['cap']
    for p,val in sorted(zip([pt(*q) for q in view['grid']['xyz']],density),key=lambda q:q[0][2]):
        s=min(1,math.log1p(val/k)/math.log1p(cap/k));rgb=tuple(int(np.interp(s,xx,colors[:,j])) for j in range(3));
        if s>=.006:cir(p,1.65+2.8*s,(*rgb,int(255*(.18+.66*s))))
    for i,c in enumerate(view['cells']): cir(cyl(1-c['b'],c['theta'],c['a']),5,(255,211,139) if not i else (155,209,183))
    a=pt(0,0,1);cir(a,4,(255,224,169));d.text((a[0]+8,a[1]-11),'A',fill=(255,224,169));buf=io.BytesIO();im.save(buf,format='PNG',optimize=True)
    return '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 480" role="img" aria-label="Saved source-conditioned field at selected opening observation"><image width="850" height="480" href="data:image/png;base64,'+base64.b64encode(buf.getvalue()).decode()+'"/></svg>'
def build(model_path=HERE/'model.json',out_path=HERE/'replay.html',folder=HERE/'data',withheld_path=None):
    v,density=assemble(model_path,folder,withheld_path);tmpl=(HERE/'viewer.template.html').read_text();js=(HERE/'viewer.js').read_text()
    if withheld_path is not None and (len(v['branches'])!=7 or 'omit_passage' not in v['branches']): raise ValueError('Withheld branch did not reach the viewer')
    # Ship the checked shared geometry implementation unchanged except for its ES module export syntax.
    geometry=(ROOT/'engine/hilbert_viewer/replay-fidelity.mjs').read_text().replace('export function ', 'function ')
    tr=v['timeline'][v['opening']];fr=json.loads(gzip.decompress(base64.b64decode(v['branches'][v['principal']]['frames_z'])))[v['opening']];raw=json.dumps(v,**COMPACT).replace('<','\\u003c')
    replacements={'__STATIC_POSTER__':poster(v,density),'__STATIC_ROLE__':html.escape(tr['role']),'__STATIC_QUOTE__':html.escape(tr['quote']),'__STATIC_CITE__':html.escape(tr['cite']),'__STATIC_DATE__':html.escape(tr['date']),'__STATIC_OP__':html.escape(fr['action']),'__STATIC_INSPECT__':'Frozen source-conditioned state · interactive controls below','__PAYLOAD__':raw,'__VIEW_JS__':js,'__ENGINE_GEOMETRY__':geometry}
    replacements.update({'__L2__':format(fr['reading']['L2'],'.5g'),'__L3__':format(fr['reading']['L3'],'.5g'),'__D__':format(fr['reading']['D'],'.5g')})
    for key,value in replacements.items():
        assert tmpl.count(key)==1,key;tmpl=tmpl.replace(key,value)
    out_path.parent.mkdir(parents=True,exist_ok=True);out_path.write_text(tmpl,encoding='utf8');return {'html_bytes':out_path.stat().st_size,'sha256':sha(out_path),'opening':tr['id'],'frames':len(v['timeline']),'branches':len(v['branches']),'probes':len(v['grid']['xyz']),'density_display_error':v['scale']['decoded_max_abs_error']}

if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('--model',type=Path,default=HERE/'model.json');ap.add_argument('--withheld-model',type=Path,help='Matched --withhold wiki-71593296-lead manifest');ap.add_argument('--out',type=Path,default=HERE/'replay.html');args=ap.parse_args();print(json.dumps(build(args.model,args.out,withheld_path=args.withheld_model),indent=2))
