"""Numerical acceptance checks on saved Pluto states, including a phase-symmetry null.

python -m lab.pluto_reference.model_checks [--run RECORD] [--withheld-run RECORD]
Does not fit anything or publish/change the historical trajectories.
"""
from __future__ import annotations

import argparse
from collections import Counter
import json
from pathlib import Path
import tempfile
from unittest.mock import patch

from . import simulate as sim
from . import placement
from .frozen_input import load_frozen_placement

np = sim.np
ATOL = 1e-9
TARGET = 'wiki-71593296-lead'
REFINE = dict(resolution=(3,5), window=24, quadrature=(48,32,72), orders=(16,12,36))


def require(ok, reason):
    if not ok: raise AssertionError(reason)


def delta(a,b):
    return float(np.max(np.abs(np.asarray(a)-np.asarray(b))))


def stackstate(s, Q):
    ext=s.query_exterior_cells()
    return dict(mean=s.mean.copy(), P_cl=s.P_cl.copy(), R=s.R.copy(),
                density=sim.probe_density(Q,s.R), activation=ext['cell_intensities'],
                native_return=ext['native_return'],hilbert=sim.hilbert(s))


def state_delta(A,B):
    out = {k:delta(A[k],B[k]) for k in A}
    for k in ('density','activation'):
        a,b=A[k],B[k]
        out[k+'_normalized_shape'] = delta(a/max(a),b/max(b)) if max(a)>0 and max(b)>0 else None
    return out


def recorded(run):
    return json.loads((run/'portable/model.json').read_bytes())


def locate(withheld=()):
    expected=sim.digest(sim.BASE/'model.json') if not withheld else None
    pool=[]
    for p in sim.ARCHIVE.glob('*/result.json'):
        c=json.loads((p.parent/'config.json').read_bytes()); e=json.loads(p.read_bytes())
        if sorted(c['withheld'])==sorted(withheld) and (expected is None or e['manifest_sha256']==expected):
            pool.append((e['finished'],p.parent))
    if not pool: raise FileNotFoundError('no applicable completed record: '+str(withheld))
    return max(pool)[1]


