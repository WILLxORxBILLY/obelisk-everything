p='/project/toml_parser.py'
s=open(p).read()
s=s.replace('        return child\n    def assign', "        if dotted:\n            if child.defined: self.error('Cannot redefine explicit table with dotted key')\n            child.dotted=True\n        return child\n    def assign")
open(p,'w').write(s)
p='/project/check_parser.py'
s=open(p).read().replace('for text in valid:', "invalid += ['[a.b]\\n[a]\\nb.x=1', '[a.b.c]\\n[a]\\nb.x=1\\n[a.b]']\nfor text in valid:")
open(p,'w').write(s)
