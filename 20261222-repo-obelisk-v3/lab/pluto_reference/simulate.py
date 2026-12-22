"""Replay Pluto's source-coded observations through the supported apex-engine loop.

From the repo root: .venv/bin/python -m lab.pluto_reference.simulate
To withhold one passage use --withhold SOURCE_ID --out NEW_DIRECTORY. No network.
"""
from __future__ import annotations

import os
# Before importing NumPy/SciPy. The documented CLI launches a fresh interpreter.
THREAD_VARS = ('OPENBLAS_NUM_THREADS', 'OMP_NUM_THREADS', 'MKL_NUM_THREADS', 'BLIS_NUM_THREADS',
               'VECLIB_MAXIMUM_THREADS', 'NUMEXPR_NUM_THREADS')
for _name in THREAD_VARS:
    os.environ[_name] = '1'

import argparse
from datetime import datetime, timezone
import json
from pathlib import Path
import platform
import sys
import traceback

import numpy as np
import scipy
from threadpoolctl import threadpool_info, threadpool_limits

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.obelisk_system import ObeliskSystem
from engine.coherent_bridge.smooth_profiles import SmoothCell
from engine.coherent_bridge import state_io
from .field_probes import make_probe_grid, probe_density
from .frozen_input import load_frozen_placement
from .model_inputs import AXIOM, PHASE, load_inputs
from .model_io import MAX_FILE, SCHEMA, json_bytes, load_model, pack_density, put, sha

BASE = Path(__file__).resolve().parent
ROOT = BASE.parents[1]
ARCHIVE = ROOT / '.arkenos/runs/pluto-rebuild/engine'
CFG = dict(resolution=(2,4), window=12, cutoff=(.45,.90), rank_tol=1e-12,
           quadrature=(32,24,56), orders=(12,10,28), roughness_scale='none',
           activation_tol=1e-9, capacity=2., prior_eta=.5, dt=.02, gamma=.10,
           obs_var=.08, y=1., process_noise=None, phases=PHASE, seed=None)
BRANCHES = {'historical':(0.,'source'), 'no_drive':(0.,'off'), 'semantic_blind':(0.,'blind'),
            'alpha_plus_one':(1.,'source'), 'plus_one_no_drive':(1.,'off'), 'plus_one_blind':(1.,'blind')}
PROV = 'Pluto experiment pre-data declaration, NOT an empirical coordinate of the proposition. Principal α=0 (p=0); separate fixed sensitivity α=+1 (p=q). Never fitted, calibrated, or selected.'
EFFECT_FLOOR = 1e-9


def plain(x):
    if isinstance(x, np.ndarray):
        return x.tolist()
    if isinstance(x, np.generic):
        return x.item()
    if isinstance(x, dict):
        return {k:plain(v) for k,v in x.items()}
    if isinstance(x, (list,tuple)):
        return [plain(v) for v in x]
    return x


def emit(path, data):
    put(path, json_bytes(plain(data)))


def append(path, obj):
    with path.open('ab') as f:
        f.write(json_bytes(plain(obj))); f.flush()


def utc():
    return datetime.now(timezone.utc).isoformat()


def digest(path):
    return sha(Path(path).read_bytes())


def make_system(fit, alpha):
    if alpha not in (0., 1.):
        raise ValueError('this replay has only the two predeclared finite references')
    cells = [SmoothCell(c['a'], c['b'], c['theta']) for c in fit['cells']]
    ref = ApexReference(alpha, PROV, **{k:CFG[k] for k in ('resolution','cutoff','window','quadrature','rank_tol')})
    s = ObeliskSystem(AXIOM, cells, reference=ref, placement_source='learned',
                      excitation_capacity=CFG['capacity'], **{k:CFG[k] for k in ('orders','roughness_scale','activation_tol')})
    if s.apex is None or s.n_interior <= 0 or s.rank != s.n_cells:
        raise ValueError('missing resolved interior or deficient learned cell rank')
    return s


def prepare(s):
    # On the cell span ONLY: this does not commute with H_A in general. A mixed initial
    # condition is essential: |Q m|² would wrongly paint the whole preparatory field black.
    s.set_density_state(s.P_c / s.rank, eta=CFG['prior_eta'])


