"""Downstream only: compare sealed role streams on a shared native ordinal clock."""
import argparse
import hashlib
import json
from pathlib import Path
import platform
import re

from lab.pluto_blind_reading.readers.native import NativeStream, PHASE, sim
from lab.pluto_reference.field_probes import make_probe_grid
from .view import render

np = sim.np
ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
ROLES = {*PHASE, 'other', 'unclear'}
FLOOR = sim.EFFECT_FLOOR
RESERVED = {'reference', 'no_input', 'self_repeat'}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def verify_freeze():
    raw = (HERE/'FREEZE.sha256').read_bytes()
    for line in raw.decode('utf8').splitlines():
        digest, name = line.split('  ', 1)
        if sha((ROOT/name).read_bytes()) != digest:
            raise ValueError(f'frozen file changed: {name}')
    return sha(raw)


def dump(path, data):
    path.write_text(json.dumps(sim.plain(data), ensure_ascii=False, allow_nan=False, indent=2)+'\n', encoding='utf8')


def read_rows(path):
    raw = path.read_bytes()
    rows = [json.loads(line) for line in raw.decode('utf8').splitlines() if line.strip()]
    ids = [r['id'] for r in rows]
    if not ids or not all(isinstance(i,str) and i.strip() for i in ids) or len(set(ids)) != len(ids):
        raise ValueError(f'{path}: IDs must be nonempty, unique strings')
    return rows, sha(raw)


def packet_order(rows):
    groups = {}
    for r in rows:
        if not (isinstance(r['group'], str) and r['group'].strip() and type(r['order']) is int
                and isinstance(r['text'],str) and r['text'].strip() and isinstance(r['context'],str)):
            raise ValueError(f'invalid packet schema at {r["id"]}')
        g = groups.setdefault(r['group'], {})
        if r['order'] in g:
            raise ValueError(f'duplicate ordinal in {r["group"]}')
        g[r['order']] = r
    return [g[k] for g in groups.values() for k in sorted(g)]


def load_stream(path, ids):
    rows, digest = read_rows(path)
    roles = {r['id']: r['role'] for r in rows}
    if set(roles) != ids or any(v not in ROLES for v in roles.values()):
        raise ValueError(f'{path}: IDs must exactly match packet; explicit valid roles required')
    return roles, digest


def trajectory(native, rows, roles, grid, Q):
    frames, density, activation = [], [], []
    prev = None
    for r, role in zip(rows, roles, strict=True):
        reset = prev != r['group']; prev = r['group']
        native.begin(reset)
        op = native.observe(r['id'], r['text'], role)
        head = {k:r[k] for k in ('id','group','order')} | {'reset':reset, 'role':role}
        fr, _, _, err = sim.read_frame(native.system, grid, Q, head, [op])
        density.append(fr.pop('density')); activation.append(fr.pop('activation'))
        sub = native.system.rho[:2,:2]
        frames.append(fr | {'oracle_max_abs':err, 'rho2':np.stack((sub.real,sub.imag),axis=-1).tolist()})
    return frames, {'interior':np.stack(density), 'exterior':np.stack(activation)}


def contrast(rows, ref, arm, ref_roles, arm_roles, votes, name):
    # Distances are coordinate-wise differences of matched observations; never normalize by frame.
    groups = {}; timeline = []
    for j, (r, gold, val) in enumerate(zip(rows, ref_roles, arm_roles, strict=True)):
        x = {k:r[k] for k in ('id','group','order')}
        x.update(reference=gold, arm_role=val, votes=list(votes[j]))
        # Missing consensus has no correct label and no classification mismatch to adjudicate.
        x['different_role_on_consensus'] = None if name=='no_input' or gold is None else gold != val
        x['different_stream_entry'] = gold != val
        g = groups.setdefault(r['group'], dict(first_different_consensus_role=None, first_different_stream_entry=None,
            first_key_disagreement=None, first_interior=None, first_exterior=None, max_interior=0., max_exterior=0.))
        for flag, k in [(gold is None,'first_key_disagreement'),(x['different_stream_entry'],'first_different_stream_entry'),
                        (x['different_role_on_consensus'],'first_different_consensus_role')]:
            if flag and g[k] is None: g[k] = r['id']
        for field in ('interior','exterior'):
            d = np.abs(ref[field][j] - arm[field][j]); idx = int(d.argmax()); peak = float(d[idx])
            x[field] = {'max_abs':peak,'rms':float(np.sqrt(np.mean(d*d))), 'argmax_index':idx,
                        'reference_value':float(ref[field][j,idx]),'arm_value':float(arm[field][j,idx])}
            g['max_'+field] = max(g['max_'+field],peak)
            if peak > FLOOR and g['first_'+field] is None: g['first_'+field] = r['id']
        timeline.append(x)
    return {'groups':groups, 'rows':timeline}


