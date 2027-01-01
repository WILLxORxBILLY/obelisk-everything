from pathlib import Path
import json, contextlib, io, runpy
with contextlib.redirect_stdout(io.StringIO()):
    amp=runpy.run_path('descent/audit.py')['amp']
payload={k:json.loads(Path(f).read_text()) for k,f in [('certificate','certificate.json'),('roster','roster.json'),('native','native/evidence.json')]}
payload['bell']=[[[str(amp(psi,q,same)) for q in range(len(psi)**2)]for same in [True,False]]for psi in [[(1,0),(2,0),(2,0),(0,3)],[(1,0),(0,1)]]]
out=Path('lab.html').read_text().replace('__DATA__',json.dumps(payload,separators=(',',':'),sort_keys=True).replace('<','\\u003c')).replace('__CODE__',Path('lab.js').read_text())
Path('index.html').write_text(out)