def evolve(s):
    s.evolve(CFG['dt'], H=None, gamma=CFG['gamma'], process_noise=None)


def hilbert(s):
    if s.eta == 0:
        return None
    r = s.rho
    return [float(2*r[0,1].real),float(-2*r[0,1].imag),float((r[0,0]-r[1,1]).real)]


def no_write(keys, reason, category):
    return dict(kind='no_write', category=category, source_keys=list(keys), reason=reason)


def condition(s, weights, phase, keys, mode):
    """Apply one observation; gate by the EXTERIOR effect before assembling the native port.

    A driven active footprint can affect the coupled posterior globally; that is not a
    source addressed at a silent cell. Zero R-037 address activity must prevent a write
    even when its overlapping native footprint is lit. No gain, hash or phase is fitted.
    """
    w = np.asarray(weights, dtype=float)
    if (w.shape != (s.n_cells,) or not np.isfinite(w).all() or np.any(w<0)
            or not np.isclose(w.sum(), 1., rtol=0, atol=1e-10)):
        raise ValueError('expected one frozen nonnegative unit-sum lexical route')
    if mode == 'blind':
        w = np.full(s.n_cells, 1/s.n_cells); phase = 0.
    elif mode != 'source':
        raise ValueError('unsupported observation mode')
    a = s.activation()
    kept = (w > 0) & a['active']
    info = dict(route_weights=w.tolist(), active_before=a['active'].tolist(),
                addressed=np.flatnonzero(kept).tolist(), silent=np.flatnonzero((w > 0) & ~a['active']).tolist(),
                phase_radians=phase, observation_target=CFG['y'], observation_variance=CFG['obs_var'])
    if not kept.any():
        return no_write(keys, 'No routed R-037 cell is active.', 'silent_address') | info
    port = sum(w[j] * s.native_port(j) for j in np.flatnonzero(kept))
    port /= np.linalg.norm(port)
    # Instrument row is recorded separately from the source-derived category and the
    # applied phase. Read the state-dependent Kalman gain without replacing the engine update.
    g = np.exp(1j*phase)*port
    h = np.r_[g.real,g.imag]/np.sqrt(2.)
    pred = s.predict_classical_port_reading(port, CFG['obs_var'], phase=phase)
    gain = (s.P_cl @ h)/pred['predictive_var']
    before = s.R.copy()
    result = s.classical_port_observe(port, CFG['y'], CFG['obs_var'], phase=phase)
    if not np.allclose(result['y_pred'],pred['y_pred'],rtol=0,atol=2e-12):
        raise AssertionError('recorded/predicted observation mismatch')
    return dict(kind='classical_port_observe', source_keys=keys, reason='Condition through active native footprints.',
                gain_norm=float(np.linalg.norm(gain)), delta_R_fro=float(np.linalg.norm(s.R-before)),
                **info, **result)


def apply_row(s, row, mode, withheld):
    source = row['source']; route = row['route']; keys = [source]
    if route is None:
        return no_write(keys,'No inspected semantic event at this activity-only checkpoint.', 'no_event_sampled')
    if not route['write']:
        return no_write(keys, route['reason'], route['category']) | {'source_role':route['role']}
    if source in withheld:
        return no_write(keys + ['model:withhold'],'Counterfactual: this source is withheld.', 'withheld')
    if mode == 'off':
        return no_write(keys + ['model:off'], 'No-drive control; no observation.', 'drive_off')
    effective = 'model:blind' if mode == 'blind' else 'model:channel'
    return condition(s, route['routing']['weights'], PHASE[route['role']], keys + [effective], mode) | {
        'source_role':route['role'], 'mode':mode}


