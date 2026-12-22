from toml_parser import loads, Error
count = 0

def check(source, valid, expected=None):
    global count
    count += 1
    try: result = loads(source)
    except Error:
        assert not valid, ('rejected',source)
        return
    assert valid, ('accepted',source)
    if expected is not None: assert result == expected, (source,result,expected)

# Header-defined namespaces cannot subsequently be redefined with dotted keys.
for s in [
    '[a.b]\n[a]\nb.c=1',
    '[a.b.c]\n[a]\nb.c.d=1',
    '[a.b.c]\n[a]\nb.d=1\n[a.b]',
    'a.b.c=1\n[a.b]',
    '[a]\nb.c=1\n[a.b]',
    'a={b.c=1}\n[a.b]',
    '[[a]]\nb={}\n[a.b.c]',
    '[[a.b]]\n[a]\nb.x=1',
]: check(s,False)
for s in [
    '[a.b.c]\n[a]\nb.d=1',
    'a.b.c=1\na.b.d=2\n[a.b.e]\nx=3',
    '[a.b.c]\n[a.b]\nx=1\n[a]\ny=2',
    '[[a]]\n[a.b]\nx=1\n[[a]]\n[a.b]\nx=2',
    '[[a.b]]\nx=1\n[[a.b]]\nx=2\n[a]\ny=3',
    '[[a]]\n[[a.b]]\nx=1\n[[a]]\n[[a.b]]\nx=2',
    'a={b.c=1,b.d=2}',
    'a={b="""\nx\n"""}',
]: check(s,True)

# All ASCII controls in each string form and comments.
for n in list(range(32))+[127]:
    c=chr(n)
    for quote in ['"',"'",'"""',"'''"]:
        check('x='+quote+'a'+c+'b'+quote, n==9 or (n==10 and len(quote)==3))
    check('#a'+c+'b',n in (9,))  # LF introduces an invalid bare key b.
for quote in ['"',"'",'"""',"'''"]:
    for c in ['é','😀','\u0085','\u2028','\ufeff','\uffff']:
        check('x='+quote+c+quote,True,{'x':{'type':'string','value':c}})
for escape, val in [('b','\b'),('t','\t'),('n','\n'),('f','\f'),('r','\r'),('"','"'),('\\','\\'),('u0000','\0'),('U0010FFFF','\U0010ffff')]:
    check('x="\\'+escape+'"',True,{'x':{'type':'string','value':val}})
for escape in ['a','v','e','/','x20','u123','uZZZZ','uDFFF','UFFFFFFFF','U00110000']:
    check('x="\\'+escape+'"',False)
for q in ['"',"'"]:
    for n in range(3,6): check('x='+q*3+'a'+q*n,True,{'x':{'type':'string','value':'a'+q*(n-3)}})
    check('x='+q*3+'a'+q*6,False)

for token in ['0','-0','+0','123','1_2_3','0xDE_AD','0o7_5_5','0b1_0','1.0','-0.0','1e+02','1e0_2','1_2.3_4e5_6','inf','-inf','+nan']:
    check('x='+token,True)
for token in ['00','+01','0_0','_1','1_','1__0','0x_1','0x','-0o1','0b2','0o8','0Xff','1.e2','.0','1e+','1e_1','1.0_','INF','NaN','1f','１２','١']:
    check('x='+token,False)
for token in ['2000-02-29','0001-01-01','9999-12-31','23:59:59.123456789','2000-01-01t00:00:00z','2000-01-01 00:00:00+23:59','2000-01-01T00:00:00-00:00']:
    check('x='+token,True)
for token in ['0000-01-01','2001-02-29','2000-00-01','2000-01-00','2000-1-01','1:00:00','00:00','00:00:60','00:00:00Z','2000-01-01  00:00:00','2000-01-01T00:00:00+1:00','2000-01-01T00:00:00.']:
    check('x='+token,False)
print('Passed',count,'extended checks')
