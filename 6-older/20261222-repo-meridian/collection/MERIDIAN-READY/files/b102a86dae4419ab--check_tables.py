from toml_parser import loads, TOMLError
invalid = ['[a.b]\nx=1\n[a]\nb.y=2', '[a.b.c]\nx=1\n[a]\nb.y=2\n[a.b]\nz=3', '[a.b]\n[a]\nb.c.d=1']
valid = ['[a.b.c]\nx=1\n[a]\nb.y=2', '[a]\nb.c=1\nb.d=2', '[a.b]\nx=1\n[a]\nc.y=2', '[[a]]\nb.x=1\n[[a]]\nb.x=2', '[a.b.c]\nx=1\n[a.b]\ny=2\n[a]\nz=3']
for text in invalid:
    try: loads(text)
    except TOMLError: pass
    else: raise AssertionError(('invalid accepted', text))
for text in valid: loads(text)
print('Passed 8 table-definition regressions')

