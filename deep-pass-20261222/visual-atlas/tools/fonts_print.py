"""Fixed weights of the page fonts, for the PDFs. A browser writes a variable font into a PDF as Type 3, which journals do not take. This cuts the
variable fonts of assets/fonts.css into fixed weights, which go into a PDF as TrueType. Own code. Needs fontTools and brotli. Run once; the output
is committed.
usage: python3 tools/fonts_print.py"""
import base64, io, os, re, sys
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *

WEIGHTS = {'Inter Atlas': (400, 500, 600, 640, 680), 'Mono Atlas': (400, 600)}
out = ['/* Inter (c) The Inter Project Authors, and JetBrains Mono (c) The JetBrains Mono Project Authors, both SIL OFL 1.1; licences in assets/licences/. Fixed weights for the PDFs, cut from assets/fonts.css by tools/fonts_print.py. */']
css = read(os.path.join(ATLAS, 'assets', 'fonts.css'))
for family, data in re.findall(r"font-family:'([^']+)'[^}]*?base64,([A-Za-z0-9+/=]+)", css):
    for w in WEIGHTS[family]:
        f = TTFont(io.BytesIO(base64.b64decode(data)))
        g = instantiateVariableFont(f, {'wght': w}, inplace=False)
        for r in g['name'].names:                                   # a name of its own for each weight, so that a PDF reader does not mix them
            if r.nameID in (1, 4, 6, 16):
                r.string = '%s-%d' % (family.replace(' ', ''), w)
        g['OS/2'].usWeightClass = w
        g.flavor = 'woff2'
        b = io.BytesIO()
        g.save(b)
        out.append("@font-face{font-family:'%s';font-style:normal;font-weight:%d;font-display:block;src:url(data:font/woff2;base64,%s) format('woff2')}" % (family, w, base64.b64encode(b.getvalue()).decode()))
        print(family, w, len(b.getvalue()))
open(os.path.join(ATLAS, 'assets', 'fonts-print.css'), 'w', encoding='utf8').write('\n'.join(out) + '\n')
