"""Render the exact atlas and check displayed values on all prefixes, horizons and endings."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,hashlib,json
root=Path(__file__).resolve().parent
d=json.loads((root/'traces.json').read_text())
r=d['raw']
errors=[]
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport=dict(width=1390,height=1050))
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content((root/'index.html').read_text())
    p.evaluate('document.fonts.ready')
    assert not errors,errors
    print('Chromium',b.version)
    plate=p.screenshot(full_page=True,animations='disabled')
    if '--write'in sys.argv:(root/'plate.png').write_bytes(plate)
    assert (root/'plate.png').read_bytes()==plate
    print('plate.png',len(plate),hashlib.sha256(plate).hexdigest())
    js=p.evaluate
    assert js('[a,b,s,h,k]')==[4,119,'EBDDC',5,5]
    assert '164' in p.locator('#proof').inner_text()
    assert p.locator('.hit').all_text_contents()==['0','1']
    for j,c in enumerate(d['counts']):
        p.locator('#bars button').nth(j).click()
        assert js('h')==j
        assert js("Array.from(document.querySelectorAll('#grid button')).map(u=>+u.dataset.n)")==[x['counts'][j]for x in d['states']]
        assert 'Split' in p.locator('#status').inner_text()if j==5 else 'Together' in p.locator('#status').inner_text()
    print('PASS 6 horizons × 85 IDs and first collision')
    traces=js("""()=>{
     const ans=[]
     for(const z of S){
      state(z.id)
      if(el('grid').querySelector('button[aria-pressed=true]').textContent!==String(z.id))throw Error(z.id)
      for(const l of z.ids){
        a=l;b=z.ids[0]
        for(const t of Object.keys(R[l].paths)){
         ending(t)
         if(el('l').value!=a||el('r').value!=b||el('suffix').value!==s)throw Error('selector')
         const rows=[...el('trace').rows].filter(rt=>rt.cells.length===7).map(rt=>[...rt.cells].map(v=>v.textContent))
         ans.push([a,b,s,rows])
        }
      }
     }
     return ans
    }""")
    assert len(traces)==440
    for l,t,s,rows in traces:
        ref=[]
        for i,(a,bx)in enumerate(zip(r[l]['paths'][s],r[t]['paths'][s],strict=True)):
            x,y=r[a],r[bx]
            assert (x['g'],x['h'])==(y['g'],y['h'])
            ref.append(list(map(str,[str(i+1)+' '+s[i],x['g'],'—' if s[i]=='E' else x['h'],x['rank'],x['inc'],y['rank'],y['inc']])))
        assert ref==rows
    print('PASS 440 prefix/completion traces,',sum(len(t[3]) for t in traces),'step rows')
    p.click('#reset')
    for w in [1390,1040,1024,768,360,320]:
        p.set_viewport_size(dict(width=w,height=1024))
        assert js("""[...document.querySelectorAll('.track')].every((t,i)=>Math.abs(t.firstChild.getBoundingClientRect().width-t.getBoundingClientRect().width*D.counts[i]/231)<.1)""")
        assert js('document.documentElement.scrollWidth<=innerWidth'),w
        assert js("""[...document.querySelectorAll('section, .hrow, #grid button, table, #proof')].every(e=>e.scrollWidth<=e.offsetWidth+1)"""),w
        js("document.querySelectorAll('details').forEach(z=>z.open=true)")
        assert js('document.documentElement.scrollWidth<=innerWidth'),w
        js("document.querySelectorAll('details').forEach(z=>z.open=false)")
        print('PASS exact bar scale and horizontal bounds at',w)
    assert not errors,errors
    b.close()
