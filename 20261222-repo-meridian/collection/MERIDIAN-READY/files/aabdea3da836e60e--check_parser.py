from toml_parser import loads

valid = [
'', '# comment', 'a=1', 'a=-0', 'a=0xff', 'a=1_000',
'a=1e+02', 'a=-0.0', 'a=+inf', 'a=nan',
'a=""', "a='hi'", '"" = "x"', 'a.b.c=1\na.b.d=2',
'a=[1, "two", true, [], {},]\n',
'a=[\n# hi\n1,# comment\n2\n]',
'a={x=1,y.z=2,y.q=3}',
'a="""\nhi\nthere"""', "a='''\nhi\nthere'''",
'a="""a\\  \n  b"""', 'a="""a"""""',
'a=1979-05-27T07:32:00Z', 'a=1979-05-27 07:32:00.123-07:00',
'a=1979-05-27', 'a=07:32:00.999999999',
'[a.b]\nx=1\n[a]\ny=2',
'[[a]]\nx=1\n[a.b]\ny=2\n[[a]]\nx=2\n[a.b]\ny=3',
'a.b=1\n[a.c]\nx=2', 'a="x"\r\nb=2\r\n',
]
invalid = [
'a=', 'a=01', 'a=+0xff', 'a=1_', 'a=_1', 'a=1__2',
'a=1.', 'a=.1', 'a=1e', 'a=1e_2', 'a=TRUE', 'a=null',
'a=1\na=2', '[a]\n[a]', 'a.b=1\n[a]',
'a={}\na.b=1', 'a={b={}}\na.b.c=2',
'a=[]\n[[a]]', 'a=[{}]\n[a.b]',
'a={x=1,}', 'a={\nx=1}', 'a={x=1 # no\n}',
'a=[1 2]', 'a=[,]', 'a=1 b=2', '\ufeffa=1',
'a="\\x00"', 'a="\\uD800"', 'a="\\U00110000"',
'a="a\nb"', 'a="\x7f"', '#\x00', 'a=1\r',
'a=2023-02-29', 'a=24:00:00', 'a=12:60:00',
'a=2000-01-01T00:00:00+24:00', 'a=2000-01-01T00:00:00zjunk',
'[a.b]\n[a]\nb.c=1',
]
failures=[]
for expected, cases in [(True, valid), (False, invalid)]:
    for text in cases:
        try:
            loads(text)
            actual=True
        except (ValueError, RecursionError):
            actual=False
        if actual != expected:
            failures.append((expected,text))
for item in failures:
    print('FAIL',repr(item))
print(f'{len(valid)+len(invalid)-len(failures)}/{len(valid)+len(invalid)} checks passed')
raise SystemExit(bool(failures))
