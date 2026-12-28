from toml_parser import loads, TOMLError
valid = ['', '# comment', 'a=1', '""=""', 'a.b=1\na.c=2', '[a.b]\nx=1\n[a]\ny=2', '[[a]]\nx=1\n[[a]]\nx=2', '[[a]]\n[a.b]\nx=1\n[[a]]\n[a.b]\nx=2', 'a={b.c=1,b.d=2}', 'a=[1,"x",true,{b=2},[3],]', 'a=[\n# hi\n1,\n2,\n]', 'a="\\u0041\\U0001F600"', 'a="""\nhello\nworld"""', "a='''\nhello\nworld'''", 'a="""a\\  \n \t b"""', 'a="""a"""""', 'a=1979-05-27T07:32:00Z', 'a=1979-05-27t07:32:00.123456789z', 'a=1979-05-27 07:32:00-07:00', 'a=1979-05-27', 'a=07:32:00.1', 'a=1979-05-27T07:32:00', 'a=0xDEAD_beef', 'a=0o755', 'a=0b10_01', 'a=+1_000', 'a=-0', 'a=1.2e+03', 'a=+inf', 'a=-nan', 'a=1e-999', 'a=1\r\nb=2\r\n', 'a={b=[\n1,2\n]}', 'fruit.apple.color="red"\n[fruit.apple.texture]\nsmooth=true', '[a.b.c]\n[a.b]\n[a]']
invalid = ['a=', 'a=01', 'a=+01', 'a=0_1', 'a=1_', 'a=_1', 'a=1__0', 'a=0x_1', 'a=+0x1', 'a=0b2', 'a=0o8', 'a=.1', 'a=1.', 'a=1e', 'a=1.e2', 'a=1e_2', 'a=1.0_', 'a=True', 'a=NaN', 'a=null', 'a=1\na=2', 'a.b=1\n[a]', '[a]\n[a]', 'a={}\n[a]', 'a={b=1}\na.c=2', 'a.b=1\na.b.c=2', 'a=[]\n[[a]]', '[[a]]\n[a]', '[a]\n[[a]]', 'a={b=1,}', 'a={\nb=1}', 'a={b=1 # hi\n}', 'a=[1 2]', 'a=[,]', 'a="\\q"', 'a="\\uD800"', 'a="\\U00110000"', 'a="x\ny"', "a='x\ny'", 'a="x\x00"', '#\x7f', 'a=1\rb=2', '\ufeffa=1', 'a=2023-02-29', 'a=2000-13-01', 'a=24:00:00', 'a=00:60:00', 'a=2000-01-01T00:00:00+24:00', 'a=2000-01-01T00:00:00+00:60', 'a=2000-01-01\t00:00:00', '[ a ] junk', 'a=1 b=2', 'a="""x""""""', '"""a"""=1', 'a..b=1', 'a={b={},b.c=1}']
for text in valid:
    try: loads(text)
    except Exception as exc: raise AssertionError(('valid rejected', text, str(exc)))
for text in invalid:
    try: loads(text)
    except TOMLError: pass
    else: raise AssertionError(('invalid accepted', text))
assert loads('x=0x10')['x'] == {'type':'integer','value':'16'}
assert loads('x="\\u0041"')['x']['value'] == 'A'
assert loads('x="""a\\  \n  b"""')['x']['value'] == 'ab'
assert loads('x=2000-01-01 01:02:03z')['x'] == {'type':'datetime','value':'2000-01-01T01:02:03Z'}
print('Passed',len(valid),'valid,',len(invalid),'invalid, and 4 value assertions')

import subprocess, sys, json
for data, good in [(b'x=1',True), (b'x=01',False), (b'x="\xff"',False)]:
    p = subprocess.run([sys.executable, '/project/toml_parser.py'], input=data, capture_output=True)
    assert (p.returncode == 0) == good
    if good: assert json.loads(p.stdout)['x'] == {'type':'integer','value':'1'}
    else: assert not p.stdout
print('Passed 3 CLI checks, including invalid UTF-8')
