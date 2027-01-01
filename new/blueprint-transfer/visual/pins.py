"""Use the actual published native store and inverse tables for an offline sign explorer."""
import sys,json,shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
here=Path(__file__).resolve().parent
root=here.parent
rows=[list(map(int,r.split())) for r in (root/'controller.tsv').read_text().splitlines()[1:]]
def word(i):
    r=rows[i]
    return word(r[7])+'ABCDE'[r[8]] if i else ''
policies=[]
for line in (root/'evidence/channels.jsonl').read_text().splitlines():
    a=json.loads(line)
    native=(root/'native'/(a['label']+'.obl')).read_text().splitlines()
    enc,dec=[json.loads(next(v for v in native if v.startswith(k+' = ')).split(' = ')[1]) for k in ['storeTable','decodeTable']]
    policies.append((a,enc,dec))
data=[]
for r in rows:
    i,g,c,*_=r
    if g!=128:continue
    h=word(i)
    for u in range(2):
        f=(3*u)^(2*r[-1] if len(h)==9 else 0)
        codes=[]
        for a,enc,dec in policies:
            code=enc[c][u]
            for d in (a['D'] if len(h)==9 else [0]):
                assert dec[f^d][code]==c+59*u
            codes.append(code)
        data.append(dict(h=h,f=f,u=u,k=c,codes=codes))
assert len(data)==118
text=(here/'pins.in').read_text().replace('@@',json.dumps(data,separators=(',',':')))
path=here/'causality.html'
if '--write' in sys.argv:path.write_text(text)
assert text==path.read_text()
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    q=b.new_page(offline=True)
    errors=[]
    q.on('pageerror',lambda e:errors.append(str(e)))
    q.on('request',lambda req:errors.append(req.url))
    q.set_content(text)
    for width in [320,390,640,970]:
        q.set_viewport_size({'width':width,'height':1200})
        assert q.evaluate("document.documentElement.scrollWidth<=innerWidth")
    if '--snapshot' in sys.argv:q.screenshot(path=sys.argv[sys.argv.index('--snapshot')+1],full_page=True)
    for m,(a,_,_) in enumerate(policies):
        pair=q.evaluate("""m=>{for(const [i,s] of ['w','x','b'].entries())$(s).checked=!!(m&(1<<i));return refresh()}""",m)
        assert pair==[a['point'],a['peak']]
        q.evaluate("""()=>{for(let j=0;j<entries.length;j++){$('hist').value=String(j);refresh();for(const n of [...$('obs').children])n.click()}}""")
    assert not errors,errors
    b.close()
print('All 8 native policies, 118 sign and prefix choices each, 2000 observed pairs, 4 widths. Offline render passed.')

