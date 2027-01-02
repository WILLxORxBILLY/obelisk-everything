"""Writes DATA.md, the dictionary of every data file, and MANIFEST.tsv, every file of the atlas with its size and its checksum. Own code, Python 3
standard library. The dictionary takes its words from tools/data_notes.json and its counts from the files; a field without words is an error.
usage: python3 tools/manifest.py [--check]      (run it last: a change in any file makes the manifest old)"""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

LATE = {'MANIFEST.tsv', 'CHECKS.log', os.path.join('data', 'checks.js')}     # written by this script, or by the checks after it


def kind(v):
    if isinstance(v, dict):
        return 'map, %s' % count(len(v), 'entry', 'entries')
    if isinstance(v, list):
        return 'list, %s' % count(len(v), 'entry', 'entries')
    return {'str': 'text', 'int': 'whole number', 'float': 'number', 'bool': 'yes or no', 'NoneType': 'empty'}[type(v).__name__]


def count(n, one, many):
    return '%s %s' % (format(n, ','), one if n == 1 else many)


def dictionary():
    N = jload(os.path.join(HERE, 'data_notes.json'))
    have = sorted(os.listdir(os.path.join(ATLAS, 'data')))
    missing, extra = sorted(set(have) - set(N['files'])), sorted(set(N['files']) - set(have))
    assert not missing and not extra, 'files without words: %s; words without a file: %s' % (missing, extra)
    out = ['# Data dictionary', '', 'Written by `tools/manifest.py`; the words are in `tools/data_notes.json`. ' + N['intro'], '']
    for f in N['order']:
        n = N['files'][f]
        out += ['## `data/%s`' % f, '', n['what'], '', '- **Made by:** ' + n['by'], '- **From:** ' + n['from']]
        if f.endswith('.js'):
            d = read_js(f)
            out.append('- **On a page:** `window.ATLAS.%s`' % n['key'])
            rows = {'(each entry)': d[0]} if isinstance(d, list) else d
            if isinstance(d, list):
                out.append('- **Shape:** list, %s' % count(len(d), 'entry', 'entries'))
                rows = {k: v for k, v in d[0].items()}
            want, got = set(n['fields']), set(rows)
            opt = {k for k in want if n['fields'][k].startswith('(not in every entry)')}
            assert got <= want and want - got <= opt, '%s: fields without words %s, words without a field %s' % (f, sorted(got - want), sorted(want - got - opt))
            out += ['', '| Field | Shape | Meaning |', '|---|---|---|'] + ['| `%s` | %s | %s |' % (k, kind(rows[k]) if k in rows and os.path.join('data', f) not in LATE else '', n['fields'][k]) for k in n['fields']]
        else:
            if n.get('columns'):
                head = read(os.path.join(ATLAS, 'data', f)).split('\n', 1)[0].split('\t')
                out += ['', '| Column | Meaning |', '|---|---|'] + ['| %s | %s |' % (k, v) for k, v in n['columns'].items()]
        out.append('')
    return '\n'.join(out).rstrip() + '\n'


def manifest():
    rows = []
    for d, _, fs in os.walk(ATLAS):
        if '__pycache__' in d:
            continue
        for f in fs:
            p = os.path.join(d, f)
            r = os.path.relpath(p, ATLAS)
            if r not in LATE:
                rows.append((r, os.path.getsize(p), sha256(p)))
    return 'path\tbytes\tsha256\n' + ''.join('%s\t%d\t%s\n' % r for r in sorted(rows))


def main():
    D, M = os.path.join(ATLAS, 'DATA.md'), os.path.join(ATLAS, 'MANIFEST.tsv')
    if '--check' in sys.argv:
        bad = [n for n, p, t in (('DATA.md', D, dictionary()), ('MANIFEST.tsv', M, manifest())) if not os.path.exists(p) or read(p) != t]
        sys.exit('not up to date: ' + ', '.join(bad) if bad else 0)
    words = dictionary()                                      # first the words: if a field has none, the old file stays
    open(D, 'w', encoding='utf8').write(words)
    t = manifest()
    open(M, 'w', encoding='utf8').write(t)
    print('dictionary: %d files; manifest: %d files, %.1f MB' % (len(os.listdir(os.path.join(ATLAS, 'data'))), t.count('\n') - 1, sum(int(l.split('\t')[1]) for l in t.splitlines()[1:]) / 1e6))


if __name__ == '__main__':
    main()