def validate_states(run, fit, sources, rows):
    model=sim.load_model(run/'portable/model.json'); learned, receipt = load_frozen_placement()
    require(model['cells']==fit['cells']==learned['cells'],'ordered cells differ from frozen record')
    require(model['axiom']==fit['axiom']==sim.AXIOM and model['conditional_reference']==sim.PROV,'wrong A')
    expected=tuple(r['id'] for r in rows if r['route'] is not None and r['route']['write'])
    write_ids={}; n=0; errors=Counter(); invariants=Counter(); min_r=float('inf'); min_p=float('inf')
    read_max={}; role_counts=Counter(); non_writes=Counter(); actual_ids=set()
    for name,(a,mode) in sim.BRANCHES.items():
        b=model['branches'][name]; fs=b['frames']; audit=b['audit']; bdir=run/name
        require([f['id'] for f in fs]==['prior']+[r['id'] for r in rows],name+' changed frame order')
        require(audit['valid_obelisk_run']==(mode!='off') and audit['uses_apex_dynamics'] and audit['placement_source']=='learned' and
                audit['a_status']['reference_declared']['apex_alpha']==a and audit['n_interior']>0, name+' audit')
        writes=[]; read_max[name]={}
        with np.load(bdir/'operators.npz',allow_pickle=False) as op:
            Q=op['Q']; E=op['effects']; P_cell=op['P_cell']
        events=[json.loads(x) for x in (bdir/'events.jsonl').read_text().splitlines()]; require(len(events)==len(fs),'incomplete event log')
        for i,(f,e) in enumerate(zip(fs,events)):
            require(e['index']==i and e['frame']==f['id'] and e['operations']==f['operations'],'event index mismatch')
            require(all(k in sources for k in f['source_keys']) and all(k in sources for op in f['operations'] for k in op['source_keys']), 'dangling source key')
            if name=='historical' and i:
                for op in f['operations']:
                    if op['kind']=='no_write': non_writes[op['category']]+=1
            for op in f['operations']:
                if op['kind']=='classical_port_observe':
                    key=op['source_keys'][0]; p=sources[key]; writes.append(key)
                    require(p['admission']['eligible'] and not p['repetition']['quote_seen'] and p['annotation']['scope']=='full','unsupported write')
                    require(all(op['active_before'][j] for j in op['addressed']) and op['gain_norm']>0 and op['delta_R_fro']>ATOL,'unrealized/ungated write')
                    if name=='historical': role_counts[p['annotation']['role']]+=1; actual_ids.add(key)
            path=bdir/e['state']; require(sim.digest(path)==e['state_sha256'],'checkpoint digest: '+str(path))
            with np.load(path,allow_pickle=False) as st:
                R=st['R']; m=st['mean']; P=st['P_cl']; d=R.shape[0]; fields=st['density']; n+=1
                min_r=min(min_r,float(np.linalg.eigvalsh(R).min()));min_p=min(min_p,float(np.linalg.eigvalsh(P).min()))
                C=(P[:d,:d]+P[d:,d:]+1j*(P[d:,:d]-P[:d,d:]))*.5
                eta=float(np.trace(R).real); reading=f['reading']; l2=min(eta/sim.CFG['capacity'],1.)
                errors['R_from_moments']=max(errors['R_from_moments'],delta(R,np.outer(m,m.conj())+C))
                # Direct R/E trace contraction and an independent all-sites quadratic form. Never compare bases across α.
                ext=np.einsum('ijk,kj->i',E,R).real
                errors['exterior']=max(errors['exterior'],delta(ext,f['activation']))
                density=np.einsum('pi,ij,pj->p',Q,R,Q.conj(),optimize=True).real
                errors['interior']=max(errors['interior'],delta(density,fields)); require(np.array_equal(fields,f['density']), 'density export changed bits')
                errors['mass']=max(errors['mass'],abs(eta-sum(ext)-reading['non_cell_intensity']),
                                 abs(float(np.trace(P_cell@R).real)-sum(ext)))
                errors['paired_trace']=max(errors['paired_trace'],abs(e['engine_readout']['pairing']['total_trace']-eta))
                rho=R/eta; projection=[2*rho[0,1].real,-2*rho[0,1].imag,(rho[0,0]-rho[1,1]).real]
                errors['hilbert']=max(errors['hilbert'],delta(projection,f['hilbert'])); require(np.linalg.norm(projection)<=1+ATOL, 'projection range')
                l3=1.-reading['motion']*reading['purity']*reading['connectivity']
                for k,val in [('L2',l2),('L3',l3),('D',l2*(1-l3)),('eta',eta)]:
                    errors[k]=max(errors[k],abs(reading[k]-val))
                    read_max[name][k]=max(read_max[name].get(k,0.),reading[k])
                invariants['pairing_leakage']=max(invariants['pairing_leakage'],reading['pairing_leakage'])
                require(eta>0 and np.min(fields)>=0, 'unjustified rest/negative intensity')
        write_ids[name]=writes
        require(tuple(writes)==(() if mode=='off' else expected),'wrong admitted source IDs/order: '+name)
    require(max(errors.values())<ATOL and max(invariants.values())<ATOL and min_r>=-ATOL and min_p>=-ATOL, str((errors,invariants,min_r,min_p)))
    return dict(n_states=n, max_abs_reconstruction_errors=dict(errors), max_invariant_residuals=dict(invariants), min_R_eigenvalue=min_r,
                min_P_cl_eigenvalue=min_p,write_source_ids=write_ids,principal_write_counts_by_role=dict(role_counts),
                principal_nowrites_by_category=dict(non_writes),reading_maxima=read_max, frozen_placement_check=receipt)


