import sys,re,zlib
data=open(sys.argv[1],'rb').read()
out=[]
for m in re.finditer(rb'stream\r?\n(.*?)\r?\nendstream',data,re.S):
    s=m.group(1)
    try: d=zlib.decompress(s)
    except Exception: continue
    if b'TJ' not in d and b'Tj' not in d: continue
    line=[]
    for t in re.finditer(rb'\[(.*?)\]\s*TJ|\((.*?)\)\s*Tj|(T\*|Td|TD|Tm|ET)',d,re.S):
        if t.group(1) is not None:
            parts=re.findall(rb'\(((?:\\.|[^\\)])*)\)|(-?\d+\.?\d*)',t.group(1))
            for p,n in parts:
                if p: line.append(p)
                elif n and float(n)<-200: line.append(b' ')
        elif t.group(2) is not None: line.append(t.group(2))
        else: line.append(b'\n' if t.group(3)!=b'Tm' else b' ')
    txt=b''.join(line).replace(b'\\(',b'(').replace(b'\\)',b')')
    out.append(txt.decode('latin-1'))
print('\n'.join(out))
