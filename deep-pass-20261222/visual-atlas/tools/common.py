"""Shared helpers for the atlas build. Own code, Python 3, standard library only. Reads the repository, writes only inside
deep-pass-20261222/visual-atlas/."""
import hashlib, json, os, re, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
ATLAS = os.environ.get('ATLAS_DIR') or os.path.dirname(HERE)  # the self-test points this at a damaged copy
DEEP = os.path.dirname(os.path.dirname(HERE))
REPO = os.path.dirname(DEEP)
AUDIT = os.path.join(DEEP, 'joint-audit-20270101')
BACK = os.path.join(DEEP, 'backfill-20261231')
GH = 'https://github.com/WILLxORxBILLY/obelisk-everything'


def read(p):
    return open(p, encoding='utf8').read()


def jload(p):
    return json.loads(read(p))


def jsonl(p):
    return [json.loads(l) for l in read(p).splitlines() if l.strip()]


def sha256(p):
    return hashlib.sha256(open(p, 'rb').read()).hexdigest()


def rel(p):
    return os.path.relpath(p, REPO)


# what never goes into a committed file: the check script looks for these, and the scanner leaves out any quote that holds one
PRIVATE = {'e-mail address': r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z]{2,}', 'home path': r'/(?:Users|home)/[A-Za-z0-9._-]+',
           'scratch path': r'/tmp/claude|scratchpad/', 'key or token': r'\b(?:sk-[A-Za-z0-9_-]{16,}|ghp_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|xox[bap]-[A-Za-z0-9-]{10,}|AIza[0-9A-Za-z_-]{30,})',
           'machine name': r'\b[A-Za-z0-9-]+\.local\b'}


def git(*a):
    r = subprocess.run(['git', '-C', REPO] + list(a), capture_output=True)
    return r.stdout.decode('utf8', 'replace').rstrip() if r.returncode == 0 else ''  # only the end: 'git status' lines may start with a space


def write_js(name, key, obj, note):
    """A data module that a page can load from file:// with a plain script tag."""
    p = os.path.join(ATLAS, 'data', name)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    body = json.dumps(obj, ensure_ascii=False, separators=(',', ':'), sort_keys=False)
    with open(p, 'w', encoding='utf8') as f:
        f.write('/* %s Built by tools/build.py. Do not edit. */\nwindow.ATLAS=window.ATLAS||{};ATLAS.%s=%s;\n' % (note, key, body))
    return p


def read_js(name):
    """The object back out of a data module (for the check script)."""
    t = read(os.path.join(ATLAS, 'data', name))
    i = t.index('=', t.index('window.ATLAS||{};')) + 1
    return json.loads(t[i:].rstrip().rstrip(';'))


def readers():
    """Every reader file, in order M, R1, R2, ..."""
    d = os.path.join(BACK, 'readers')
    fs = [f for f in os.listdir(d) if f.endswith('.jsonl')]
    return [(f[:-6], os.path.join(d, f)) for f in sorted(fs, key=lambda f: (f[0] != 'M', int(re.sub(r'\D', '', f) or 0)))]


def pins():
    """[(round, branch, commit, line)] from PINNED-COMMITS.tsv. Lines with no prefix are the first fold-in."""
    out = []
    for i, l in enumerate(read(os.path.join(BACK, 'PINNED-COMMITS.tsv')).splitlines(), 1):
        if not l.strip() or l.startswith('#'):
            continue
        b, c = l.split('\t')[:2]
        rnd, br = b.split(':', 1) if ':' in b else ('backfill', b)
        out.append((rnd, br, c.strip(), i))
    return out
