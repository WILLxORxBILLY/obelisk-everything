p='/project/toml_parser.py'
s=open(p).read()
s=s.replace("if not isinstance(t, Table) or t.state == 'sealed': self.bad('dotted key conflict')", "# A dotted key defines its parent namespaces; header-defined or\n            # inline namespaces cannot be defined again this way.\n            if not isinstance(t, Table) or t.state in ('sealed', 'explicit'):\n                self.bad('dotted key conflict')")
open(p,'w').write(s)
