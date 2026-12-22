p='/project/toml_parser.py'
s=open(p,newline='').read()
out=[]
quote=None
for c in s:
    if quote:
        if c==quote: quote=None; out.append(c)
        elif ord(c)<32: out.append({10:r'\n',13:r'\r',9:r'\t',8:r'\b',12:r'\f'}.get(ord(c),c))
        else: out.append(c)
    else:
        if c in ('"',"'"): quote=c
        out.append(c)
s=''.join(out)
s=s.replace("(.[0-9]+)?", "(\\.[0-9]+)?")
s=s.replace("frac = r'.[0-9]", "frac = r'\\.[0-9]")
s=s.replace("[^ \\t\\r\\n,]#}]*", "[^ \\t\\r\\n,\\]#}]*")
open(p,'w').write(s)
