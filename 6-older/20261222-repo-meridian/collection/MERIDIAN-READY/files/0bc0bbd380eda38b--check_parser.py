from toml_parser import loads
valid=['','# comment\n','x=1','x=-0','x=0xdead_beef','x=1_000.2_3e+4','x=true','x="hello\\nworld"',"x='literal\\text'",'x="""\nhello\nworld"""',"x='''\na\nb'''",'x="\\u0041\\U0001F600"','x=[1,"two",true,]\n','x=[\n#c\n1,\n2\n]','x={a=1,b.c=2,b.d=3}','[a.b]\nx=1\n[a]\ny=2','a.b=1\na.c=2','[[a]]\nx=1\n[[a]]\nx=2\n[a.b]\ny=3','x=1979-05-27T07:32:00Z','x=1979-05-27 07:32:00.123-07:00','x=1979-05-27','x=07:32:00.123','"" = 1','x="""a"""""','x="""a\\  \n  b"""','x=1\r\n#c\r\n']
invalid=['x=01','x=+0x1','x=1_','x=1__0','x=.1','x=1.','x=1e','x=True','x=null','x=','x=1 x=2','x=1\nx=2','[a]\n[a]','a.b=1\n[a]','a={b=1}\na.c=2','x={a=1,}','x={\na=1}','x=[1 2]','x="\\q"','x="\\uD800"','x="a\nb"','x=2023-02-29','x=24:00:00','x=2000-01-01T00:00:00+24:00','x=1\r','\ufeffx=1','[a\n]','x="""abc','x="a\x7f"','#\x01','a=[]\n[[a]]','a.b=1\n[a.b]','x={a={b=1},a.c=2}','x=12:34:56x123']
for s in valid:
 try: loads(s)
 except Exception as e: raise AssertionError(('valid rejected',repr(s),str(e)))
for s in invalid:
 try: loads(s)
 except ValueError: pass
 else: raise AssertionError(('invalid accepted',repr(s)))
assert loads('x=1\ny=true\nz=1979-05-27T07:32:00z')=={'x':{'type':'integer','value':'1'},'y':{'type':'bool','value':'true'},'z':{'type':'datetime','value':'1979-05-27T07:32:00Z'}}
print('Passed',len(valid),'valid,',len(invalid),'invalid, and tagged output check')
