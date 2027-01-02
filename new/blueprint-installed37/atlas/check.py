from pathlib import Path
import json,sys,os,shutil,subprocess
p=Path(__file__).resolve().parent
g=p.parent/'generated'
a=json.loads((g/'install.json').read_text())
D={k:{'clique':a[k]['clique']} for k in 'EU'}
D['parts']=json.loads((g/'partitions.json').read_text())
src=(p/'page.html').read_text().replace('DATA_JSON',json.dumps(D,separators=(',',':')))
if '--write' in sys.argv:(p/'index.html').write_text(src)
assert src==(p/'index.html').read_text()
if '--browser' in sys.argv:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        q=b.new_page()
        errors=[];q.on('pageerror',lambda e:errors.append(str(e)))
        q.set_content(src)
        result=q.evaluate("""()=>{
            let tests=0
            for(const bank of ['E','U']){
             $('bank').value=bank;reset()
             for(const [part,delays] of data.parts){
              P=part;S=delays
              for(let k=0;k<7;k++){
               T=[];Z=P.map(()=>X)
               for(let i=0;i<7;i++)step((k+i)%7,false)
               if(T.reduce((s,t)=>s+t.f,0)!==new Set(P).size)throw Error('count')
               if(T.findIndex((t,i)=>i&&t.f)+1!==S[k])throw Error('deadline')
               while(T.length)undo(false)
               if(Z.some(x=>x!==X))throw Error('undo')
               tests++
              }
             }
            }
            choose(1);return tests}""")
        assert result==12278
        for w in (320,390,768,1280):
            q.set_viewport_size(dict(width=w,height=1050))
            q.click('#last')
            for _ in range(7):q.click('#go')
            assert 'offer 7' in q.inner_text('#status')
            if '--shots' in sys.argv and w in (390,1280):q.screenshot(path=Path(os.environ['TMPDIR'])/'shots'/('lab'+str(w)+'.png'),full_page=True)
            q.click('#undo');assert q.inner_text('#count')=='1'
            q.click('#all');q.click('#sweep');assert q.inner_text('#count')=='7'
            q.click('#one');q.click('#sweep');assert 'one resident' in q.inner_text('#status')
            q.click('#last');q.click('#stall');q.click('#stall');assert q.inner_text('#live')=='1 / 2'
            assert q.evaluate("document.documentElement.scrollWidth<=innerWidth"),w
        assert not errors,errors
        b.close()
        print(result,'seven-offer traces and exact inverse passes across two banks, four widths')

