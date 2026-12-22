from toml_parser import Parser
valid=['','a=1','a.b.c=1\na.b.d=2','[a.b]\nx=1\n[a]\ny=2','a=[1,\n2,]','a=0xDEAD_BEEF','a=1979-05-27 07:32:00Z','a=07:32:00.123']
invalid=['a=01','a=1_','a=+0x1','a=1.','a=.1','a=truex','a=1\na=2','a={x=1,}','a={x=1\n}','a=1979-02-30','a=24:00:00','a=1\r','a.b=1\n[a]','a={}\n[a.b]','a=[]\n[[a]]','[a]\n[a]']
for s in valid: Parser(s).parse()
for s in invalid:
 try: Parser(s).parse()
 except ValueError: continue
 raise AssertionError(s)
print('Passed 24 local cases')
