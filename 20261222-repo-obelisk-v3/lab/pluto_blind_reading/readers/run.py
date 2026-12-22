"""Streaming blind inference. Run as python -m lab.pluto_blind_reading.readers.run."""
import argparse
from collections import Counter
from contextlib import ExitStack
import hashlib
import json
from pathlib import Path
from tempfile import TemporaryDirectory

from .native import NativeStream, sim
from .text import contextual, keyword

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
ARMS = ('keyword', 'context', 'lag')


def verify():
    for line in (HERE/'SHA256SUMS').read_text().splitlines():
        expected, name = line.split('  ',1)
        if hashlib.sha256((ROOT/name).read_bytes()).hexdigest() != expected:
            raise ValueError(f'frozen SHA256 mismatch: {name}')


def unique_keys(pairs):
    d = dict(pairs)
    if len(d) != len(pairs):
        raise ValueError('duplicate JSON key')
    return d


def items(lines):
    seen, groups, current, prev = set(), set(), None, None
    for n,line in enumerate(lines,1):
        row = json.loads(line,object_pairs_hook=unique_keys)
        if not isinstance(row,dict) or set(row) != {'id','group','order','text','context'}:
            raise ValueError(f'line {n}: expected exactly id/group/order/text/context; refuse labels or metadata')
        if any(not isinstance(row[k],str) or not row[k].strip() for k in ('id','group','text')) or not isinstance(row['context'],str) or type(row['order']) is not int:
            raise ValueError(f'line {n}: invalid packet types or empty id/group/text')
        id, group, order = (row[k] for k in ('id','group','order'))
        reset = group != current
        if id in seen or (reset and group in groups) or (not reset and order <= prev):
            raise ValueError(f'line {n}: IDs must be unique, groups contiguous and order strictly increasing')
        current, prev = group, order; seen.add(id); groups.add(group)
        yield row, reset
    if not seen:
        raise ValueError('empty packet')


def predictions(lines):
    stream = NativeStream()
    for row, reset in items(lines):
        id, text, context = (row[k] for k in ('id','text','context'))
        stream.begin(reset)
        prior = stream.readings(text)
        k = keyword(text)
        neutral, rule, _ = contextual(text,context)
        lag, _, boosts = contextual(text,context,prior['phase_predictions'])
        pred = {a:{'id':id, **p} for a,p in zip(ARMS,(k,neutral,lag))}
        op = stream.observe(id,text,lag['role'])
        audit = {**{k:row[k] for k in ('id','group','order')}, 'reset':reset,
                 'timing':'prepare_or_evolve / read_prior / decide / observe',
                 'rule':rule, 'prior':prior, 'eligible_prior_boosts':boosts,
                 'neutral_role':neutral['role'], 'lag_role':lag['role'],
                 'role_changed':neutral['role']!=lag['role'],
                 'confidence_changed':neutral['confidence']!=lag['confidence'], 'postdecision_operation':op}
        yield pred, audit


def dump(obj):
    return json.dumps(obj,ensure_ascii=False,sort_keys=True,allow_nan=False)+'\n'


def run(packet,out):
    verify()
    if out.exists():
        raise FileExistsError(out)
    out.parent.mkdir(parents=True,exist_ok=True)
    with TemporaryDirectory(dir=out.parent,prefix='.blind-readers-') as scratch:
        stage = Path(scratch)/'complete'; stage.mkdir()
        counts = Counter(rows=0,groups=0,role_changed=0,confidence_only_changed=0,native_writes=0)
        changed_ids = []
        digest = hashlib.sha256()
        with ExitStack() as stack:
            files = {a:stack.enter_context((stage/(a+'.jsonl')).open('x',encoding='utf-8')) for a in (*ARMS,'audit')}
            inp = stack.enter_context(packet.open('rb'))
            def feed():
                for raw in inp:
                    digest.update(raw); yield raw.decode('utf-8')
            for pred,audit in predictions(feed()):
                for a in ARMS:
                    files[a].write(dump(pred[a]))
                files['audit'].write(dump(audit))
                counts.update(rows=1, groups=int(audit['reset']), role_changed=int(audit['role_changed']),
                              confidence_only_changed=int(audit['confidence_changed'] and not audit['role_changed']),
                              native_writes=int(audit['postdecision_operation']['kind']=='classical_port_observe'))
                if audit['role_changed']:
                    changed_ids.append(audit['id'])
        summary = {**counts, 'changed_ids':changed_ids, 'arms':list(ARMS), 'packet_sha256':digest.hexdigest(),
                   'freeze_sha256':hashlib.sha256((HERE/'SHA256SUMS').read_bytes()).hexdigest(),
                   'runtime':{'python':sim.platform.python_version(),'numpy':sim.np.__version__,'scipy':sim.scipy.__version__,
                              'libraries':sim.threadpool_info()}}
        (stage/'summary.json').write_text(dump(summary),encoding='utf-8')
        stage.rename(out)
    return counts


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--packet',required=True,type=Path); p.add_argument('--out',required=True,type=Path)
    args=p.parse_args(); print(dump(dict(run(args.packet,args.out))),end='')


if __name__=='__main__':
    main()
