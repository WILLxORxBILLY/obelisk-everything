"""The film: the four pairs of twin boxes and the verdict, each on a turntable. Path traced from the CAD files in models/.
Only the table turns. Nothing in a box moves, because nothing in this theory is a clock: the time of the film is the time of the eye.
usage: python tools/film.py frames DIR [SHARE OF]     with Blender's bpy: renders the frames that are missing. Several runs can share the work.
       python tools/film.py join DIR                  with PIL, fontTools and imageio-ffmpeg: puts the words on, writes film/ and data/film.js
The words come from data/twins.js, data/claims.js and AUDIT.md, so the film says what the pages say. tools/check.py makes the list again and compares."""
import hashlib, io, json, math, os, subprocess, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from common import *
FPS, SIZE, DRAWN = 24, (1920, 1080), 1280
WALK, FRONT, BACK, FADE, OPEN, LAST = 120, 54, 72, 10, 84, 168         # frames: the turn, the rest before it, the rest after it, one picture into the next, the title, the last rest
TITLE = 'The same words in front, a different fact behind'
UNDER = 'Four questions that the existing primitives of Obelisk do not settle'
NAMES = {'O1': 'Progress', 'O2': 'Source identity', 'O3': 'Signed reference', 'O4': 'Measure'}
RECHECK = {'none': 'Reported by a lane, not rechecked here.', 'part': 'Rechecked here in part.', 'full': 'Rechecked here.'}


def first(t):
    return t.split('. ')[0].rstrip('.') + '.'


def shots():
    """what the film shows, in order, with its words and where they come from"""
    T, C = read_js('twins.js'), read_js('claims.js')
    by = {n['id']: n for n in C['nodes']}
    out = []
    for o, n in T['notes'].items():
        c = by[n['claims'][0]]
        r = C['records'][n['cites'][0]]
        out.append(dict(id='twin-' + o.lower(), model='twin-' + o.lower(), turn=-157, low=13, top='%s %s' % (o, NAMES[o]), ask=n['ask'],
                        front='What can be read in front is the same in both boxes.',
                        back='Behind it: \u201c%s\u201d or \u201c%s\u201d. The front does not fix which.' % (n['worlds'][0][0], n['worlds'][1][0]),
                        terms='Supplied for this pair: ' + first(n['given'])[0].lower() + first(n['given'])[1:],
                        source='Countermodel: claim %s. %s' % (c['id'], RECHECK[c['recheck']]), claim=c['id'], record=r['id'], at=r['source']))
    out.append(dict(id='verdict', model='verdict', turn=-64, low=24, top='The verdict', ask='', front='Under the existing primitives, none of the four is forced.',
                    back='Open: whether minimal supplies for the four obligations compose into one contract.',
                    terms='From AUDIT.md and dag.json, %d claims.' % len(C['nodes']), source='Written by AI agents. No human expert has reviewed it.', claim='', record='', at=rel(os.path.join(AUDIT, 'AUDIT.md'))))
    return out


def plan(S):
    """frame by frame: which drawn frame, which words, and how much of the next picture"""
    F = [dict(shot=0, k=0, text='title')] * OPEN
    for i, s in enumerate(S):
        F += [dict(shot=i, k=0, text='front')] * FRONT
        F += [dict(shot=i, k=k, text='front' if k < WALK * .62 else 'back') for k in range(WALK)]
        F += [dict(shot=i, k=WALK - 1, text='back')] * (LAST if s['id'] == 'verdict' else BACK)
    return F


def frames(out, share=0, of=1):
    os.makedirs(out, exist_ok=True)
    for s in shots():
        subprocess.run([sys.executable, os.path.join(HERE, 'render_cycles.py'), out, s['model'], 'light', 'turn', '24', str(DRAWN), str(WALK), str(s['turn']), str(s['low']), str(share), str(of)], check=True)


def face(weight):
    """the font of the pages, as a file that PIL reads"""
    import base64, re
    from fontTools.ttLib import TTFont
    css = read(os.path.join(ATLAS, 'assets', 'fonts-print.css'))
    for block in re.findall(r'@font-face\s*\{(.*?)\}', css, re.S):
        if re.search(r'font-weight:\s*%d' % weight, block) and 'Inter' in block:
            f = TTFont(io.BytesIO(base64.b64decode(re.search(r'base64,([^)\'"]+)', block)[1])))
            f.flavor = None
            b = io.BytesIO()
            f.save(b)
            return b.getvalue()
    raise SystemExit('no Inter of weight %d in fonts-print.css' % weight)