def matched_roles(run,fit,sources,rows,grid,out):
    # Calibration passage is a provenance anchor ONLY; never inserted as a historical write.
    cal,_=placement.load_calibration(); p=next(r for r in cal if r['id']=='enwiki:9468956:L120')
    question='wiki-468784369-reported-question'
    require(sim.AXIOM in p['text'] and sim.AXIOM in sources[question]['quote'] and sources[question]['annotation']['role']=='attributed_question','literal fixture missing')
    route=placement.transform(fit,sim.AXIOM,evidence_state='known'); require(route['write'],'no fixed literal route')
    ids=['prior']+[r['id'] for r in rows]; first=next(r for r in rows if r['route'] and r['route']['write'])
    result={'kind':'constructed comparison, not history or held-out generalization', 'words':sim.AXIOM,'source_keys':[p['id'],question],
            'first_admitted':first['id'],'first_route':first['route']['routing']['weights'],'matched_route':route['weights'],'comparisons':{}}
    for b in ('historical','alpha_plus_one'):
        cases={}
        for prep,index in [('circular_prior',0),('after_first_admitted',ids.index(first['id']))]:
            for mode in ('source','blind'):
                s=sim.checkpoint(run/b,index); sim.evolve(s)  # one common clock tick before the candidate read
                m,P=s.mean.copy(),s.P_cl.copy(); Q=grid.basis(s); measured=[]; details=[]
                for role in ('assertion','attributed_question'):
                    s.set_gaussian_state(m,P); op=sim.condition(s,route['weights'],sim.PHASE[role],[p['id'],question],mode)
                    measured.append(stackstate(s,Q)); details.append({'role':role,'phase':op['phase_radians'],'y_pred':op['y_pred'],'gain_norm':op['gain_norm']})
                    np.savez_compressed(out/f'role-{b}-{prep}-{mode}-{role}.npz',**measured[-1])
                diff=state_delta(*measured); cases[prep+'_'+mode]={'delta_inf':diff,'operations':details}
                if mode=='blind' or prep=='circular_prior':
                    require(max(diff[k] for k in ('R','density','activation','hilbert'))<ATOL,'role-blind/symmetric null failed')
                if mode=='blind': require(max(diff.values())<ATOL,'blind response depends on category')
        result['comparisons'][b]=cases
    return result


def continuation(run,rows):
    # Restore the planned positive checkpoint's immediate predecessor and reproduce ALL subsequent native states.
    idx=next(i for i,r in enumerate(rows,1) if r['id']==TARGET)-1; result={}
    frames=recorded(run)['branches']; grid=sim.make_probe_grid()
    for name,(_,mode) in sim.BRANCHES.items():
        bdir=run/name; s=sim.checkpoint(bdir,idx); err=Counter(); count=0
        Q=grid.basis(s)
        for i in range(idx+1,len(rows)+1):
            row=rows[i-1]; ops=sim.step(s,row,mode,set()); count+=1
            f,_,native,_=sim.read_frame(s,grid,Q,sim.header(row),ops); saved=frames[name]['frames'][i]
            require(f['active']==saved['active'] and f['id']==saved['id'],name+' changed activation mask or clock')
            for k in ('activation','hilbert'): err[k]=max(err[k],delta(f[k],saved[k]))
            for k,value in f['reading'].items():
                if value is None or saved['reading'][k] is None:
                    require(value is saved['reading'][k],name+' changed definedness of '+k)
                else: err[k]=max(err[k],abs(value-saved['reading'][k]))
            with np.load(bdir/'states'/f'{i:04}.npz',allow_pickle=False) as st:
                for k,v in [('mean',s.mean),('P_cl',s.P_cl),('R',s.R),('native_return',native),('density',f['density'])]:
                    err[k]=max(err[k],delta(v,st[k]))
        require(max(err.values())<ATOL,name+' continuation mismatch')
        result[name]={'restored_frame_index':idx,'n_reproduced':count,'max_abs_error':dict(err)}
    return result


