p='/project/toml_parser.py'
s=open(p).read().replace("  for k in ks[:-1]: t=self.descend(t,k,'dotted')", "  for k in ks[:-1]:\n   if k in t and (isinstance(t[k],AoT) or isinstance(t[k],Table) and t[k].kind=='explicit'): self.fail()\n   t=self.descend(t,k,'dotted'); t.kind='dotted'")
s='"""Standalone TOML 1.0 parser with tagged JSON stdin/stdout interface."""\n'+s
open(p,'w').write(s)
