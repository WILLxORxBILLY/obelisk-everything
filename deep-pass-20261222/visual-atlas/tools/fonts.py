"""Fonts for the atlas: a subset of Inter (OFL) and JetBrains Mono (OFL) as data URIs for the pages, and a multi-channel distance
field atlas of Inter for the text inside the 3D views. Run once; the outputs are committed. Needs fontTools, brotli, the npm
packages inter-ui, @fontsource-variable/jetbrains-mono and msdf-bmfont-xml in NODE_DIR.
usage: python3 tools/fonts.py NODE_DIR WORK_DIR"""
import base64, json, os, shutil, subprocess, sys
from fontTools import subset
from fontTools.ttLib import TTFont
from fontTools.varLib.instancer import instantiateVariableFont
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
NODE, WORK = sys.argv[1], sys.argv[2]
os.makedirs(WORK, exist_ok=True)
U = set(range(0x20, 0x7f)) | set(range(0xa0, 0x180)) | set(range(0x391, 0x3ca)) | {0x3d1, 0x3d5, 0x3f5} | set(range(0x2010, 0x2028)) | {0x2032, 0x2033, 0x2026, 0x2070, 0x2071, 0x2074, 0x2075, 0x2076, 0x2077, 0x2078, 0x2079, 0x207a, 0x207b, 0x207f} | set(range(0x2080, 0x208f)) | \
    {0x2090, 0x2099, 0x2102, 0x210d, 0x2113, 0x2115, 0x211a, 0x211d, 0x2124} | set(range(0x2190, 0x219a)) | {0x21a6, 0x21d0, 0x21d2, 0x21d4, 0x2200, 0x2202, 0x2203, 0x2205, 0x2206, 0x2208, 0x2209, 0x220f, 0x2211, 0x2212, 0x2213, 0x2215, 0x2217, 0x2218, 0x2219, 0x221a, 0x221e, 0x2227, 0x2228,
     0x2229, 0x222a, 0x222b, 0x2248, 0x2245, 0x2243, 0x2260, 0x2261, 0x2264, 0x2265, 0x2282, 0x2286, 0x2295, 0x2297, 0x22a5, 0x22c5, 0x2308, 0x2309, 0x230a, 0x230b, 0x25a0, 0x25a1, 0x25b2, 0x25b6, 0x25bc, 0x25c0, 0x25c6, 0x25cb, 0x25cf, 0x2713, 0x2715, 0x27e8, 0x27e9, 0x2154}


def sub(src, dst, flavor, feats='*', text=None):
    o = subset.Options()
    o.flavor = flavor
    o.layout_features = ['kern', 'liga', 'calt', 'ccmp', 'locl', 'mark', 'mkmk', 'tnum', 'ss03', 'cv05', 'case', 'sups', 'subs', 'zero'] if feats != 'none' else []
    o.name_IDs = ['*']
    o.notdef_outline = True
    f = subset.load_font(src, o)
    s = subset.Subsetter(o)
    s.populate(unicodes=text or U)
    s.subset(f)
    subset.save_font(f, dst, o)
    return sorted(f.getBestCmap())


inter = os.path.join(NODE, 'node_modules/inter-ui/variable/InterVariable.woff2')
mono = os.path.join(NODE, 'node_modules/@fontsource-variable/jetbrains-mono/files/jetbrains-mono-latin-wght-normal.woff2')
f = TTFont(inter)
f.flavor = None
f.save(os.path.join(WORK, 'Inter.ttf'))
if 'opsz' in [a.axisTag for a in f['fvar'].axes]:
    f = instantiateVariableFont(f, {'opsz': 14})
    f.save(os.path.join(WORK, 'Inter.ttf'))
cm = sub(os.path.join(WORK, 'Inter.ttf'), os.path.join(WORK, 'inter.woff2'), 'woff2')
g = TTFont(mono)
g.flavor = None
g.save(os.path.join(WORK, 'Mono.ttf'))
cm2 = sub(os.path.join(WORK, 'Mono.ttf'), os.path.join(WORK, 'mono.woff2'), 'woff2')
b64 = lambda p: base64.b64encode(open(p, 'rb').read()).decode()
with open(os.path.join(ATLAS, 'assets', 'fonts.css'), 'w') as o:
    o.write('/* Inter (c) The Inter Project Authors, and JetBrains Mono (c) The JetBrains Mono Project Authors, both SIL OFL 1.1; licences in assets/licences/. Subsets, built by tools/fonts.py. */\n')
    o.write("@font-face{font-family:'Inter Atlas';font-style:normal;font-weight:100 900;font-display:block;src:url(data:font/woff2;base64,%s) format('woff2')}\n" % b64(os.path.join(WORK, 'inter.woff2')))
    o.write("@font-face{font-family:'Mono Atlas';font-style:normal;font-weight:100 800;font-display:block;src:url(data:font/woff2;base64,%s) format('woff2')}\n" % b64(os.path.join(WORK, 'mono.woff2')))
