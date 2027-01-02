import json,subprocess,sys,tempfile,time,statistics,resource
from pathlib import Path
items=['one','raw64','symbol','split']
records=[]
with tempfile.TemporaryDirectory() as tmp:
    for i in range(4):
        for name in items[i:]+items[:i]:
            path=Path(tmp)/(name+str(i))
            start=time.perf_counter()
            t=json.loads(subprocess.check_output([sys.executable,'-I','-S','deploy/build.py',name,'deploy/raw.bin',path]))
            t['wall']=time.perf_counter()-start
            if name!='raw64':assert (path/(name+'.h')).read_bytes()==Path('timings/'+name+'.h').read_bytes()
            records.append(t)
    med={k:statistics.median(t['wall'] for t in records if t['mode']==k) for k in items}
    print(med)
    Path(sys.argv[1]).write_text(json.dumps(dict(records=records,median=med),indent=1)+'\n')
