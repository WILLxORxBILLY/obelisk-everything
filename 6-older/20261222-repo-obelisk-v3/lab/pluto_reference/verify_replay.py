"""Audit the shipped viewer against the two lossless manifests, without importing the viewer builder.

python -m lab.pluto_reference.verify_replay --withheld-model PATH/model.json --browser PATH/check-output
Reports JSON on stdout. The browser evidence must have been collected on identical HTML bytes.
"""
from __future__ import annotations

import argparse
import base64
import gzip
import hashlib
import json
import re
import zlib
from collections import Counter
from pathlib import Path

import numpy as np
from PIL import Image

HERE=Path(__file__).resolve().parent
TARGET='wiki-71593296-lead'


def require(test, reason):
    if not test:
        raise ValueError(reason)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read(path):
    return json.loads(path.read_bytes())


def lossless(path, branch, n):
    blocks=[]; i=0
    for row in branch['density_shards']:
        b=(path.parent/row['file']).read_bytes()
        require(sha(b)==row['sha256'] and row['start']==i and row['cols']==n, 'lossless shard: '+row['file'])
        block=np.frombuffer(zlib.decompress(b),dtype='<f8').reshape(row['rows'],n)
        require(np.isfinite(block).all() and block.min()>=0, 'bad physical samples')
        blocks.append(block); i+=row['rows']
    require([f['density_row'] for f in branch['frames']]==list(range(i)),'lossless clock')
    return np.vstack(blocks)