def join(src):
    import imageio_ffmpeg
    from PIL import Image, ImageDraw, ImageFont
    S, W, H = shots(), *SIZE
    fonts = {w: face(w) for w in (400, 600)}
    f = lambda w, px: ImageFont.truetype(io.BytesIO(fonts[w]), px)
    INK, INK2 = (23, 23, 23), (66, 66, 66)

    def words(shot, which):
        """one layer of text. The names stand above the object, the sentence and its terms below it"""
        L = Image.new('RGBA', SIZE, (0, 0, 0, 0))
        d, s = ImageDraw.Draw(L), S[shot]
        if which == 'title':
            d.text((84, 62), TITLE, font=f(600, 58), fill=INK)
            d.text((84, 140), UNDER, font=f(400, 38), fill=INK2)
            return L
        d.text((84, 62), s['top'], font=f(600, 50), fill=INK)
        if s['ask']:
            d.text((84, 126), s['ask'], font=f(400, 40), fill=INK2)
        d.text((84, 912), s[which], font=f(600, 42), fill=INK)
        d.text((84, 974), s['terms'] + ' ' + s['source'], font=f(400, 25), fill=INK2)
        for key, px, w in ((which, 42, 600), ('top', 50, 600)):
            assert d.textlength(s[key], font=f(w, px)) < W - 168, s[key]
        assert d.textlength(s['terms'] + ' ' + s['source'], font=f(400, 25)) < W - 168, s['terms']
        return L

    layer, pic = {}, {}

    def drawn(x):
        k = (x['shot'], x['k'])
        if k not in pic:
            if len(pic) > 3:
                pic.pop(next(iter(pic)))
            pic[k] = Image.open(os.path.join(src, '%s-%04d.png' % (S[k[0]]['model'], k[1]))).convert('RGB').resize(SIZE, Image.LANCZOS)
        t = (x['shot'], x['text'])
        if t not in layer:
            layer[t] = words(*t)
        im = pic[k].copy()
        im.paste(layer[t], (0, 0), layer[t])
        return im

    F, out = plan(S), os.path.join(ATLAS, 'film')
    os.makedirs(out, exist_ok=True)
    exe = imageio_ffmpeg.get_ffmpeg_exe()
    raw = ['-hide_banner', '-loglevel', 'error', '-y', '-f', 'rawvideo', '-pix_fmt', 'rgb24', '-s', '%dx%d' % SIZE, '-r', str(FPS), '-i', '-', '-an', '-map_metadata', '-1', '-fflags', '+bitexact', '-flags:v', '+bitexact',
           '-vf', 'scale=out_color_matrix=bt709:out_range=tv', '-colorspace', 'bt709', '-color_primaries', 'bt709', '-color_trc', 'bt709', '-pix_fmt', 'yuv420p']
    to = {'mp4': ['-c:v', 'libx264', '-preset', 'slow', '-crf', '22', '-tune', 'animation', '-movflags', '+faststart'], 'webm': ['-c:v', 'libvpx-vp9', '-crf', '34', '-b:v', '0', '-row-mt', '1', '-cpu-used', '3', '-g', '72']}
    run = {e: subprocess.Popen([exe, *raw, *a, os.path.join(out, 'verdict.' + e)], stdin=subprocess.PIPE) for e, a in to.items()}
    last, same_, poster = None, None, None
    for i, x in enumerate(F):
        if x != same_:
            im = drawn(x)
            ahead = F[i + FADE]['shot'] if i + FADE < len(F) else x['shot']
        if i + FADE < len(F) and F[i + FADE]['shot'] != x['shot']:             # one picture goes over into the next
            j = next(k for k in range(1, FADE + 1) if F[i + k]['shot'] != x['shot'])
            b = Image.blend(drawn(x), drawn(F[i + FADE]), (FADE + 1 - j) / (FADE + 1)).tobytes()
        elif x != same_ or last is None:
            b = im.tobytes()
        else:
            b = last
        if x['shot'] == 1 and x['k'] == WALK - 1 and poster is None:
            poster = im.copy()
        last, same_ = b if F[min(i + FADE, len(F) - 1)]['shot'] == x['shot'] else None, x
        for p in run.values():
            p.stdin.write(b)
    for p in run.values():
        p.stdin.close()
        assert p.wait() == 0
    poster.save(os.path.join(out, 'verdict.webp'), quality=90, method=6)
    at, t = [], 0
    for i, s in enumerate(S):
        a = next(k for k, x in enumerate(F) if x['shot'] == i and x['text'] != 'title')
        b = next(k for k, x in enumerate(F) if x['shot'] == i and x['text'] == 'back')
        e = next((k for k, x in enumerate(F) if x['shot'] == i + 1), len(F))
        at.append([round(a / FPS, 3), round(b / FPS, 3), round(e / FPS, 3)])
    spec = {r['id']: r['spec'] for r in jload(os.path.join(ATLAS, 'models', 'index.json'))}
    files = {n: dict(bytes=os.path.getsize(os.path.join(out, n)), sha256=sha256(os.path.join(out, n))) for n in ('verdict.mp4', 'verdict.webm', 'verdict.webp')}
    write_js('film.js', 'film', dict(title=TITLE, under=UNDER, fps=FPS, frames=len(F), seconds=round(len(F) / FPS, 2), size=list(SIZE), shots=[{**s, 'at': s['at'], 'seconds': a, 'spec': spec[s['model']]} for s, a in zip(S, at)], files=files))
    print('film: %d frames, %.1f s, %s' % (len(F), len(F) / FPS, ', '.join('%s %.1f MB' % (n, x['bytes'] / 1e6) for n, x in files.items())))


if __name__ == '__main__':
    what, place, rest = sys.argv[1], sys.argv[2], [int(x) for x in sys.argv[3:]]
    {'frames': frames, 'join': join}[what](place, *rest)