def read_frame(s, grid, Q, header, ops):
    density = probe_density(Q, s.R)
    # Actual engine API on fixed independent witness sites at every checkpoint (including prior),
    # not just an accounting call. This catches stale/sign-rotated bases and mean-only shortcuts.
    direct = s.query_interior_field(grid.xyz[::173])['intensity']
    err = float(np.max(np.abs(density[::173]-direct)))
    if not np.allclose(density[::173], direct, rtol=2e-11, atol=2e-12):
        raise AssertionError('cached density disagrees with native interior query')
    exterior = s.query_exterior_cells()
    full = s.readout(); f = full['L3_factors']; non = full['non_cell']
    if not np.isclose(exterior['cell_intensities'].sum()+non['intensity'],s.eta,rtol=1e-11,atol=1e-12):
        raise AssertionError('exterior/non-cell budget does not sum to excitation')
    active = s.eta > 0.
    reading = dict(eta=s.eta,L1=full['L1']['value'],L2=full['L2']['value'],L3=full['L3']['value'],D=full['D']['value'],
                   motion=f['motion'] if active else None, purity=f['purity'] if active else None,
                   connectivity=f['connectivity'] if active else None, non_cell_intensity=non['intensity'],
                   non_cell_fraction=non['fraction'], singular_coefficient_sq=full['A']['engaged']['singular_coefficient_sq'],
                   pairing_leakage=full['pairing']['leakage'], Q_capacity=CFG['capacity'])
    return (dict(header, operations=ops, density=density, activation=exterior['cell_intensities'].tolist(),
                 active=exterior['active'].tolist(), hilbert=hilbert(s), reading=reading),
            full, exterior['native_return'], err)


def header(row):
    return {k:row[k] for k in ('id','date','period','source_keys','label','segment','gap_days','reset')}


def step(s, row, mode, withheld):
    ops = []
    if row['reset']:
        prepare(s)
        ops.append(dict(kind='prepare', source_keys=['model:prior','model:clock'],
                        reason='Fresh stipulated prior; no evolution across unobserved interval.'))
    if row['evolve']:
        evolve(s)
        ops.append(dict(kind='evolve', source_keys=['model:clock','model:apex'], dt=CFG['dt'], gamma=CFG['gamma'],
                        reason='Endogenous H_A evolution for one ordinal tick, not calendar elapsed time.'))
    ops.append(apply_row(s,row,mode,withheld))
    return ops


def run_branch(name, fit, rows, grid, run, portable, withheld):
    alpha, mode = BRANCHES[name]
    bdir = run/name; bdir.mkdir(); (bdir/'states').mkdir()
    s = make_system(fit,alpha); prepare(s); Q = grid.basis(s)
    construction = s.state_dict()['construction']
    emit(bdir/'construction.json', {'engine_construction':construction,'excitation_capacity':s.excitation_capacity,
         'running_H':'H_A; default from constructor/evolve(H=None)', 'reduction':s.apex.reduction,
         'probe_basis_sha256':sha(Q.astype('<f8').tobytes()),'fit_sha256':fit['fit_sha256']})
    np.savez_compressed(bdir/'operators.npz', Q=Q, H=s.L, effects=s.effects, P_cell=s.P_c, Pi=s.Pi)
    events = bdir/'events.jsonl'; frames=[]; maxerr=0.; signatures=[]
    initial = dict(id='prior',date=None,period='model preparation',source_keys=['model:prior'],label='Stipulated initial mixture',
                   segment=0,gap_days=None,reset=True)
    for i, row in enumerate([None]+rows):
        if row is None:
            info=initial; ops=[dict(kind='prepare',source_keys=['model:prior'],reason='Phase-free non-rest model preparation; no observed state.')]
        else:
            info=header(row); ops=step(s,row,mode,withheld)
        frame, full, native_return, err = read_frame(s,grid,Q,info,ops)
        state = bdir/'states'/f'{i:04}.npz'
        np.savez_compressed(state, mean=s.mean, P_cl=s.P_cl, R=s.R, native_return=native_return, density=frame['density'])
        signatures.append(sha(np.asarray(frame['density'],dtype='<f8').tobytes()))
        append(events,dict(index=i,frame=frame['id'],state=state.relative_to(bdir).as_posix(),state_sha256=digest(state),
                           operations=ops,engine_readout=full,density_oracle_abs_error=err))
        maxerr=max(maxerr,err); frames.append(frame)
    audit=s.construction_audit(require_apex=True, require_learned_placement=True)
    if mode == 'off':
        if audit['valid_obelisk_run'] or audit['classical_port_reads'] or len(audit['missing'])!=1 or 'assimilated' not in audit['missing'][0]:
            raise AssertionError('no-drive audit should lack assimilation ONLY')
    elif not audit['valid_obelisk_run']:
        raise AssertionError('driven construction audit failed: '+str(audit['missing']))
    shards=pack_density(name,frames,portable)
    emit(bdir/'audit.json',audit)
    return dict(frames=frames,mode=mode,alpha=alpha,audit=audit,density_shards=shards,
                max_native_density_oracle_error=maxerr,representation=s.apex.reduction), signatures


