"""Locally authored tests; no other TOML parser or external fixtures."""
import json
import math
import random
import subprocess
import sys
from toml_parser import loads, ParseError

count = 0

def good(source, expected=None):
    global count
    result = loads(source)
    if expected is not None:
        assert result == expected, (source, result, expected)
    count += 1

def bad(source):
    global count
    try:
        loads(source)
    except (ParseError, ValueError):
        count += 1
        return
    raise AssertionError(('accepted invalid source', source))

def tag(kind, value): return {'type': kind, 'value': value}
def quoted(s): return json.dumps(s, ensure_ascii=False)

# Every ASCII control character, in each string form and in comments.
for code in range(128):
    ch = chr(code)
    for quote in ['"', "'", '"""', "'''"]:
        if ch in ('"', "'", '\\'): continue
        text = 'x=' + quote + 'a' + ch + 'b' + quote
        permitted = code >= 32 and code != 127 or ch == '\t' or (len(quote) == 3 and ch == '\n')
        if permitted: good(text, {'x': tag('string', 'a' + ch + 'b')})
        else: bad(text)
    if ch != '\n':
        (good if (code >= 32 and code != 127 or ch == '\t') else bad)('#a' + ch + 'b')

for code in [0, 1, 8, 9, 10, 12, 13, 31, 127, 128, 0x7ff, 0x800, 0xd7ff, 0xe000, 0xffff, 0x10000, 0x10ffff]:
    esc = '\\U%08X' % code
    good('x="' + esc + '"', {'x': tag('string', chr(code))})
    if code <= 0xffff:
        good('x="\\u%04x"' % code, {'x': tag('string', chr(code))})
for code in [0xd800, 0xdbff, 0xdc00, 0xdfff, 0x110000, 0xffffffff]:
    bad('x="\\U%08X"' % code)
for esc in ['a', 'v', 'e', '/', '0', 'x20', 'u123', 'uZZZZ', 'U0001234']:
    bad('x="\\' + esc + '"')

for quote in ['"', "'"]:
    for n in range(3, 6):
        good('x=' + quote*3 + 'hello' + quote*n, {'x':tag('string', 'hello' + quote*(n-3))})
    for n in range(6, 10): bad('x=' + quote*3 + 'hello' + quote*n)
    good('x=' + quote*3 + '\r\nhello\r\nthere' + quote*3, {'x':tag('string','hello\nthere')})
for ws in ['\n', ' \n', '\t\n\n  \t', '\r\n  \r\n']:
    good('x="""a\\' + ws + 'b"""', {'x':tag('string','ab')})

for key in ['', 'type', 'value', 'a.b', 'a b', 'é', '𐀀', 'a\nb', '\x00', '"', '\\']:
    good(quoted(key) + '=1', {key:tag('integer','1')})
    good('[' + quoted(key) + ']\nx=1', {key:{'x':tag('integer','1')}})
    bad(quoted(key) + '=1\n' + quoted(key) + '=2')

# Integer encodings and all legal underscore boundaries.
for number in [0, 1, 7, 8, 15, 16, 255, 65535, 2**63-1, 2**63, 2**80]:
    for base, prefix, formatter in [(10,'',str), (16,'0x',lambda n:format(n,'x')), (8,'0o',lambda n:format(n,'o')), (2,'0b',lambda n:format(n,'b'))]:
        digits = formatter(number)
        for encoded in [digits, '_'.join(digits)]:
            good('x=' + prefix + encoded, {'x':tag('integer',str(number))})
        bad('x=' + prefix + '_' + digits)
        bad('x=' + prefix + digits + '_')
        if base != 10:
            bad('x=+' + prefix + digits)
            bad('x=-' + prefix + digits)
for token in ['0_0', '00', '+00', '-00', '1__0', '0X12', '0O12', '0B10', '0xg', '0o8', '0b2', '1e+', '1e-', '1e1_', '1e1__0', '1e_1', '1._0', '.0', '+.0', '01e1', '01.0', '1.0_', '1_.0', '+Inf', 'NAN', 'infinity', '1\u00a0', '１']:
    bad('x='+token)
