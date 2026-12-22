# Give every evidence quote in the write-up checks an id, add them to the evidence index, and write readable views.
import json, glob, os, re, collections
S = '/tmp/claude-0/s/359679107335/scratchpad'
E = json.load(open(S + '/bw/d/evidence.json'))
tot = collections.Counter()
for p in sorted(glob.glob(S + '/bw/d/verify/W*.json')):
    j = json.load(open(p)); key = os.path.basename(p)[:-5]; short = key.split('-')[0]
    out = [f"# Check of the write-up (version 4), section: {j.get('section', key)}\n\nAgent-written, 2026-12-22. One checker tried to refute each statement from the original files. Evidence ids such as `{short}-s01-e1` can be cited: they are in the evidence index.\n"]
    c = collections.Counter(s.get('verdict') for s in j.get('statements', []))
    out.append('Verdicts: ' + ', '.join(f'{k} {v}' for k, v in c.most_common()) + '\n')
    for s in j.get('statements', []):
        n = s.get('n') or (j['statements'].index(s) + 1)
        out.append(f"\n## Statement {n}: {str(s.get('verdict')).upper()}\n\n> {s.get('text', '')}\n\n- Why: {s.get('why', '')}")
        if s.get('better'): out.append(f"- Better wording: {s['better']}")
        for k, ev in enumerate(s.get('evidence') or [], 1):
            if not isinstance(ev, dict) or not ev.get('quote'): continue
            i = f'{short}-s{int(n):02d}-e{k}'
            E[i] = dict(src='second-session check of the write-up', quote=ev.get('quote'), file=ev.get('file'), line=ev.get('line'), date=ev.get('date'), speaker=ev.get('speaker') or '', claim=(s.get('why') or '')[:200], topic='check')
            out.append(f"- Evidence `{i}` ({ev.get('date') or 'no date'}; `{ev.get('file')}` line {ev.get('line')}): \"{ev.get('quote')}\""); tot['evidence'] += 1
        tot[s.get('verdict')] += 1
    out.append('\n# What the section leaves out\n')
    for m, lo in enumerate(j.get('left_out') or [], 1):
        out.append(f"\n## Left out {m}\n\n{lo.get('what', '')}\n")
        for k, ev in enumerate(lo.get('evidence') or [], 1):
            if not isinstance(ev, dict) or not ev.get('quote'): continue
            i = f'{short}-L{m:02d}-e{k}'
            E[i] = dict(src='second-session check of the write-up', quote=ev.get('quote'), file=ev.get('file'), line=ev.get('line'), date=ev.get('date'), speaker=ev.get('speaker') or '', claim=(lo.get('what') or '')[:200], topic='left out')
            out.append(f"- Evidence `{i}` ({ev.get('date') or 'no date'}; `{ev.get('file')}` line {ev.get('line')}): \"{ev.get('quote')}\""); tot['evidence'] += 1
        tot['left_out'] += 1
    if j.get('notes'): out.append(f"\n# What the checker could not check\n\n{j['notes']}\n")
    open(p[:-5] + '.md', 'w', encoding='utf8').write('\n'.join(out))
json.dump(E, open(S + '/bw/d/evidence.json', 'w'), ensure_ascii=False)
print(dict(tot), 'evidence ids now', len(E))
