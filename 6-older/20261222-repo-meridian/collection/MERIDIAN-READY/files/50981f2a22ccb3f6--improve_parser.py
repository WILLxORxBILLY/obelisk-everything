from pathlib import Path
p = Path('/project/toml_parser.py')
s = p.read_text()
s = s.replace("            if table.kind == 'implicit': table.kind = 'dotted'", "            # Dotted keys may extend dotted or implicit namespaces, but\n            # cannot redefine a namespace already declared by a header.\n            if table.kind == 'explicit': self.fail('Cannot redefine explicit table with dotted key')\n            if table.kind == 'implicit': table.kind = 'dotted'")
p.write_text(s)