def verify(html, principal, withheld, browser):
    body=html.read_bytes(); bchecks=read(browser/'checks.json')
    require(bchecks['passed'] and bchecks['file_sha256']==sha(body),'different or failed browser evidence')
    view=json.loads(re.search(rb'<script id="model-data" type="application/json">(.*?)</script>',body,re.S)[1]); p=read(principal); w=read(withheld)
    require(p['axiom']==w['axiom']==view['axiom']=='Pluto is the ninth planet' and p['withheld']==[] and w['withheld']==[TARGET],'unmatched A or intervention')
    for key in ('configuration','fit_sha256','cells','probes','sources','coverage','projection'):
        require(p[key]==w[key], 'unmatched inputs: '+key)
    for key,f in [('model_sha256',principal),('withheld_model_sha256',withheld),('passages_sha256',HERE/'data/passages.jsonl'),('activity_sha256',HERE/'data/activity.csv'),('trends_sha256',HERE/'data/trends.json')]:
        require(view['lineage'][key]==sha(f.read_bytes()), 'viewer source fingerprint: '+key)
    xyz=np.array(p['probes']['xyz']); N=len(xyz); shape=tuple(p['probes']['shape']); T=len(view['timeline']); j=view['opening']
    require(xyz.tolist()==view['grid']['xyz'] and shape==tuple(view['grid']['shape'])==(12,8,28) and np.prod(shape)==N,'physical sample geometry')
    require(np.all(np.hypot(xyz[:,0],xyz[:,1])<1-xyz[:,2]) and np.all((xyz[:,2]>0)&(xyz[:,2]<1)), 'interior coordinates')
    require(all(a=={k:b[k] for k in a} for a,b in zip(p['cells'],view['cells'],strict=True)),'fixed cell parameters')
    ids=[f['id'] for f in view['timeline']]; require(ids[j]==TARGET and len(set(ids))==T,'event or opening index')
    for i,f in enumerate(view['timeline']):
        raw=p['branches']['historical']['frames'][i]; require(f['id']==raw['id'] and f['segment']==raw['segment'] and f['reset']==raw['reset'] and f['keys']==raw['source_keys'],'timeline')
        if raw['id'] in p['sources'] and p['sources'][raw['id']]['kind']=='wikipedia_passage':
            src=p['sources'][raw['id']]; require((f['quote'],f['url'],f['date'])==(src['quote'],src['source_url'],src['timestamp']),'passage join: '+f['id'])
    bank=view['row_bank']; require(bank['codec']=='delta-u16le-byteplanes-gzip','unexpected codec'); B=bank['rows']
    lo,hi=np.frombuffer(gzip.decompress(base64.b64decode(bank['data'])),np.uint8).reshape(2,B,N).astype('u4')
    q=np.cumsum(lo+256*hi,axis=1).astype('u2'); scale=view['scale']; bank_decoded=(scale['knee']*np.expm1(q.astype(float)*(scale['storage_log']/65535))).astype('f4')
    errors={}; live={}; submitted={}; primaries={}; grid_rows={}; require(set(view['branches'])==set(p['branches'])|{'omit_passage'}, 'missing or extra trajectories')
    for b,v in view['branches'].items():
        is_omitted=b=='omit_passage'; src=(w if is_omitted else p)['branches']['historical' if is_omitted else b]; frames=src['frames']; require([f['id'] for f in frames]==ids, 'clock: '+b)
        copied=json.loads(gzip.decompress(base64.b64decode(v['frames_z'])))
        for f,ref in zip(copied,frames,strict=True):
            require(all(f[k]==ref[k] for k in ('id','activation','active','hilbert','reading','operations')), 'frame values: '+b+' / '+f['id'])
        full=lossless(withheld if is_omitted else principal,src,N); rows=np.asarray(v['rows']); require(rows.shape==(T,) and rows.min()>=0 and rows.max()<B, 'display rows')
        disp=bank_decoded[rows]; err=float(np.max(np.abs(disp-full))); require(abs(err-scale['decoded_max_abs_error'][b])<1e-9,'display error: '+b)
        observed=read(browser/('render-data-'+b+'.json')); require(observed['id']==TARGET and observed['branch']==b, 'browser sample clock')
        require(np.array_equal(observed['values'],disp[j]) and observed['activation']==frames[j]['activation'] and observed['hilbert']==frames[j]['hilbert'] and observed['reading']==frames[j]['reading'],'browser/live numbers: '+b)
        errors[b]=err; live[b]=float(np.max(np.abs(observed['values']-full[j])))
        submitted[b]=[f['id'] for f in frames if any(op['kind']=='classical_port_observe' for op in f['operations'])]; grid_rows[b]=full
        if b in ('historical','omit_passage'): primaries[b]=np.array([f['activation'] for f in frames])
    sources=p['sources']; write_ids=submitted['historical']; require(len(write_ids)==len(set(write_ids)),'duplicate writes'); require(submitted['omit_passage']==[i for i in write_ids if i!=TARGET], 'more than one passage withheld')
    require(all(sources[i]['kind']=='wikipedia_passage' and sources[i]['admission']['eligible'] for i in write_ids), 'non-evidence written')
    full=grid_rows['historical']; ctl=grid_rows['omit_passage']; a=primaries['historical']; b=primaries['omit_passage']
    require(np.array_equal(full[:j],ctl[:j]) and np.array_equal(a[:j],b[:j]),'intervention leaked backward')
    def peak(x,y): return float(np.max(np.abs(x-y)))
    def normalized(x): return x/np.max(x)
    shape_delta=peak(normalized(full[j]),normalized(ctl[j])); int_delta=peak(full[j],ctl[j]); ext_delta=peak(a[j],b[j]); require(min(shape_delta,int_delta,ext_delta)>1e-9, 'only global scale/no effect')
    im=np.array(Image.open(browser/'volume.png').convert('RGB')).astype('i2'); other=np.array(Image.open(browser/'withheld.png').convert('RGB')).astype('i2'); reset=np.array(Image.open(browser/'reset.png').convert('RGB')); require(np.array_equal(im,reset),'same camera, different reset')
    pixels=np.abs(im-other).max(2); require(pixels.max()>3,'no fixed-camera field pixels differ')
    return {'status':'PASS','html_sha256':sha(body),'model_sha256':view['lineage']['model_sha256'],'counterfactual_sha256':view['lineage']['withheld_model_sha256'],'checked_display_frames':len(errors)*T,'checked_interior_samples':len(errors)*T*N,'lossless_model_samples_per_frame':N,'max_abs_display_error_by_branch':errors,'opening_live_browser_max_abs_error_by_branch':live,'write_counts':{k:len(v) for k,v in submitted.items()},'primary_write_roles':dict(Counter(sources[k]['role'] for k in write_ids)),'positive_source':{'id':TARGET,'date':view['timeline'][j]['date'],'prior_identical_frames':j,'interior_peak_abs_delta':int_delta,'exterior_peak_abs_delta':ext_delta,'peak_normalized_shape_delta':shape_delta,'opening_density_quantiles_0_10_50_90_100':np.quantile(full[j],[0,.1,.5,.9,1]).tolist(),'canvas_dimensions_wh':[im.shape[1],im.shape[0]],'different_rgb_pixels':int((pixels>0).sum()),'rgb_pixels_differing_by_at_least_3_levels':int((pixels>=3).sum()),'identical_camera_reset':True},'browser_checks':len(bchecks['checks']),'browser':bchecks['chrome'],'interpretation':'Engineering and rendering check on this finite simulation. Densities and activations are in model units. Neither agreement nor a pixel count validates historical belief or the semantic-to-physical map.'}


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__);parser.add_argument('--html',type=Path,default=HERE/'replay.html');parser.add_argument('--model',type=Path,default=HERE/'model.json');parser.add_argument('--withheld-model',type=Path,required=True);parser.add_argument('--browser',type=Path,required=True);args=parser.parse_args()
    print(json.dumps(verify(args.html,args.model,args.withheld_model,args.browser),indent=2,allow_nan=False))
