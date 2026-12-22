# tracker #37: the renderDocument math cases from .github/scripts/test_research.mjs (lines 172-198), run against the
# Python render_math() in simulate_research_check.py. KaTeX cases (html classes, invalid command) cannot be run here.
# Usage: python3 -I selftest_render_math.py
import pathlib, sys
src = (pathlib.Path(__file__).parent / 'simulate_research_check.py').read_text()
ns = {'__name__': 'selftest'}; sys.argv = ['x', '.']
exec(src.split('# ---- inputs')[0], ns)
render_math, RenderError = ns['render_math'], ns['RenderError']
def throws(text, msg):
    try: render_math(text)
    except RenderError as e: return msg in str(e)
    return False
cases = [
    ('price in prose is text', len(render_math('TypeSafe support (108 attempts, $0.002 calculated).')) == 0),
    ('Cost: $12.50. is text', len(render_math('Cost: $12.50.')) == 0),
    ('$0.002$ is one math token', len(render_math('$0.002$')) == 1),
    *[(f'{e!r} throws Unclosed inline math', throws(e, 'Unclosed inline math')) for e in ['$x', '$2 + 2', '$2x', '$2^3', '$2 \\times x']],
    ('$$ unclosed throws Unclosed display math', throws('$$\nx\n', 'Unclosed display math')),
    ('code span, fence and escaped dollar are not math', len(render_math('`$x`\n\n```tex\n$bad\n```\n\n\\$5')) == 0),
    ('inline + display gives 2 tokens', render_math('# Test\n\n$V=L2\\times L3$\n\n$$\nx^2\n$$\n') == ['V=L2\\times L3', 'x^2']),
]
for name, ok in cases: print(('PASS ' if ok else 'FAIL ') + name)
print('not runnable here: KaTeX html classes; "$\\notARealCommand{x}$" rejected by KaTeX')
sys.exit(0 if all(ok for _, ok in cases) else 1)
