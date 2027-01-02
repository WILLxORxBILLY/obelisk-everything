import os,sys,hashlib,zipfile,tarfile,gzip,csv,io,shutil,datetime
root,S=sys.argv[1],sys.argv[2]
X=os.path.join(S,'x'); csv.field_size_limit(10**9)
out=csv.writer(open(os.path.join(S,'all.tsv'),'w',newline=''),delimiter='\t',lineterminator='\n')
err=open(os.path.join(S,'errors.txt'),'w')
out.writerow('container path size sha256 member_date disk'.split())
n=0
def h(p):
    d=hashlib.sha256()
    with open(p,'rb') as f:
        for b in iter(lambda:f.read(1<<20),b''): d.update(b)
    return d.hexdigest()
seen={}
def arch(disk,label,sha,depth):
    global n
    if sha in seen: err.write(f'DUPARCHIVE\t{label}\t{seen[sha]}\n'); return
    seen[sha]=label
    if depth>6: err.write(f'DEPTH\t{label}\n');return
    n+=1; d=os.path.join(X,'%05d'%n); 
    low=disk.lower()
    try:
        if zipfile.is_zipfile(disk):
            os.makedirs(d); z=zipfile.ZipFile(disk)
            for i in z.infolist():
                if i.is_dir(): continue
                if i.flag_bits&1: err.write(f'ENCRYPTED\t{label}\t{i.filename}\n'); continue
                try: q=z.extract(i,d)
                except Exception as e: err.write(f'MEMBER\t{label}\t{i.filename}\t{e!r}\n'); continue
                rec(q,label,i.filename,'%04d-%02d-%02d'%i.date_time[:3],depth)
        elif tarfile.is_tarfile(disk):
            os.makedirs(d); t=tarfile.open(disk)
            for i in t:
                if not i.isfile(): continue
                try: t.extract(i,d,filter='data')
                except Exception as e: err.write(f'MEMBER\t{label}\t{i.name}\t{e!r}\n'); continue
                rec(os.path.join(d,i.name),label,i.name,datetime.datetime.utcfromtimestamp(i.mtime).strftime('%Y-%m-%d'),depth)
        elif low.endswith('.gz'):
            os.makedirs(d); q=os.path.join(d,os.path.basename(disk)[:-3])
            with gzip.open(disk) as f,open(q,'wb') as g: shutil.copyfileobj(f,g)
            rec(q,label,os.path.basename(q),'',depth)
        else: err.write(f'UNKNOWN\t{label}\n')
    except Exception as e: err.write(f'ARCHIVE\t{label}\t{e!r}\n')
def rec(p,cont,path,date,depth):
    if os.path.islink(p) or not os.path.isfile(p): return
    s=h(p); out.writerow([cont,path.replace('\t',' ').replace('\n',' '),os.path.getsize(p),s,date,p])
    if p.lower().endswith(('.zip','.gz','.tgz','.tar','.xz','.bz2')): arch(p,(cont+'!' if cont else '')+path,s,depth+1)
for dp,dn,fn in os.walk(root):
    dn[:]=sorted(x for x in dn if x!='.git' and not x.endswith('.parts'))
    for f in sorted(fn):
        p=os.path.join(dp,f); rec(p,'',os.path.relpath(p,root),'',0)
