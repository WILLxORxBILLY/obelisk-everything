"""Saved replay regression; from repo root: .venv/bin/python -m lab.pluto_reference.test_flyby_parent_replay"""
import gzip
import hashlib
import json
from pathlib import Path
import unittest

from .model_io import load_model


BASE = Path(__file__).resolve().parent
DATA = BASE / 'data'
RUNS = BASE.parents[1] / '.arkenos/runs/pluto-rebuild/engine'
CHILD = 'raw/http/wiki/content-09.json.gz'
PARENT = 'raw/ordinal-parents.json.gz'
RAW = 'was originally considered the [[Planets beyond Neptune|ninth planet]] from the Sun.'
QUOTE = 'was originally considered the ninth planet from the Sun.'
# Curated independent cases, not derived from an upstream eligible/repetition flag.
CASES = (
    ('2015-07-13T23:57:59Z', 671327435, 671326790, 'Pluto was discovered in 1930 and '),
    ('2015-07-14T21:58:00Z', 671465141, 671464961, 'Pluto was discovered in 1930 by [[Clyde Tombaugh]], and '),
    ('2015-07-18T23:38:03Z', 672057755, 672057298, 'Pluto was discovered in 1930 by [[Clyde Tombaugh]], and '),
)
BRANCHES = {'historical': ('source', 0), 'no_drive': ('off', 0), 'semantic_blind': ('blind', 0),
            'alpha_plus_one': ('source', 1), 'plus_one_no_drive': ('off', 1), 'plus_one_blind': ('blind', 1)}
POSITIVE = 'wiki-71593296-lead'
JULY13 = 'wiki-671327435-ordinal'


def require(ok, message):
    if not ok:
        raise AssertionError(message)


def one(items, label):
    matches = list(items)
    require(len(matches) == 1, f'{label}: expected exactly one match, found {len(matches)}')
    return matches[0]


def jsonl(path):
    return [json.loads(line) for line in path.read_bytes().splitlines()]


def sha(b):
    return hashlib.sha256(b).hexdigest()


def revisions(path, receipt):
    payload = gzip.decompress((DATA / path).read_bytes())
    require(receipt['http_status'] == 200 and sha(payload) == receipt['sha256_uncompressed']
            and len(payload) == receipt['bytes'], f'{path}: HTTP receipt mismatch')
    body = json.loads(payload)
    require(body['batchcomplete'], f'{path}: incomplete response')
    page = one((p for p in body['query']['pages'] if (p['title'], p['pageid'], p['ns']) == ('Pluto', 44469, 0)), path)
    return page['revisions']


def verified_span(rev, prefix):
    slot = rev['slots']['main']; text = slot['content']; label = str(rev['revid'])
    require(slot['contentmodel'] == 'wikitext' and hashlib.sha1(text.encode()).hexdigest() == rev['sha1'],
            label + ': raw revision digest or slot mismatch')
    require(text.count(RAW) == 1, label + ': ordinal clause absent or ambiguous')
    start = text.index(RAW)
    # Same sentence, with an explicit grammatical subject; a mention elsewhere on the Pluto page is insufficient.
    require(text[text.rfind('\n', 0, start) + 1:start] == prefix, label + ': clause does not have the expected Pluto subject')
    return start, start + len(RAW)


