import json, subprocess, sys
from toml_parser import loads, Error
valid = [
'', '# comment\n', 'a=1', 'a=-0', 'a=0xff', 'a=0o755', 'a=0b1010',
'a=1_234', 'a=+1.0e-2', 'a=-inf', 'a=+nan', 'a=true', 'a=false',
'a="hello\\nworld"', "a='literal\\text'", '""=""', 'a.b.c=2\na.b.d=3',
'a=[1,"two",true,{},[],]', 'a=[\n# comment\n1,\n2\n]',
'a={b=1,c.d=2,c.e=3}', '[a.b]\nx=1\n[a]\ny=2',
'[[a]]\nx=1\n[a.b]\ny=2\n[[a]]\nx=3\n[a.b]\ny=4',
'a=1979-05-27T07:32:00Z', 'a=1979-05-27 07:32:00.123-07:00',
'a=1979-05-27t07:32:00z', 'a=2000-02-29', 'a=07:32:00.123456789',
'a="""\nhello\nworld"""', "a='''\r\nhello\r\nworld'''",
'a="""a\\ \n  \n b"""', 'a="""x""""', 'a="""x"""""',
'a="\\u0041\\U0001F600"', 'a={x=[\n1,2]}',
]
invalid = [
'a=', 'a=01', 'a=+0x1', 'a=0X1', 'a=1_', 'a=1__2', 'a=.1', 'a=1.',
'a=1e', 'a=1e_2', 'a=00.1', 'a=True', 'a=null', 'a=nanx', 'a=1 2',
'a=1\na=2', '[a]\n[a]', 'a.b=1\n[a]', 'a={}\na.b=1', 'a=[]\n[[a]]',
'a={b=1,}', 'a={\nb=1}', 'a=[1 2]', 'a=[,]', 'a=[',
'a="x\ny"', 'a="\\q"', 'a="\\uD800"', 'a="\\U00110000"',
'a="\x00"', '#\x7f', 'a=1\r', '\ufeffa=1', 'é=1',
'a=1900-02-29', 'a=2000-13-01', 'a=24:00:00', 'a=00:60:00',
'a=2000-01-01T00:00:00+24:00', 'a=2000-01-01T00:00:00+00:60',
'a=2000-01-01T00:00:00x5Z', 'a="""x""""""',
'a={b={c=1},b.d=2}', 'a.b=1\n[[a]]', '[[a]]\n[a]',
]
for s in valid:
    try: loads(s)
    except Exception as e: raise AssertionError(('valid rejected',s,e))
for s in invalid:
    try: loads(s)
    except Error: pass
    else: raise AssertionError(('invalid accepted',s))
assert loads('a=0xff')['a']=={'type':'integer','value':'255'}
assert loads('a="\\u0041"')['a']=={'type':'string','value':'A'}
assert loads('a="""a\\ \n  \n b"""')['a']['value']=='ab'
assert loads('a=1979-05-27 07:32:00.123-07:00')['a']=={'type':'datetime','value':'1979-05-27T07:32:00.123-07:00'}
assert loads('[[a]]\nx=1\n[[a]]\nx=2')['a'][1]['x']['value']=='2'
for raw, good in [(b'a=1',True),(b'a=01',False),(b'a="\xff"',False)]:
    p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=raw,capture_output=True)
    assert (p.returncode==0)==good
    if good: assert json.loads(p.stdout)['a']['value']=='1'
    else: assert not p.stdout
print(f'Passed {len(valid)} valid, {len(invalid)} invalid, 5 value assertions, and 3 CLI checks')