# the distance-field atlas: one weight, regular text sizes are scaled in the shader
h = instantiateVariableFont(TTFont(os.path.join(WORK, 'Inter.ttf')), {'wght': 560})
h.save(os.path.join(WORK, 'Inter560.ttf'))
KEEP3D = set(range(0x20, 0x7f)) | set(map(ord, '·×±−–—’“”…°²³¹⁺⁻√≠≤≥→←↑↓↔⊕⊗ΣαβγδεζηθλμνπρστφχψωΔΘΛΦΩ₀₁₂₃₄₅₆₇₈₉ₙℓ∞∂∑∏✓é ö ü ä'))
cm3 = [c for c in cm if c in KEEP3D]
open(os.path.join(WORK, 'chars.txt'), 'w', encoding='utf8').write(''.join(chr(c) for c in cm3))
js = '''const gen=require(%r);const fs=require('fs');gen(%r,{outputType:'json',charset:fs.readFileSync(%r,'utf8'),fontSize:42,distanceRange:6,textureSize:[1024,1024],texturePadding:1,fieldType:'msdf',roundDecimal:3,smartSize:true,pot:false,border:0},(e,tex,font)=>{if(e)throw e;console.log('pages',tex.length);tex.forEach((t,i)=>fs.writeFileSync(%r+i+'.png',t.texture));fs.writeFileSync(%r,font.data);});''' % (
    os.path.join(NODE, 'node_modules/msdf-bmfont-xml'), os.path.join(WORK, 'Inter560.ttf'), os.path.join(WORK, 'chars.txt'), os.path.join(WORK, 'msdf'), os.path.join(WORK, 'msdf.json'))
open(os.path.join(WORK, 'gen.js'), 'w').write(js)
print(subprocess.run(['node', os.path.join(WORK, 'gen.js')], capture_output=True, text=True))
d = json.load(open(os.path.join(WORK, 'msdf.json')))
png = os.path.join(WORK, 'msdf0.png')
try:
    from PIL import Image
    im = Image.open(png).convert('RGB')
    im.save(png, optimize=True)
    size = im.size
except ImportError:
    size = (d['common']['scaleW'], d['common']['scaleH'])
out = dict(size=d['info']['size'], line=d['common']['lineHeight'], base=d['common']['base'], w=size[0], h=size[1], range=d['distanceField']['distanceRange'],
           chars={c['id']: [c['x'], c['y'], c['width'], c['height'], c['xoffset'], c['yoffset'], c['xadvance']] for c in d['chars']}, kern={'%d,%d' % (k['first'], k['second']): k['amount'] for k in d.get('kernings', []) if k['amount']},
           png='data:image/png;base64,' + b64(png))
with open(os.path.join(ATLAS, 'assets', 'font-msdf.js'), 'w') as o:
    o.write('/* Inter (SIL OFL 1.1) as a multi-channel signed distance field, for text inside the 3D views. Built by tools/fonts.py. */\nwindow.ATLAS=window.ATLAS||{};ATLAS.msdf=%s;\n' % json.dumps(out, separators=(',', ':')))
os.makedirs(os.path.join(ATLAS, 'assets', 'licences'), exist_ok=True)
shutil.copy(os.path.join(NODE, 'node_modules/inter-ui/LICENSE.txt'), os.path.join(ATLAS, 'assets/licences/Inter-OFL.txt'))
shutil.copy(os.path.join(NODE, 'node_modules/@fontsource-variable/jetbrains-mono/LICENSE'), os.path.join(ATLAS, 'assets/licences/JetBrainsMono-OFL.txt'))
need = {ord(c) for n in ('records.js', 'claims.js', 'meta.js') for c in read(os.path.join(ATLAS, 'data', n)) if ord(c) > 126}
print('Inter %d glyphs, mono %d, atlas %s with %d glyphs; characters in the data without an Inter glyph: %s' % (len(cm), len(cm2), size, len(out['chars']), ' '.join(chr(c) for c in sorted(need - set(cm))) or 'none'))
for p in ('fonts.css', 'font-msdf.js'):
    print(p, os.path.getsize(os.path.join(ATLAS, 'assets', p)))
