from toml_parser import loads
valid=['','# hi\n','x=1','x=-0','x=+1_234','x=0xdead_beef','x=0o755','x=0b101','x=1.0','x=1e+2','x=-0.0','x=+inf','x=-nan','x=true','x="hello\\nworld"',"x='literal'",'x="\\u0041\\U0001F600"','x="""\nhello\nworld"""',"x='''\nhello\nworld'''",'x="""a\\\n b"""','x=[1,"x",true,[2],{a=3},]','x=[\n1,# hi\n2,\n]','x={a.b=1,a.c=2}','a.b=1\na.c=2','[a.b]\nx=1\n[a]\ny=2','[[a]]\nx=1\n[[a]]\nx=2','[[a]]\n[a.b]\nx=1\n[[a]]\n[a.b]\nx=2','x=1979-05-27','x=07:32:00.123','x=1979-05-27T07:32:00Z','x=1979-05-27 07:32:00.123-07:00','x=1979-05-27t07:32:00z','""=1',"'a.b'=2",'x="""four""""','x=1\r\ny=2\r\n']
invalid=['x=','x=01','x=+01','x=0_0','x=1_','x=_1','x=1__2','x=0x','x=+0x1','x=.1','x=1.','x=1e','x=1.e2','x=1e_2','x=True','x=null','x="\\q"','x="\\uD800"','x="\\U00110000"','x="a\nb"','x="a\x00b"','x=1\nx=2','[a]\n[a]','a.b=1\n[a]','a={b=1}\na.c=2','x={a=1,}','x={\na=1}','x=[1 2]','x=[,]','x=1 y=2','x=1\r','x=2023-02-29','x=24:00:00','x=2020-01-01T00:00:00+00:60','x=2020-01-01T00:00:00+24:00','\ufeffx=1','#\x7f','x="unterminated','[[a]]\n[a]','a=[]\n[[a]]','[a]\nb=1\n[a.b]','x="""six""""""']
for s in valid:
 try: loads(s)
 except Exception as e: raise AssertionError(('valid rejected',repr(s),str(e)))
for s in invalid:
 try: loads(s)
 except ValueError: pass
 else: raise AssertionError(('invalid accepted',repr(s)))
r=loads('a=1\nb=true\nc="ok"\nd=2000-01-01T00:00:00Z')
for k,t,v in [('a','integer','1'),('b','bool','true'),('c','string','ok'),('d','datetime','2000-01-01T00:00:00Z')]: assert r[k]==dict(type=t,value=v)
print('Passed',len(valid),'valid,',len(invalid),'invalid, and 4 tagging checks')
import subprocess,sys,json
for data,ok in [(b'x=1',True),(b'x=01',False),(b'x="\xff"',False)]:
 p=subprocess.run([sys.executable,'/project/toml_parser.py'],input=data,capture_output=True)
 assert (p.returncode==0)==ok
 if ok: assert json.loads(p.stdout)['x']==dict(type='integer',value='1')
 else: assert not p.stdout
for s in ['[a.b]\n[a]\nb.c=1','[[a.b]]\n[a]\nb.c=1']:
 try: loads(s)
 except ValueError: pass
 else: raise AssertionError(s)
print('Passed 3 CLI and 2 additional namespace checks')