def geometry_controls(fit,grid):
    s=sim.make_system(fit,0.); Q=grid.basis(s)
    # If cell 0 is dark, its native footprint can still overlap a lit neighbor. Use the
    # normalized component of native port 0 orthogonal to exterior effect 0 as the witness.
    b=s.native_port(0); u=s.cell_port(0); v=b-u*np.vdot(u,b)
    s.set_density_state(np.outer(v,v.conj()),eta=.5); R=s.R.copy();P=s.P_cl.copy();m=s.mean.copy()
    dark=s.activation()['intensities'][0]; lit=float(np.vdot(b,R@b).real)
    op=sim.condition(s,np.eye(s.n_cells)[0],.0,['fixture:dark_address'],'source')
    require(dark<ATOL and lit>ATOL and op.get('category')=='silent_address' and np.array_equal(R,s.R) and np.array_equal(P,s.P_cl) and np.array_equal(m,s.mean),'silent but overlapping address wrote')
    sim.prepare(s); before_m,before_P=s.mean.copy(),s.P_cl.copy(); sim.evolve(s); motion=stackstate(s,Q)
    s.set_gaussian_state(before_m,before_P); s.evolve(sim.CFG['dt'],H=np.zeros_like(s.L),gamma=sim.CFG['gamma']); frozen=stackstate(s,Q)
    dyn=state_delta(motion,frozen); require(dyn['R']>ATOL and dyn['density']>ATOL and dyn['activation']>ATOL,'no native H_A effect vs H=0')
    s.set_pure_state(np.zeros(s.dim)); rest=s.readout(); require(rest['L2']['value']==0 and rest['D']['value']==0 and rest['L3']['value'] is None,'rest contract')
    # Complete the legacy audit except the apex requirement; an axiom label must not qualify.
    legacy=sim.ObeliskSystem(sim.AXIOM,s.cells,orders=sim.CFG['orders'],reference=None,placement_source='learned',excitation_capacity=2.)
    sim.prepare(legacy); sim.evolve(legacy); sim.condition(legacy,np.eye(s.n_cells)[0],0.,['fixture:legacy'],'source')
    legacy.query_interior_field(grid.xyz[:4]);legacy.query_exterior_cells(); legacy.readout()
    audit=legacy.construction_audit(require_apex=True,require_learned_placement=True)
    require(not audit['valid_obelisk_run'] and len(audit['missing'])==1 and 'not installed' in audit['missing'][0], 'legacy falsely qualifies')
    try: sim.ObeliskSystem('',s.cells,orders=sim.CFG['orders'],reference=s.reference,roughness_scale='none')
    except ValueError as exc:
        absent=str(exc)
        require('non-empty apex axiom' in absent,'negative control rejected for the wrong reason: '+absent)
    else: raise AssertionError('empty A falsely accepted')
    return dict(dark_effect_intensity=dark,overlapping_native_intensity=lit, blocked_address=op,
                H_A_vs_H_zero_equal_loss=dyn, deliberate_rest={k:rest[k]['value'] for k in ('L2','L3','D')},
                legacy_missing=audit['missing'],no_A_error=absent)


def refinement(run,fit,rows,grid,out):
    # No refitting and no selection. A second finite approximation, not a continuum oracle.
    coarse=sim.load_model(run/'portable/model.json'); focus=('historical','alpha_plus_one'); variants={}
    for k,b in coarse['branches'].items():
        if k not in focus: b['frames'].clear()
    with patch.dict(sim.CFG,REFINE):
        for name in focus:
            s=sim.make_system(fit,sim.BRANCHES[name][0]);sim.prepare(s); Q=grid.basis(s); fs=[]
            for i,r in enumerate([None]+rows):
                if r is not None:sim.step(s,r,'source',set())
                f,_,_,_=sim.read_frame(s,grid,Q,{'id':'prior' if r is None else r['id']},[]); fs.append(f)
            variants[name]=fs
            np.savez_compressed(out/f'refined-{name}.npz', density=[f['density'] for f in fs], activation=[f['activation'] for f in fs],
                                eta=[f['reading']['eta'] for f in fs], D=[f['reading']['D'] for f in fs])
    comps={'within_alpha0':sim.compare(coarse['branches']['historical']['frames'],variants['historical']),
           'within_alpha1':sim.compare(coarse['branches']['alpha_plus_one']['frames'],variants['alpha_plus_one']),
           'refined_alpha0_vs_alpha1':sim.compare(variants['historical'],variants['alpha_plus_one'])}
    return {'settings':REFINE,'contrasts':comps,'note':'Compare these to the principal finite-space α contrast. Comparable or larger within-branch shifts do not resolve an α magnitude.'}