def run(packet, keys, predictions, out):
    freeze = verify_freeze()   # before touching packet, reference or role files
    if not predictions or any(not re.fullmatch(r'[A-Za-z][A-Za-z0-9_-]{0,48}', n) or n in RESERVED for n in predictions):
        raise ValueError('need uniquely named predictions, not reserved names')
    if len(keys)!=2 or keys[0].resolve()==keys[1].resolve(): raise ValueError('supply two separately submitted keys')
    rows, packet_digest = read_rows(packet); rows = packet_order(rows); ids = {r['id'] for r in rows}
    digests = {'packet':packet_digest, 'keys':[], 'predictions':{}}
    ballot=[]
    for path in keys:
        roles, digest = load_stream(path, ids); ballot.append(roles); digests['keys'].append(digest)
    votes=[(ballot[0][r['id']],ballot[1][r['id']]) for r in rows]
    consensus = [a if a==b else None for a,b in votes]
    streams = {'reference':consensus,'self_repeat':consensus.copy(),'no_input':[None]*len(rows)}
    for name,path in predictions.items():
        role, digests['predictions'][name] = load_stream(path, ids); streams[name]=[role[r['id']] for r in rows]
    out.mkdir(parents=True, exist_ok=False)
    meta = {'schema':'blind-pluto-replay/1','freeze_sha256':freeze,'inputs_sha256':digests,'floor':FLOOR,'phase':PHASE,
            'seed':None,'config':sim.CFG,'python':platform.python_version(),'numpy':np.__version__,'scipy':sim.scipy.__version__,
            'threadpools':sim.threadpool_info(), 'reference':'two exact role votes; disagreement -> no write', 'alpha':0}
    dump(out/'config.json',meta)
    grid = make_probe_grid(); native = NativeStream(); Q=grid.basis(native.system)
    dump(out/'coordinates.json', {'interior_xyz':grid.xyz, 'exterior_ids':[c['id'] for c in native.fit['cells']], 'placement':native.fit_ref})
    traces = {}; fields = None; scene = {}; maxima = {}
    for name, roles in streams.items():
        frames, arrays = trajectory(native,rows,roles,grid,Q)
        np.savez_compressed(out/f'{name}.npz', **arrays); dump(out/f'{name}.frames.json',frames)
        if name=='reference': fields=arrays
        else:
            trace = contrast(rows, fields, arrays, consensus, roles, votes, name); traces[name]=trace
            maxima[name] = {f:max(g['max_'+f] for g in trace['groups'].values()) for f in fields}
            if name=='self_repeat' and any(maxima[name].values()): raise AssertionError('nonzero repeated reference run')
        if name!='self_repeat': scene[name]=[{k:fr[k] for k in ('id','order','group','role','hilbert','rho2')} for fr in frames]
        print(f'branch {name}: {len(rows)} frames',flush=True)
    dump(out/'comparison.json',traces)
    render(out/'replay.html',scene)
    summary = {'n_rows':len(rows), 'n_groups':len({r['group'] for r in rows}), 'n_consensus':sum(r is not None for r in consensus),
               'max_abs':maxima,'groups':{n:t['groups'] for n,t in traces.items()}}
    dump(out/'result.json',summary)
    return summary


def main():
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('--packet',type=Path,required=True)
    p.add_argument('--keys',nargs=2,type=Path,required=True); p.add_argument('--stream',action='append',required=True,metavar='NAME=PATH')
    p.add_argument('--out',required=True,type=Path); a=p.parse_args(); pred={}
    for spec in a.stream:
        name, sep, path = spec.partition('=')
        if not sep or not path or name in pred: p.error('expected unique NAME=PATH')
        pred[name]=Path(path)
    run(a.packet, a.keys, pred, a.out)

if __name__=='__main__': main()
