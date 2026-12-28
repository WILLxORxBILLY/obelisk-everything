import zipfile, sys, os, hashlib, json
zp, dest = sys.argv[1], sys.argv[2]
os.makedirs(dest, exist_ok=False)
z = zipfile.ZipFile(zp)
out=[]
for i in z.infolist():
    n=i.filename
    if n.startswith('/') or '..' in n.split('/') or '\\' in n or ':' in n:
        print('REJECT', n); continue
    if i.is_dir(): continue
    # reject symlinks
    if (i.external_attr>>16) & 0o170000 == 0o120000:
        print('REJECT symlink', n); continue
    data=z.read(i)
    p=os.path.join(dest,n)
    os.makedirs(os.path.dirname(p),exist_ok=True)
    with open(p,'wb') as f: f.write(data)
    out.append((hashlib.sha256(data).hexdigest(), len(data), n))
print(len(out), sum(o[1] for o in out))
with open(dest+'.members.tsv','w') as f:
    for o in out: f.write('%s\t%d\t%s\n'%o)
