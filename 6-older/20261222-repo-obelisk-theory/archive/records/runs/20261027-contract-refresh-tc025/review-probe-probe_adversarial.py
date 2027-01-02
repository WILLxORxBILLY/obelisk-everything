# tracker #83 review probe (starscream): adversarial contract/theory edits in a scratch clone at 46c51e6.
# Each case edits the clone, runs the CLI (and, where marked, test_research.mjs), then restores with git checkout.
import hashlib, json, os, subprocess, sys
C = sys.argv[1]; K = '.github/scripts/research_contract.current-edition.json'; T = 'theory/THEORY.md'
F8 = '8. The interior accounted for by expressions'
def sh(*a, **k): return subprocess.run(list(a), cwd=C, capture_output=True, text=True, **k)
def restore(): sh('git', 'checkout', '-q', '--', '.'); sh('git', 'clean', '-fdq', 'theory'); sh('git', 'reset', '-q')
def edit_contract(f):
    d = json.load(open(f'{C}/{K}')); d = f(d) or d
    open(f'{C}/{K}', 'w').write(json.dumps(d, indent=2, ensure_ascii=False) + '\n')
def edit_theory(old, new):
    t = open(f'{C}/{T}', encoding='utf-8').read(); assert t.count(old) == 1, old; open(f'{C}/{T}', 'w', encoding='utf-8').write(t.replace(old, new))
def cli():
    r = sh('node', '.github/scripts/check_research.mjs')
    try: j = json.loads(r.stdout or r.stderr); return j['status'], j['errors'], j.get('pinnedDocuments')
    except Exception: return 'CRASH', [r.stdout[-300:], r.stderr[-300:]], None
def tr():
    r = sh('node', '--test', '.github/scripts/test_research.mjs')
    fails = [l for l in r.stdout.splitlines() if l.startswith('✖')]
    return r.returncode, fails
def case(name, setup, run_tests=False):
    setup(); s = cli(); line = f'## {name}\nCLI {s[0]} {s[1]} pin={s[2]}'
    if run_tests: rc, f = tr(); line += f'\ntest_research exit {rc}, failing: {f}'
    print(line, flush=True); restore()
h = lambda t: hashlib.sha256(t.encode()).hexdigest()
case('control', lambda: None, True)
case('A: tc025Refresh removed', lambda: edit_contract(lambda d: d.pop('tc025Refresh') and None), True)
def reorder(d):
    b = d.pop('tc025Refresh'); out = {}
    for k, v in d.items():
        if k == 'tc023Refresh': out['tc025Refresh'] = b
        out[k] = v
    return out
case('B: tc025Refresh moved before tc023Refresh (key order)', lambda: edit_contract(reorder))
def curkey(d):
    d['tc025Refresh']['sections'] = {'8. The interior accounted for by cells': d['tc025Refresh']['sections'][F8]}
case('C: section 8 keyed by the current heading, not the frozen key', lambda: edit_contract(curkey))
case('D: bindsTheoryText key deleted', lambda: edit_contract(lambda d: d['tc025Refresh'].pop('bindsTheoryText') and None))
case('E: preamble edit of THEORY.md (first line)', lambda: open(f'{C}/{T}', 'a').write(''), False) if False else None
def preamble():
    t = open(f'{C}/{T}', encoding='utf-8').read(); i = t.index('\n## '); open(f'{C}/{T}', 'w', encoding='utf-8').write(t[:i] + ' x' + t[i:])
case('E: one word added to the THEORY.md preamble', preamble)
case('F: section 3 edited (outside TC-025)', lambda: edit_theory('## 3. ', '## 3.  ') if False else None) if False else None
def sec7():
    t = open(f'{C}/{T}', encoding='utf-8').read(); i = t.index('## 7. '); j = t.index('\n', i); open(f'{C}/{T}', 'w', encoding='utf-8').write(t[:j] + '\n\nAn added sentence.' + t[j:])
case('F: one sentence added to section 7 (outside TC-025)', sec7)
def forged_math():
    # add a formula to section 8 and forge BOTH digests in tc025Refresh, leaving theoryMath alone: only the math pin should catch it
    edit_theory('the straight-down cone being the slid cone', 'the straight-down cone ($c$) being the slid cone')
    t = open(f'{C}/{T}', encoding='utf-8').read()
    import re
    sec = {m.group(1): m.group(0).strip() for m in re.finditer(r'^## (.+)\n[\s\S]*?(?=^## |\Z)', t, re.M)}
    def f(d):
        d['tc025Refresh']['theorySha256']['successor'] = h(t); d['tc025Refresh']['sections'][F8] = h(sec['8. The interior accounted for by cells'])
    edit_contract(f)
case('G: formula added AND both digests forged to match (only the math pin left)', forged_math)
def plant(d):
    d['checkedDocuments']['sections'] = {F8: d['tc025Refresh']['sections'][F8]}
case('H: theory digest planted in checkedDocuments', lambda: edit_contract(plant))
def newdoc():
    open(f'{C}/theory/changes/TC-999-planted.md', 'w').write('# planted\n'); sh('git', 'add', 'theory/changes/TC-999-planted.md')
case('I: a new program document under theory/ (staged), contract unchanged', newdoc, True)
def rmlist():
    p = f'{C}/.github/scripts/test_research.mjs'; s = open(p).read(); s2 = s.replace(", 'tc025Refresh']", ']'); assert s != s2; open(p, 'w').write(s2)
case('J: tc025Refresh dropped from the test list only', rmlist, True)
def stray(d):
    d['tc025Refresh']['sections']['not a frozen heading'] = '0' * 64
case('K: tc025Refresh gains a section digest under a heading the frozen contract lacks', lambda: edit_contract(stray))
