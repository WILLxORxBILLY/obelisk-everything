"""The open problems: what is asked, what is known, and what would settle it. Own code, standard library only. Reads tools/problems_notes.json, looks up every quoted sentence in
RESULTS.md, GAUSSIAN.md and the joint audit, counts the trials of the join, and writes data/problems.js. It stops if a sentence is not where the notes say."""
from common import *

FILES = {'RESULTS.md': os.path.join(ATLAS, 'RESULTS.md'), 'GAUSSIAN.md': os.path.join(ATLAS, 'GAUSSIAN.md'), 'AUDIT.md': os.path.join(AUDIT, 'AUDIT.md')}


def main():
    N, J = jload(os.path.join(HERE, 'problems_notes.json')), read_js('join.js')['cases']
    count = dict(trials=len(J), fits=sum(c['out'] == 'fits' for c in J), clash=sum(c['out'] in ('clash', 'record') for c in J))
    out = []
    for p in N['problems']:
        quotes = []
        for q in p['quotes']:
            hit = [i for i, l in enumerate(read(FILES[q['in']]).splitlines(), 1) if q['words'] in l]
            if not hit:
                raise SystemExit('not in %s: %s' % (q['in'], q['words'][:120]))
            quotes.append(dict(words=q['words'], at='%s:%d' % (os.path.relpath(FILES[q['in']], REPO) if q['in'] == 'AUDIT.md' else 'visual-atlas/' + q['in'], hit[0])))
        out.append({**p, 'known': p['known'].format(**count) if p['id'] == 'join' else p['known'], 'quotes': quotes})
    write_js('problems.js', 'problems', out, 'Open problems: what is asked, what is known, and what would settle it.')
    print('problems: %d, %d quotes' % (len(out), sum(len(p['quotes']) for p in out)))


if __name__ == '__main__':
    main()
