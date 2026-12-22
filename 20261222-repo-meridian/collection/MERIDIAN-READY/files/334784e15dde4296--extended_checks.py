"""Locally authored tests; no external parser or fixtures used."""
import datetime
import json
import math
import random
import subprocess
import sys
from toml_parser import loads

count = 0

def valid(source, expected=None):
    global count
    got = loads(source)
    if expected is not None:
        assert got == expected, (source, got, expected)
    count += 1
    return got

def invalid(source):
    global count
    try:
        loads(source)
    except ValueError:
        count += 1
        return
    raise AssertionError(('accepted invalid', source))

def tag(t, v): return {'type': t, 'value': v}

# Table ownership, header ordering, and array element isolation.
for text in [
    '[a.b]\n[a]\nb.c=1',
    '[a.b.c]\n[a]\nb.c.d=1',
    '[a.b]\n[a]\nb.c.d=1',
    '[a.b]\n[a]\nb={c=1}',
    'a.b.c=1\n[a.b]',
    'a.b.c=1\n[a]',
    '[a]\nb.c=1\n[a.b]',
    'a={b.c=1}\n[a.b]',
    'a={b.c=1}\n[[a.b.d]]',
    '[[a]]\nb=[]\n[[a.b]]',
    '[[a]]\n[a.b]\n[[a.b]]',
    '[a.b]\n[[a]]',
    'a=[{}]\n[a.b]',
    'a=[{}]\n[[a.b]]',
    'a.b=[]\n[[a.b]]',
]: invalid(text)
for text in [
    '[a.b.c]\n[a]\nb.d=1\nb.e=2',
    'a.b.c=1\n[a.b.d]\nx=2',
    '[a.b.c]\n[a.b]\nx=1\n[a]\ny=2',
    '[[a]]\nb.c=1\n[[a]]\n[a.b]\nc=2',
    '[[a]]\n[a.b]\nc=1\n[[a]]\nb.c=2',
    '[[a.b]]\nx=1\n[[a.b]]\nx=2\n[a]\ny=3',
    '[[a]]\n[[a.b]]\nx=1\n[[a.b]]\nx=2\n[[a]]\n[[a.b]]\nx=3',
    'a={b.c=1,b.d=2}',
]: valid(text)

# All ASCII control characters in each lexical context.
for cp in list(range(32)) + [127]:
    c = chr(cp)
    for quote in ['"', "'", '"""', "'''"]:
        text = 'x=' + quote + 'a' + c + 'b' + quote
        if cp == 9 or (cp == 10 and len(quote) == 3): valid(text)
        else: invalid(text)
    if cp in (9, 10): valid('#a' + c)
    else: invalid('#a' + c)
    invalid('a'+c+'b=1')

# Every numeric base, signs, underscore grouping, and output normalization.
rng = random.Random(1234)
for _ in range(150):
    n = rng.randrange(0, 2**63)
    for sign in ['', '+', '-']:
        v = -n if sign == '-' else n
        valid('x='+sign+str(n), {'x':tag('integer',str(v))})
        digits = '_'.join(str(n))
        valid('x='+sign+digits, {'x':tag('integer',str(v))})
    for prefix, fmt in [('0x','x'),('0o','o'),('0b','b')]:
        token = prefix + '_'.join(format(n, fmt))
        valid('x='+token, {'x':tag('integer',str(n))})
for token in ['00','+00','-00','0_0','0x','0o','0b','0X1','0O1','0B1','0x+1','+0b1','0x1_','0b1__0','0o9','1e+','1E-','1e1_','1e1__0','1_.0','1.0_e1','1.0e_1','01.0','01e1','+NaN','Infinity','infinity','1,2','1:2']:
    invalid('x='+token)