def source_oracle():
    passages = jsonl(DATA / 'passages.jsonl')
    children = revisions(CHILD, one((r for r in jsonl(DATA / 'raw/http/requests.jsonl')
                                    if 'raw/http/' + r['file'] == CHILD), 'child receipt'))
    parents = revisions(PARENT, json.loads((DATA / 'raw/ordinal-parents.receipt.json').read_bytes()))
    derived = jsonl(DATA / 'flyby_parent_checks.jsonl')
    sample = [p for p in passages if p['page'] == 'Pluto' and p['timestamp'].startswith('2015-07') and p['raw_quote'] == RAW]
    require(sorted(p['timestamp'] for p in sample) == [case[0] for case in CASES], 'first sampled July ordinal must be July 13, then 14 and 18 (UTC)')
    selected = {}
    for date, oldid, parentid, prefix in CASES:
        key = f'wiki-{oldid}-ordinal'
        child = one((r for r in children if r['revid'] == oldid), key + ' child revision')
        require((child['timestamp'], child['parentid']) == (date, parentid), key + ': child timestamp or raw parent link')
        parent = one((r for r in parents if r['revid'] == child['parentid']), key + ' immediate parent')
        require(parent['timestamp'] < date, key + ': parent chronology')
        cspan, pspan = verified_span(child, prefix), verified_span(parent, prefix)
        row = one((p for p in sample if p['oldid'] == oldid and p['quote'] == QUOTE
                   and (p['locator']['start'], p['locator']['end']) == cspan), key + ' passage and locator')
        require((row['id'], row['timestamp'], row['pageid'], row['parentid'], row['source_url']) ==
                (key, date, 44469, parentid, f'https://en.wikipedia.org/w/index.php?oldid={oldid}'), key + ': identity')
        loc = row['locator']; require((loc['fixture'], loc['slot'], loc['revision_sha1'], loc['raw_span_sha256']) ==
                                    (CHILD, 'main', child['sha1'], sha(RAW.encode())), key + ': locator provenance')
        d = one((d for d in derived if d['child_id'] == key), key + ' derived check')
        expected = dict(child_oldid=oldid, parent_oldid=parentid, child_utc=date, parent_utc=parent['timestamp'],
                        child_start=cspan[0], child_end=cspan[1], parent_start=pspan[0], parent_end=pspan[1],
                        parent_fixture=PARENT, identical_raw_quote=RAW, raw_quote_sha256=sha(RAW.encode()),
                        parent_page_sha1=parent['sha1'], parent_page_sha256=sha(parent['slots']['main']['content'].encode()))
        require(all(d[k] == v for k, v in expected.items()), key + ': derived parent record disagrees with raw bodies')
        selected[key] = row
    control = one((p for p in passages if p['id'] == POSITIVE and p['oldid'] == 71593296 and p['page'] == 'Pluto'
                   and p['timestamp'] == '2006-08-24T13:41:22Z' and p['locator']['raw_span_sha256'] ==
                   '2a015f52e9f0b8cccb9acb2475cba6bdf0941aa4f2de7aaa2347b820a2cb1acd'), 'positive control passage')
    return selected, control


def engine_archive(model_hash):
    # Same bytes can be republished by more than one verified engine run. Pick deterministically.
    for result in sorted(RUNS.glob('*/result.json')):
        record = json.loads(result.read_bytes())
        if record['status'] == 'complete' and record['manifest_sha256'] == model_hash:
            return result.parent
    raise AssertionError('no completed engine event archive for this exact principal manifest: ' + model_hash)


def check_sources(model, rows):
    require(model['principal'] == 'historical' and model['withheld'] == [], 'not the principal replay')
    require(set(model['branches']) == set(BRANCHES), 'six named branches required')
    for key, row in rows.items():
        src = model['sources'].get(key, {})
        require(src.get('kind') == 'wikipedia_passage' and all(src.get(k) == row[k] for k in
                ('id', 'quote', 'raw_quote', 'locator', 'timestamp', 'page', 'oldid', 'parentid', 'source_url')),
                key + ': missing or altered readable source record')


