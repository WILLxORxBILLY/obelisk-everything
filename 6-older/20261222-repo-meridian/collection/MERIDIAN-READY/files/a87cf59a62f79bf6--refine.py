from pathlib import Path
p=Path('/project/toml_parser.py')
s=p.read_text().replace("if not isinstance(table, Table) or table.frozen: self.fail('Cannot extend value')", "if not isinstance(table, Table) or table.frozen: self.fail('Cannot extend value')\n            if table.kind == 'implicit': table.kind = 'dotted'")
p.write_text(s)
# Leave regression checks read-only after the initial source repair.
p=Path('/project/local_checks.py')
s=p.read_text()
a=s.index('s=p.read_text()')
b=s.index("sys.path.insert", a)
s=s[:a]+s[b:]
s=s.replace("invalid = [", "invalid = ['[a.b.c]\\n[a]\\nb.d=1\\n[a.b]',")
p.write_text(s)