def checkpoint(bdir, index):
    info = json.loads((bdir/'construction.json').read_bytes())
    with np.load(bdir/'states'/f'{index:04}.npz',allow_pickle=False) as state:
        m=state['mean']; p=state['P_cl']
    d = dict(format=state_io.FORMAT,kind='ObeliskSystem',construction=info['engine_construction'],
             mean={'re':m.real.tolist(),'im':m.imag.tolist()},P_cl=p.tolist())
    s=ObeliskSystem.from_state_dict(d)
    # Current engine state_io omits this declaration. Restore it explicitly, as recorded;
    # the default H on rebuild is H_A, which is the only running H in this experiment.
    s.excitation_capacity=info['excitation_capacity']
    return s


def compare(a,b):
    if [f['id'] for f in a] != [f['id'] for f in b]:
        raise ValueError('incomparable frame clocks')
    res={}
    for name in ('density','activation','hilbert','D','L2','L3','non_cell_fraction'):
        def vals(f):
            return f[name] if name in f else f['reading'][name]
        A=np.asarray([vals(f) for f in a]); B=np.asarray([vals(f) for f in b]); diff=np.abs(A-B)
        i=np.unravel_index(int(diff.argmax()),diff.shape)[0]
        res[name]={'max_abs':float(diff.max()),'rms':float(np.sqrt(np.mean(diff**2))),'peak_frame':a[i]['id'],
                   'above_numeric_floor':bool(diff.max()>EFFECT_FLOOR)}
    return res


def build(run, portable, fit, sources, rows, coverage, withheld):
    grid=make_probe_grid()
    model=dict(schema=SCHEMA, axiom=AXIOM, principal='historical', cells=fit['cells'],
               probes={**grid.metadata(),'xyz':grid.xyz.tolist()}, branches={}, sources=sources, coverage=coverage,
               projection={'axes':['2 Re ρ₀₁','−2 Im ρ₀₁','ρ₀₀−ρ₁₁'], 'cell_ids':[c['id'] for c in fit['cells'][:2]],
                           'domain':[-1,1], 'scale':'Normalize by whole excitation η, not the two-site trace. Same three observables in all branches; null when η=0.'},
               fit_sha256=fit['fit_sha256'],configuration=CFG,conditional_reference=PROV,withheld=sorted(withheld))
    signatures={}
    for name in BRANCHES:
        print('START',name,flush=True); append(run/'stages.jsonl',dict(time=utc(),stage='start',branch=name))
        model['branches'][name], signatures[name]=run_branch(name,fit,rows,grid,run,portable,withheld)
        print('FINISHED',name,flush=True); append(run/'stages.jsonl',dict(time=utc(),stage='finished',branch=name))
    manifest=portable/'model.json'; emit(manifest,model)
    if manifest.stat().st_size > MAX_FILE:
        raise ValueError('manifest exceeds repository limit')
    expanded=load_model(manifest); result={}
    for name, branch in expanded['branches'].items():
        if [sha(np.asarray(f['density'],dtype='<f8').tobytes()) for f in branch['frames']] != signatures[name]:
            raise AssertionError('field round-trip changed rows or bytes: '+name)
        # Use arrays during analysis rather than retaining six sets of individual Python floats.
        for f in branch['frames']: f['density']=np.asarray(f['density'])
    for a,b in [('historical','semantic_blind'),('historical','no_drive'),('alpha_plus_one','plus_one_blind'),
                ('alpha_plus_one','plus_one_no_drive'),('historical','alpha_plus_one'),
                ('no_drive','plus_one_no_drive'),('semantic_blind','plus_one_blind')]:
        result[a+' vs '+b]=compare(expanded['branches'][a]['frames'],expanded['branches'][b]['frames'])
    return dict(frames=len(rows)+1,grid_points=len(grid.xyz),coverage=coverage,verified_full_precision_rows=sum(map(len,signatures.values())),
                write_source_ids=[r['source'] for r in rows if r['route'] and r['route']['write'] and r['source'] not in withheld],
                contrasts=result, effect_floor=EFFECT_FLOOR, no_empirical_alpha=True)


