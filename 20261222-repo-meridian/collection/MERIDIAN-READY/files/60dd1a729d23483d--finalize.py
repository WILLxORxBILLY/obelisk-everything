p='/project/toml_parser.py'
s=open(p).read()
s='#!/usr/bin/env python3\n"""Standalone TOML 1.0 to tagged JSON; Python 3.11 standard library only."""\n'+s
old="            if not isinstance(t, Table) or t.state == 'sealed': self.bad('dotted key conflict')"
s=s.replace(old,old+"\n            if t.state == 'implicit': t.state = 'dotted'")
open(p,'w').write(s)
