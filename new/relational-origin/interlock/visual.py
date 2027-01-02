"""Run against a local standalone build with all network access disabled."""
import os,sys,json,shutil,csv,tempfile
from pathlib import Path
from playwright.sync_api import sync_playwright
screens='--screens'in sys.argv
data=json.load(open('pair.json'))
def fits():
    assert p.evaluate("document.documentElement.scrollWidth<=innerWidth+1")
    assert p.evaluate("""[...document.querySelectorAll('svg text')].every(t=>{
        let b=t.getBoundingClientRect(),r=t.ownerSVGElement.getBoundingClientRect();
        return b.left>=r.left-1&&b.right<=r.right+1&&b.bottom<=r.bottom+1&&b.top>=r.top-1})""")
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
    p=b.new_page(offline=True,viewport=dict(width=1280,height=790),reduced_motion='reduce')
    p.set_default_timeout(4300)
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    for k in ['orbit','charts']:
        p.set_content('<style>body{margin:0}</style>'+Path('../evidence/joint-'+k+'.svg').read_text())
        if screens:p.screenshot(path='/workspace/scratch/p89/'+k+'.png')
        fits()
        assert p.evaluate("""()=>{let a=[...document.querySelectorAll('text')].map(t=>t.getBoundingClientRect());return !a.some((s,i)=>a.slice(i+1).some(t=>s.right>t.left&&s.left<t.right&&s.bottom>t.top&&s.top<t.bottom))}""")
    p.set_content(Path('../interlock.html').read_text())
    if screens:p.screenshot(path='/workspace/scratch/p89/lab.png',full_page=True)
    assert not errors,errors
    for t,d in data.items():
        p.select_option('#bank',t)
        for j,v in enumerate(d['cuts']):
            p.evaluate("n=>document.querySelector('#strip').children[n].click()",j)
            x=p.evaluate("""()=>[document.querySelector('#pos').value,document.querySelector('#flag').innerText,
              document.querySelector('#fields').querySelectorAll('circle[fill=white]').length,document.querySelector('#diff').innerText]""")
            assert int(x[0])==j and x[1].endswith(('Y'if v['owner']else 'X')+' takes actor '+str(v['k']))and x[2]==(4 if v['owner']else 8)
            assert x[3].endswith('= '+str(v['d']))
            fits()
        with p.expect_download()as dl:p.click('#csv')
        with open(dl.value.path())as f:out=list(csv.DictReader(f))
        assert len(out)==49 and all(int(u['k'])==v['k']and int(u['case_weight'])==2+4*v['owner']for u,v in zip(out,d['cuts']))
    p.click('#next');assert p.input_value('#pos')=='0'
    p.click('#prev');assert p.input_value('#pos')=='48'
    p.click('#grid [data-i="7"] rect');p.click('#block');assert p.input_value('#pos')=='14'
    p.click('#play');p.wait_for_function('document.querySelector("#pos").value!="14"');p.click('#play')
    p.click('#home')
    for width in [1024,820,390,320]:
        p.set_viewport_size(dict(width=width,height=824));fits()
        for mode in ['safe','unsafe']:
            p.click('#'+mode)
            for i in range(4):
                p.evaluate("v=>{let e=document.getElementById('pause');e.value=v;e.dispatchEvent(new Event('input'))}",i)
                assert ('False grant' in p.inner_text('#result'))==(mode=='unsafe'and i==3)
        if screens and width==390:p.screenshot(path='/workspace/scratch/p89/small.png',full_page=True)
    assert not errors,errors
    b.close()
print('Offline Chromium: 98 displayed states, two CSV exports, two vector plates, navigation, delayed reads, widths 320..1280 OK')
