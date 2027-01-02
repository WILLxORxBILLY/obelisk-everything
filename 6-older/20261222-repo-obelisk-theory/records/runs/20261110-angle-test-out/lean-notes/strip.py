import sys,re
def strip(src):
    """Return (code_only, mask) where comments/docstrings are replaced by spaces (newlines kept)."""
    out=[];i=0;n=len(src);depth=0
    instr=False
    while i<n:
        c=src[i]
        if depth==0 and not instr:
            if src.startswith('/-',i):
                depth=1; out.append('  '); i+=2; continue
            if src.startswith('--',i):
                j=src.find('\n',i); j=n if j<0 else j
                out.append(' '*(j-i)); i=j; continue
            if c=='"':
                instr=True; out.append(c); i+=1; continue
            out.append(c); i+=1; continue
        if instr:
            if c=='\\': out.append(src[i:i+2]); i+=2; continue
            if c=='"': instr=False
            out.append(c); i+=1; continue
        # in block comment
        if src.startswith('/-',i): depth+=1; out.append('  '); i+=2; continue
        if src.startswith('-/',i): depth-=1; out.append('  '); i+=2; continue
        out.append('\n' if c=='\n' else ' '); i+=1
    return ''.join(out)
if __name__=='__main__':
    for f in sys.argv[1:]:
        sys.stdout.write(strip(open(f).read()))
