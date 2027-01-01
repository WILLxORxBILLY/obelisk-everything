"""KaTeX for the atlas, as files that work from file://: the script, and its style sheet with the needed fonts inside as data URIs.
usage: python3 tools/vendor_katex.py NODE_DIR"""
import base64, json, os, re, shutil, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
K = os.path.join(sys.argv[1], 'node_modules', 'katex')
KEEP = ['Main-Regular', 'Main-Bold', 'Main-Italic', 'Math-Italic', 'AMS-Regular', 'Size1-Regular', 'Size2-Regular', 'Size3-Regular', 'Size4-Regular', 'Caligraphic-Regular', 'Typewriter-Regular', 'SansSerif-Regular']
css = read(os.path.join(K, 'dist', 'katex.min.css'))
def face(m):
    f = re.search(r'url\(fonts/KaTeX_([\w-]+)\.woff2\)', m.group(0))
    if not f or f.group(1) not in KEEP:
        return ''
    b = base64.b64encode(open(os.path.join(K, 'dist', 'fonts', 'KaTeX_%s.woff2' % f.group(1)), 'rb').read()).decode()
    return re.sub(r'src:[^}]+', 'src:url(data:font/woff2;base64,%s) format("woff2")' % b, m.group(0))
css = re.sub(r'@font-face\{[^}]*\}', face, css)
v = json.loads(read(os.path.join(K, 'package.json')))['version']
open(os.path.join(ATLAS, 'assets', 'katex.css'), 'w').write('/* KaTeX %s (MIT, licence in assets/licences/). Fonts inlined by tools/vendor_katex.py. */\n%s\n.katex{font-size:1.06em}\n.katex-display{margin:.25em 0}.katex-display.fleqn>.katex{padding-left:0}\n' % (v, css))
js = read(os.path.join(K, 'dist', 'katex.min.js'))
open(os.path.join(ATLAS, 'assets', 'katex.js'), 'w').write('/* KaTeX %s (MIT, licence in assets/licences/). */\n%s\n' % (v, js))
os.makedirs(os.path.join(ATLAS, 'assets', 'licences'), exist_ok=True)
shutil.copy(os.path.join(K, 'LICENSE'), os.path.join(ATLAS, 'assets', 'licences', 'KaTeX-MIT.txt'))
for p in ('katex.css', 'katex.js'):
    print(p, os.path.getsize(os.path.join(ATLAS, 'assets', p)))
