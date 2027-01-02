import zipfile,glob,sys
fs=sorted([f for f in glob.glob('*') if not f.endswith('.zip') and f!='obl']+glob.glob('obl/*'))
with zipfile.ZipFile('nine-roles-replay.zip','w',zipfile.ZIP_DEFLATED) as z:
    for n,f in [('nine-roles/'+f,f) for f in fs]+[('nine-roles/all-seeds-shortest-replay.json',sys.argv[1]),('nine-roles/PClosure.lean','../primitive-closure/Closure.lean')]:
        i=zipfile.ZipInfo(n,(2027,1,1,0,0,0)); i.external_attr=(0o755 if n.endswith('.sh') else 0o644)<<16; i.compress_type=zipfile.ZIP_DEFLATED; z.writestr(i,open(f,'rb').read())
