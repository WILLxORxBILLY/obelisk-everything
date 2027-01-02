import pathlib, subprocess, sys, json
p=pathlib.Path('/project/toml_parser.py')
sys.path.insert(0,'/project')
from toml_parser import loads
valid = ['', '# comment', 'x=123\ny="hello"\nz=[true,1.2]', 'x=0xDEAD_BEEF','x=-0','x=1e+02','x=+inf','x=-nan','x=1979-05-27T07:32:00Z','x=1979-05-27 07:32:00.123456789-07:00','x=07:32:00','x=2000-02-29','x=1979-05-27t07:32:00z','x=[1,\n#hello\n2,]','x={a.b=1,a.c=2}','[a.b]\nx=1\n[a]\ny=2','a.b=1\na.c=2','[[a]]\nx=1\n[a.b]\ny=2\n[[a]]\nx=2\n[a.b]\ny=3','x="""\nhello\nworld"""',"x='''\nhello\nworld'''",'x="a\\u0041\\U0001F600\\n"','x="""a\\\n   b"""','x="""four""""','x="""five"""""','""=1','a . "b.c" = 2','x=[{a=1},[2,"x"]]','x=1\r\ny=2\r\n','x="""a\r\nb"""','[a.b.c]\n[a.b]\n[a]','[[a.b]]\n[a]\nx=1','a.b=1\n[a.c]\nx=2','x={a=[\n1,\n]}']
invalid = ['[a.b.c]\n[a]\nb.d=1\n[a.b]','x=01','x=+01','x=0_1','x=1_','x=_1','x=1__2','x=0x_1','x=-0x1','x=1.','x=.1','x=1e','x=1e_1','x=1._1','x=1.2_','x=TRUE','x=Null','x=1\nx=2','a.b=1\n[a]','[a]\n[a]','a={}\na.b=2','a={b={}}\na.b.c=1','a=[]\n[[a]]','[[a]]\n[a]','x={a=1,}','x={\na=1}','x=[1 2]','x=[,]','x=1 y=2','x="\\q"','x="\\uD800"','x="\\U00110000"','x="a\nb"','x="a\x00b"','#\x7f','x=1\r','\ufeffx=1','x=2023-02-29','x=24:00:00','x=00:60:00','x=00:00:60','x=2000-01-01T00:00:00+00:60','x=2000-01-01T00:00:00+24:00','x=00:00:00,1','x=2000-01-01  00:00:00','x="""six""""""','[a\nb]','[a] junk','x=truefalse','a.b=1\na.b.c=2','a={b=1,b=2}','x=0b2','x=0o8']
for t in valid:
    try: loads(t)
    except Exception as e: raise AssertionError(('valid rejected', t, str(e)))
for t in invalid:
    try: loads(t)
    except ValueError: pass
    else: raise AssertionError(('invalid accepted',t))
r=loads('a=1\nb=true\nc="x"\nd=1.5\ne=2000-01-01\nf=12:30:45\ng=2000-01-01T12:30:45\nh=2000-01-01T12:30:45Z')
assert [v['type'] for v in r.values()]==['integer','bool','string','float','date-local','time-local','datetime-local','datetime']
assert all(isinstance(v['value'],str) for v in r.values())
assert loads('x="""a\\\n   b"""')['x']['value']=='ab'
assert loads('x="""a\r\nb"""')['x']['value']=='a\nb'
for raw, code in [(b'x=1',0),(b'x=01',1),(b'x="\xff"',1)]:
    proc=subprocess.run([sys.executable,str(p)],input=raw,capture_output=True)
    assert proc.returncode==code,proc
    if code: assert not proc.stdout
    else: assert json.loads(proc.stdout)=={'x':{'type':'integer','value':'1'}}
print(f'Passed {len(valid)} valid, {len(invalid)} invalid, tagging/string assertions, and 3 CLI checks')
