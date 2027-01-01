"""Package both exact explorers, an independent rank view and pinned source links."""
from pathlib import Path
import json,sys,hashlib
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parent
get=lambda p:(root/p).read_text()
read=lambda p:json.loads(get(p))
repo='https://github.com/WILLxORxBILLY/obelisk-everything/blob/b3af8caa409c187418ae441ecfaeafc6991879bc/new/fork-beal/after/controller22/'
def write(p,b):
    if '--write' in sys.argv:(root/p).write_bytes(b)
    assert (root/p).read_bytes()==b
    print(p,len(b),hashlib.sha256(b).hexdigest())
def page(k):
    src=get(k+'/index.html')
    if k=='circuit':
        src=src.replace('href="../atlas/index.html"','href="#" onclick="parent.view(0);return false"')
    return src.replace('<head>','').replace('<meta charset','<base target="_blank" href="'+repo+k+'/"><meta charset',1).replace('href="#map"','href="#" onclick="document.getElementById(\'map\').scrollIntoView();return false"')
pack=lambda x:json.dumps(x,separators=(',',':')).replace('</','<\\/')
charts=read('sweep/sweep.json')['charts']
body=get('explorer.template').replace('@BASE@',repo).replace('@DATA@',pack(dict(charts=charts,states=read('rows.json')['states']))).replace('@PAGES@',pack([page(k)for k in ['atlas','circuit']]))
write('explorer.html',body.encode())
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport={'width':1320,'height':920})
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(body)
    js=p.evaluate
    assert not errors,errors
    assert js('active')==1
    assert js('frames[1].contentDocument.getElementById("state").value')=='4'
    js('view(0);frames[0].contentWindow.selectState(6,2);view(1)')
    assert js('[i,a]')==[6,2]
    js('frames[1].contentDocument.getElementById("go").click();view(0)')
    assert js('[i,a]')==[6,2]
    js('view(2)')
    assert js('high')==max(max(sum(n for a,b,n,k in c['pairs'] if a+b==v) for v in range(100)) for c in charts)
    for j,c in enumerate(charts):
        p.select_option('#chart',str(j))
        assert js('Object.values(totals(chart())).reduce((a,b)=>a+b)')==1048576
        for x,y,n,k in c['pairs']:
            js('setKey('+str(k)+')')
            assert js('compute(chart(),os.map((_,i)=>+document.getElementById("f"+i).value))')==[x,y]
            assert js('document.querySelector("#hist button[aria-pressed=true]").dataset.p')==str(x+y)
        assert js('Array.from(document.querySelectorAll(".track")).every(t=>Math.abs(t.firstChild.offsetWidth-t.offsetWidth*totals(chart())[t.parentNode.dataset.p]/high)<1)')
    p.select_option('#chart','1')
    p.click('#result button')
    assert js('frames[1].contentDocument.querySelector("#design option:checked").textContent')=='opt11'
    js('view(2)')
    write('prices.png',p.screenshot(full_page=True))
    for w in [1380,1024,768,360,320]:
        p.set_viewport_size(dict(width=w,height=920))
        for i in [0,1,2]:
            js('view('+str(i)+')')
            assert js('document.documentElement.scrollWidth<=innerWidth'),(w,i)
    assert not errors,errors
    print('PASS',sum(len(c['pairs'])for c in charts),'rank pairs, totals, bars, cross-view transition and refusal, 5 widths')
    b.close()