for token, value in [('0e0','0.0'), ('-0e0','-0.0'), ('1_2.3_4e+0_2','1234.0'), ('1e0002','100.0'), ('1e9999','inf'), ('-1e9999','-inf'), ('1e-9999','0.0')]:
    good('x='+token, {'x':tag('float',value)})

# Header lifecycle, array-of-table scopes, and recursive inline freezing.
good('[a.b.c]\nx=1\n[a]\ny=2\n[a.b]\nz=3', {'a':{'b':{'c':{'x':tag('integer','1')},'z':tag('integer','3')},'y':tag('integer','2')}})
good('[[a]]\nname="first"\n[[a.b]]\nx=1\n[[a.b]]\nx=2\n[[a]]\nname="second"\n[[a.b]]\nx=3', {'a':[{'name':tag('string','first'),'b':[{'x':tag('integer','1')},{'x':tag('integer','2')}]},{'name':tag('string','second'),'b':[{'x':tag('integer','3')}]}]})
good('x={a=[\n1,\n2\n],b="""\ntext\n"""}')
for source in ['a={b={}}\n[a.b.c]', 'a={b=[]}\n[[a.b]]', 'a=[{}]\n[a.b]', 'x={a={b=1},a.c=2}', 'x={a.b=1,a=2}', 'a.b.c=1\n[a.b]', '[a.b]\n[a]\nb.c=1', '[[a.b]]\n[a]\nb.c=1', '[a.b.c]\n[a]\nb.x=1\n[a.b]', '[a.b]\nx=1\n[a.b]', '[[a]]\nx=1\n[a.x]', '[a]\nx=1\n[a.x.y]', '[[a]]\nb={}\n[a.b.c]']:
    bad(source)

for source in ['x=2001-02-29','x=1900-02-29','x=2000-04-31','x=2000-13-01','x=2000-01-00','x=0000-01-01','x=2000-1-01','x=2000-01-01T0:00:00','x=00:00','x=00:00:00.','x=00:00:00Z','x=2000-01-01\t00:00:00Z','x=2000-01-01  00:00:00Z','x=2000-01-01T00:00:00+1:00','x=2000-01-01T00:00:00+00:60']:
    bad(source)
for source in ['x=2000-02-29', 'x=2024-02-29', 'x=2000-01-01T00:00:00-00:00', 'x=2000-01-01T23:59:59.123456789+23:59', 'x=23:59:59.00000000001']:
    good(source)

# Deterministic generated nested documents with independently constructed tags.
rng=random.Random(137)
alphabet=['a','z',' ','\n','\t','\r','"',"'",'\\','é','𐀀','\x00','\x1f']
def generate(depth=0):
    kind=rng.randrange(6 if depth<4 else 4)
    if kind==0:
        value=''.join(rng.choice(alphabet) for _ in range(rng.randrange(20)))
        return quoted(value),tag('string',value)
    if kind==1:
        value=rng.randrange(-10**20,10**20)
        return str(value),tag('integer',str(value))
    if kind==2:
        value=rng.choice(['true','false'])
        return value,tag('bool',value)
    if kind==3:
        value=rng.uniform(-1e8,1e8)
        return repr(value),tag('float',repr(value))
    if kind==4:
        children=[generate(depth+1) for _ in range(rng.randrange(5))]
        return '['+','.join(x[0] for x in children)+']',[x[1] for x in children]
    children={''.join(rng.choice(alphabet) for _ in range(6)):generate(depth+1) for _ in range(rng.randrange(5))}
    return '{'+','.join(quoted(k)+'='+v[0] for k,v in children.items())+'}',{k:v[1] for k,v in children.items()}
for _ in range(1000):
    encoded, expected=generate()
    good('value='+encoded, {'value':expected})

# Reject malformed UTF-8 at the actual byte-stream boundary.
for source in [b'x="\xc0\x80"', b'x="\xed\xa0\x80"', b'x="\xf4\x90\x80\x80"', b'#\xff', b'\xef\xbb\xbfx=1']:
    p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=source,capture_output=True)
    assert p.returncode!=0 and p.stdout==b'', (source,p)
    count+=1
print('PASS:',count,'extended checks')