def check_branch(name, branch, events, targets, control):
    frames = branch['frames']; mode, alpha = BRANCHES[name]
    require((branch['mode'], branch['alpha']) == (mode, alpha), name + ': mode or alpha differs')
    require(len(events) == len(frames) == 70 and len({f['id'] for f in frames}) == 70, name + ': incomplete or duplicated replay clock')
    displayed, no_writes, observed = set(), [], []; all_writes = 0
    for i, (f, event) in enumerate(zip(frames, events, strict=True)):
        key, date = f['id'], f['date']; label = f'{name} frame {i} {date} {key}'
        require((event['index'], event['frame']) == (i, key), label + ': engine event clock')
        if key in targets or key == control['id']:
            source = control if key == control['id'] else targets[key]
            require(f['source_keys'] == [key] and date == source['timestamp'], label + ': missing display link or wrong date')
            if key in targets:
                displayed.add(key)
        for op in f['operations']:
            kind, keys = op['kind'], op['source_keys']
            require(isinstance(keys, list) and keys, label + ': operation without source keys')
            linked = targets.keys() & set(keys)
            if linked:
                require(kind == 'no_write', f'{label}: {kind} linked to {sorted(linked)}')
                require(linked == {key}, label + ': no_write linked to wrong passage frame')
                no_writes.append(key)
            if kind == 'classical_port_observe':
                all_writes += 1
                require(key not in targets, label + ': observation in ordinal-only frame')
                if control['id'] in keys:
                    require(key == control['id'] and date == control['timestamp'] and op['delta_R_fro'] > 0,
                            label + ': wrong or inert positive control write')
                    observed.append(op['delta_R_fro'])
        require(event['operations'] == f['operations'], label + ': engine event operations differ from portable frame')
    require(displayed == targets.keys(), name + ': missing ordinal frame(s): ' + str(targets.keys() - displayed))
    require(sorted(no_writes) == sorted(targets), name + ': need an explicit no_write per ordinal passage')
    require(len(observed) == (0 if mode == 'off' else 1), name + ': positive control write count')
    return dict(frames=len(frames), visible=len(displayed), ordinal_no_writes=len(no_writes), ordinal_writes=0,
                all_port_writes=all_writes, control_writes=len(observed), control_delta_R_fro=observed or None)


class FlybyParentReplay(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.targets, cls.control = source_oracle()
        path = BASE / 'model.json'; digest = sha(path.read_bytes()); cls.model = load_model(path)
        require(sha(path.read_bytes()) == digest, 'manifest changed during load')
        cls.archive = engine_archive(digest)
        cls.events = {name: jsonl(cls.archive / name / 'events.jsonl') for name in BRANCHES}

    def test_july_13_first_sample_already_in_parent_and_three_passages_retained(self):
        self.assertEqual(min(self.targets.values(), key=lambda p: p['timestamp'])['id'], JULY13)
        check_sources(self.model, self.targets | {POSITIVE: self.control})
        for name in BRANCHES:
            with self.subTest(branch=name):
                result = check_branch(name, self.model['branches'][name], self.events[name], self.targets, self.control)
                print(json.dumps(dict(branch=name, **result)), flush=True)

    def test_reject_missing_july_13_display_record(self):
        copy = self.model | {'sources': {k: v for k, v in self.model['sources'].items() if k != JULY13}}
        with self.assertRaisesRegex(AssertionError, JULY13 + ': missing or altered readable source'):
            check_sources(copy, self.targets)

    def test_reject_july_13_write_even_on_another_date_in_blind_branch(self):
        name = 'semantic_blind'; branch = self.model['branches'][name]; frames = list(branch['frames'])
        index = next(i for i, f in enumerate(frames) if f['id'] == POSITIVE); frame = frames[index]
        write = one((op for op in frame['operations'] if op['kind'] == 'classical_port_observe'), 'actual blind write')
        operations = [*frame['operations'], write | {'source_keys': [JULY13, 'model:blind']}]
        frames[index] = frame | {'operations': operations}
        events = list(self.events[name]); events[index] = events[index] | {'operations': operations}
        with self.assertRaisesRegex(AssertionError, f'{name}.*2006-08-24.*classical_port_observe linked to.*{JULY13}'):
            check_branch(name, branch | {'frames': frames}, events, self.targets, self.control)


if __name__ == '__main__':
    unittest.main(verbosity=2)
