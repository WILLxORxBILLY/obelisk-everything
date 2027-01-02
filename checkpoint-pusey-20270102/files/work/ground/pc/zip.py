import zipfile,glob,sys
fs=sorted(['README.md','Closure.lean','Closure.log','ThreeHits.lean','ThreeHits.log','battery.py','battery.log','battery.json','plates.py','ATLAS.html','replay.sh','SHA256SUMS']+glob.glob('PLATE-*.svg')+glob.glob('obl/*'))
with zipfile.ZipFile('primitive-closure-replay.zip','w',zipfile.ZIP_DEFLATED) as z:
    for n,f in [('primitive-closure/'+f,f) for f in fs]+[('primitive-closure/packet.csv',sys.argv[1])]:
        i=zipfile.ZipInfo(n,(2027,1,1,0,0,0)); i.external_attr=(0o755 if n.endswith('.sh') else 0o644)<<16; i.compress_type=zipfile.ZIP_DEFLATED; z.writestr(i,open(f,'rb').read())