def lineage():
    files=[BASE / p for p in ('simulate.py','model_inputs.py','model_io.py','field_probes.py','frozen_input.py','placement.py','placement.json',
           'data/passages.jsonl','data/activity.csv','data/trends.json','data/calibration/manifest.json','data/calibration/lines.jsonl')]
    files += [Path(m.__file__).resolve() for k,m in sys.modules.items() if k.startswith('engine.') and getattr(m,'__file__',None)]
    return {p.relative_to(ROOT).as_posix():digest(p) for p in sorted(set(files))}


def publish(run, out):
    src=run/'portable'; manifest=src/'model.json'; result=json.loads((run/'result.json').read_bytes())
    if digest(manifest)!=result['manifest_sha256']:
        raise ValueError('recorded manifest mismatch')
    model=json.loads(manifest.read_bytes())
    for b in model['branches'].values():
        for shard in b['density_shards']:
            file=shard['file']; payload=(src/file).read_bytes()
            if sha(payload)!=shard['sha256']:
                raise ValueError('corrupt recorded shard: '+file)
            if not (out/file).is_file() or digest(out/file)!=shard['sha256']:
                put(out/file,payload)
    put(out/'model.json',manifest.read_bytes())   # last: never publish a manifest before its shards


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out',type=Path,default=BASE,help='portable asset directory')
    parser.add_argument('--record',type=Path,default=ARCHIVE,help='immutable content-keyed run archive')
    parser.add_argument('--withhold',action='append',default=[],help='admitted passage ID to suppress; keep all timestamps')
    args=parser.parse_args(); out=args.out.resolve(); withheld=set(args.withhold)
    if withheld and out==BASE:
        parser.error('withholding requires a separate --out; never replace the principal product')
    frozen_fit, input_receipt = load_frozen_placement()
    fit,sources,rows,coverage=load_inputs(BASE,frozen_fit=frozen_fit)
    admitted={r['source'] for r in rows if r['route'] and r['route']['write']}
    if not admitted or withheld-admitted:
        raise ValueError('no admitted/routed observations or invalid withholding id: '+str(withheld-admitted))
    record=dict(format='pluto-engine-run/1',config=CFG,branch_order=BRANCHES,fit_sha256=fit['fit_sha256'],lineage=lineage(),
                frozen_input_manifest=input_receipt,
                withheld=sorted(withheld),platform=platform.platform(),python=platform.python_version(),numpy=np.__version__,scipy=scipy.__version__,
                thread_env={n:os.environ[n] for n in THREAD_VARS},seed=None,n_predictions=0,
                command='python -m lab.pluto_reference.simulate', stopping='six fixed branches, one finite sparse replay; no outcome-selected branch')
    key=sha(json_bytes(record))[:16]; run=args.record.resolve()/key
    if (run/'result.json').is_file():
        publish(run,out); print('REUSED verified record',run); return
    if run.exists():
        raise RuntimeError(f'Incomplete prior run at {run}; preserve it and supply a new --record directory.')
    run.mkdir(parents=True); emit(run/'config.json',record); portable=run/'portable'; portable.mkdir()
    try:
        with threadpool_limits(limits=1):
            pools=threadpool_info(); emit(run/'resources.json',{'started':utc(),'thread_env':record['thread_env'],'reported_pools':pools,
                 'numpy_blas':getattr(np.__config__,'CONFIG',{}).get('Build Dependencies',{}).get('blas',{}),
                 'note':'For macOS Accelerate, VECLIB_MAXIMUM_THREADS=1 set before import; no independent runtime pool telemetry promised.'})
            if any(x.get('num_threads',1)>1 for x in pools): raise RuntimeError('BLAS thread bound not honored')
            metrics=build(run,portable,fit,sources,rows,coverage,withheld)
        emit(run/'metrics.json',metrics); emit(run/'result.json',dict(status='complete',finished=utc(),manifest_sha256=digest(portable/'model.json')))
        publish(run,out); print('VERIFIED',run,flush=True)
    except BaseException:
        append(run/'stages.jsonl',dict(time=utc(),stage='failed',error=traceback.format_exc())); raise


if __name__=='__main__':
    main()
