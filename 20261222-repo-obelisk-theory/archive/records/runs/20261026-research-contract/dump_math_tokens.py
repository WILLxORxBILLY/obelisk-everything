# tracker #37: dump THEORY.md math tokens (render order) at two revisions and diff them. Usage: python3 -I dump_math_tokens.py <repo root>
import difflib, json, pathlib, subprocess, sys
root = sys.argv[1]; here = pathlib.Path(__file__).parent
ns = {'__name__': 'dump'}; sys.argv = ['x', root]
exec((here / 'simulate_research_check.py').read_text().split('# ---- inputs')[0], ns)
out = {}
for rev in ['21b654b^', 'HEAD']:
    text = subprocess.run(['git', '-C', root, 'show', f'{rev}:theory/THEORY.md'], capture_output=True, check=True).stdout.decode()
    toks = ns['render_math'](text); out[rev] = toks
    print(f'{rev}: {len(toks)} tokens, sha256(JSON.stringify) {ns["h"](ns["js_stringify_list"](toks))}')
(here / 'theory-math-tokens.json').write_text(json.dumps({'tracker': '#37', 'source': 'theory/THEORY.md', **out}, indent=1, ensure_ascii=False) + '\n')
sm = difflib.SequenceMatcher(a=out['21b654b^'], b=out['HEAD'], autojunk=False)
for op, a0, a1, b0, b1 in sm.get_opcodes():
    if op == 'equal': continue
    print(f'{op}: before[{a0}:{a1}] {out["21b654b^"][a0:a1]!r}  ->  after[{b0}:{b1}] {out["HEAD"][b0:b1]!r}')