for token in ['0.0','-0.0','+0.0','1e0','1E+00','1e-0002','1_0.0_1e+0_2','5e-324','1e309','-1e309']:
    value = valid('x='+token)['x']
    assert value['type'] == 'float'
    a, b = float(value['value']), float(token.replace('_',''))
    assert a == b and math.copysign(1,a) == math.copysign(1,b)

# Unicode escapes, raw Unicode, literal backslashes, and quote endings.
for cp in [0,8,9,10,13,31,127,128,0x7ff,0xd7ff,0xe000,0xffff,0x10000,0x10ffff]:
    escape = '\\U' + format(cp,'08x')
    valid('x="'+escape+'"', {'x':tag('string',chr(cp))})
    if cp <= 0xffff:
        valid('x="\\u'+format(cp,'04x')+'"', {'x':tag('string',chr(cp))})
for escape in ['\\uD800','\\udfff','\\U00110000','\\u123','\\U1234567','\\x41','\\/','\\e','\\u+123','\\u１２３４']:
    invalid('x="'+escape+'"')
for quote in ['"""', "'''"]:
    for n in range(3):
        valid('x='+quote+'abc'+quote[0]*n+quote, {'x':tag('string','abc'+quote[0]*n)})
    valid('x='+quote+'a'+quote[0]*2+'b'+quote, {'x':tag('string','a'+quote[0]*2+'b')})
for newline in ['\n','\r\n']:
    valid('x="""'+newline+'abc"""', {'x':tag('string','abc')})
    valid('x="""a\\ \t'+newline+' \t'+newline+' b"""', {'x':tag('string','ab')})
valid("x='\\u1234'", {'x':tag('string','\\u1234')})

# Calendar boundaries and arbitrary subsecond precision.
for year in [1,4,100,400,1900,2000,2024,9999]:
    for month in range(1,13):
        for day in [1,28,29,30,31]:
            token = f'{year:04}-{month:02}-{day:02}'
            try: datetime.date(year,month,day)
            except ValueError: invalid('x='+token)
            else: valid('x='+token, {'x':tag('date-local',token)})
for token in ['23:59:59','00:00:00.0','12:34:56.12345678901234567890']:
    valid('x='+token, {'x':tag('time-local',token)})
    for sep in ['T','t',' ']:
        for zone in ['', 'Z','z','+23:59','-00:00','-12:30']:
            text = '2000-02-29'+sep+token+zone
            norm = '2000-02-29T'+token+zone.upper()
            valid('x='+text, {'x':tag('datetime' if zone else 'datetime-local',norm)})
for token in ['2000-00-01','2000-13-01','2000-01-00','00:00:00.','00:00:00.1_2','00:00:00Z','00:00','24:00:00','00:60:00','00:00:60','2000-01-01T00:00:00+0000','2000-01-01T00:00:00+00:60','2000-01-01T00:00:00+24:00']:
    invalid('x='+token)

# Invalid Unicode whitespace is never a TOML token separator.
for sep in ['\v','\f','\u0085','\u00a0','\u2000','\u2028','\u2029','\u3000']:
    for source in [sep+'x=1','x'+sep+'=1','x='+sep+'1','x=1'+sep,'x=[1,'+sep+'2]']:
        invalid(source)

# Roundtrip JSON-compatible basic strings without using a TOML library.
for _ in range(100):
    text = ''.join(chr(rng.choice([0,9,10,13,34,92,127,128,0x2603,0x1f600,65,0x10ffff])) for _ in range(20))
    literal = json.dumps(text,ensure_ascii=False).replace(chr(127), chr(92) + "u007f")
    valid('x='+literal, {'x':tag('string',text)})

for raw in [b'\xef\xbb\xbfx=1',b'x="\xed\xa0\x80"',b'x="\xc0\x80"',b'#\xff']:
    proc = subprocess.run([sys.executable,'/project/toml_parser.py'],input=raw,capture_output=True)
    assert proc.returncode != 0 and not proc.stdout
    count += 1
print(f'Passed {count} additional generated and targeted checks')