def withheld_comparison(run,other):
    A=recorded(run); B=recorded(other); require(B['withheld']==[TARGET],'wrong intervention')
    settings_A=json.loads((run/'config.json').read_bytes()); settings_B=json.loads((other/'config.json').read_bytes())
    require({k:v for k,v in settings_A.items() if k!='withheld'}=={k:v for k,v in settings_B.items() if k!='withheld'},
            'single-withheld run must differ ONLY by the withheld ID; regenerate both with the same version')
    counters={}; premax=0.; target=None
    for name in ('historical','alpha_plus_one'):
        fa=A['branches'][name]['frames']; fb=B['branches'][name]['frames']; require([f['id'] for f in fa]==[f['id'] for f in fb],'withholding moved frame clock')
        target=next(i for i,f in enumerate(fa) if f['id']==TARGET)
        next_prop=next(i for i in range(target+1,len(fa)) if any(op['kind']=='evolve' for op in fa[i]['operations']))
        q={}
        for i in range(next_prop+1):
            with np.load(run/name/'states'/f'{i:04}.npz',allow_pickle=False) as a, np.load(other/name/'states'/f'{i:04}.npz',allow_pickle=False) as b:
                def obs(state,f): return {k:state[k] for k in ('mean','R','P_cl','density','native_return')}|{'activation':np.asarray(f['activation']),'hilbert':f['hilbert']}
                d=state_delta(obs(a,fa[i]),obs(b,fb[i]));
                if i<target: premax=max(premax,max(d.values())); continue
                q[fa[i]['id']]=d
        require(premax==0 and any(all(z[k]>ATOL for k in ('density','activation','density_normalized_shape','activation_normalized_shape')) for z in q.values()),
                'withholding did not change both fields and normalized shapes at the same posterior or propagated checkpoint')
        counters[name]=q
    return dict(source_key=TARGET,pre_exposure_max_abs_error=premax,posterior_and_next_propagation=counters, n_pre_frames=target)


def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('--run',type=Path);p.add_argument('--withheld-run',type=Path);p.add_argument('--out',type=Path)
    a=p.parse_args();run=a.run or locate(); other=a.withheld_run or locate([TARGET]); out=a.out or run/'checks'
    if (out/'result.json').exists(): raise ValueError('verified checks already exist; inspect result.json or use a NEW --out for a deliberate independent repeat')
    out.mkdir(parents=True,exist_ok=False);sim.emit(out/'config.json',dict(time=sim.utc(),expected='Exact quiet controls; conditional matched role effect may vanish; refinement is a sensitivity test, not proof of convergence.',
             principal_manifest=sim.digest(run/'portable/model.json'),withheld_manifest=sim.digest(other/'portable/model.json'),
             code_sha256=sim.digest(Path(__file__)),source_file_hashes=sim.lineage(),refinement=REFINE,numeric_floor=ATOL,seed=None))
    fit,sources,rows,_=sim.load_inputs(sim.BASE); grid=sim.make_probe_grid()
    jobs=[('all_states',lambda:validate_states(run,fit,sources,rows)),('matched_roles',lambda:matched_roles(run,fit,sources,rows,grid,out)),
          ('continued_suffix',lambda:continuation(run,rows)),('controls',lambda:geometry_controls(fit,grid)),
          ('refinement',lambda:refinement(run,fit,rows,grid,out)),('single_withheld',lambda:withheld_comparison(run,other))]
    for k,fn in jobs:
        print('CHECK',k,flush=True);sim.append(out/'events.jsonl',{'time':sim.utc(),'start':k});sim.emit(out/(k+'.json'),fn());sim.append(out/'events.jsonl',{'time':sim.utc(),'finished':k})
    sim.emit(out/'result.json',{'status':'passed','checks':[k for k,_ in jobs],'finished':sim.utc()});print('PASSED',out)


if __name__=='__main__': main()
