# tracker #37: per-token display-mode flags (True = from a $$ block) for THEORY.md at 21b654b^ and HEAD, in render
# order, for katex_render_check.mjs. Usage: python3 -I display_flags.py <repo root>
import json, pathlib, subprocess, sys
root = sys.argv[1]; here = pathlib.Path(__file__).parent
class DISPLAY(str): pass
src = (here / 'simulate_research_check.py').read_text().split('# ---- inputs')[0]
needle = "math.append('\\n'.join(lines[i + 1:close]))"
assert needle in src
ns = {'__name__': 'flags', 'DISPLAY': DISPLAY}; sys.argv = ['x', root]
exec(src.replace(needle, "math.append(DISPLAY('\\n'.join(lines[i + 1:close])))"), ns)
flags = {'tracker': 'tracker #37'}
for rev in ['21b654b^', 'HEAD']:
    t = subprocess.run(['git', '-C', root, 'show', f'{rev}:theory/THEORY.md'], capture_output=True, check=True).stdout.decode()
    flags[rev] = [isinstance(x, DISPLAY) for x in ns['render_math'](t)]
    print(rev, sum(flags[rev]), 'display of', len(flags[rev]))
(here / 'theory-display-flags.json').write_text(json.dumps(flags) + '\n')
