import json, subprocess, sys
from toml_parser import loads, ParseError
valid=['', '# comment', 'x=1', 'x=-0', 'x=+99', 'x=1_000', 'x=0xDEAD_BEEF', 'x=0o755', 'x=0b1010', 'x=1.2', 'x=-0.0', 'x=1e+2', 'x=+inf', 'x=-nan', 'x=true', 'x="hello\\nworld"', "x='literal\\text'", '""=""', 'a.b.c=1\na.b.d=2', 'x=[1,"a",true,{},[2],]', 'x=[\n# c\n1,\n2, # hi\n]', 'x={a.b=1,a.c=2}', '[a.b]\nx=1\n[a]\ny=2', '[[a]]\nx=1\n[[a]]\nx=2', '[[a]]\n[a.b]\nx=1\n[[a]]\n[a.b]\nx=2', 'a.b=1\n[a.c]\nx=2', 'x=1979-05-27', 'x=07:32:00.999999999', 'x=1979-05-27t07:32:00z', 'x=1979-05-27 07:32:00-07:00', 'x=1979-05-27T07:32:00', 'x="""\nhello\nworld"""', "x='''\nhello\nworld'''", 'x="""a\\  \n  b"""', 'x="""four""""', "x='''five'''''", 'x=1\r\n# hi\r\n', '[a.b.c]\nx=1\n[a.b]\ny=2\n[a]\nz=3']
invalid=['x=', '=1', 'x=01', 'x=00', 'x=-01', 'x=1_', 'x=1__2', 'x=0x_1', 'x=+0x1', 'x=.1','x=1.','x=1e','x=1e_2','x=1._2','x=01.2','x=True','x=null','x=NaN', 'x="unterminated', 'x="a\nb"', 'x="\\q"', 'x="\\uD800"', 'x="\\U00110000"', 'x="\x00"', "x='\x7f'", '# \x01', 'x=1\r', '\ufeffx=1', 'x=1\nx=2', 'x=1 x=2', 'x=[1 2]', 'x=[1,,2]', 'x=[,]', 'x={a=1,}', 'x={\na=1}', 'x={a=1 # hi\n}', 'x={a=1}\nx.b=2', 'x={}\n[x.a]', '[a]\n[a]', 'a.b=1\n[a.b]', 'a.b=1\n[a]', 'a=1\n[a]', 'a=[]\n[[a]]', '[[a]]\n[a]', '[a]\n[[a]]', 'x=2023-02-29', 'x=2000-00-01', 'x=24:00:00', 'x=12:60:00', 'x=12:00:60', 'x=2000-01-01T00:00:00+01:60', 'x=2000-01-01T00:00:00+24:00', 'x="""a\\  x"""', 'x="""a""""""', 'x="a" garbage']
invalid += ['[a.b]\n[a]\nb.x=1', '[a.b.c]\n[a]\nb.x=1\n[a.b]']
for text in valid:
    try: loads(text)
    except Exception as e: raise AssertionError(('valid rejected',text,str(e)))
for text in invalid:
    try: loads(text)
    except ParseError: pass
    else: raise AssertionError(('invalid accepted',text))
source='s="hi"\ni=0xff\nf=1.25\nb=true\nd=2000-02-29\nt=12:34:56\nl=2000-02-29 12:34:56\nz=2000-02-29t12:34:56z'
expected=dict(zip(['s','i','f','b','d','t','l','z'],[{'type':k,'value':v} for k,v in [('string','hi'),('integer','255'),('float','1.25'),('bool','true'),('date-local','2000-02-29'),('time-local','12:34:56'),('datetime-local','2000-02-29T12:34:56'),('datetime','2000-02-29T12:34:56Z')]]))
p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=source.encode(),capture_output=True)
assert p.returncode==0 and json.loads(p.stdout)==expected
for source in [b'x=01',b'x="\xff"',b'x=1\x00']:
    p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=source,capture_output=True)
    assert p.returncode!=0 and not p.stdout
print('PASS:',len(valid),'valid,',len(invalid),'invalid, all scalar tags, 3 CLI rejections')
