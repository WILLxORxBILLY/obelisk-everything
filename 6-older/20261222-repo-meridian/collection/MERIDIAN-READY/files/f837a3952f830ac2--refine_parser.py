from pathlib import Path
p = Path('/project/toml_parser.py')
s = p.read_text()
old = "            if not isinstance(table, Table) or table.kind == 'sealed': self.fail('Cannot extend value')"
new = """            if not isinstance(table, Table) or table.kind in ('sealed', 'explicit'):
                self.fail('Cannot redefine table through dotted key')
            # Dotted keys define their intermediate tables, including implicit
            # parents previously introduced by a deeper table header.
            table.kind = 'dotted'"""
assert old in s
p.write_text(s.replace(old, new))

