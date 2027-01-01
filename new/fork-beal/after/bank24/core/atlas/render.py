"""Validate all rendered source, action, edge and sign-table values."""
from pathlib import Path
from playwright.sync_api import sync_playwright
import sys,hashlib,json
D=json.loads(Path('data.json').read_text())
raw=Path('index.html').read_text()
with sync_playwright()as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport=dict(width=1330,height=1000));errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(raw)
    js=p.evaluate
    assert not errors,errors
    plate=p.screenshot(full_page=True,animations='disabled')
    if '--write'in sys.argv:Path('plate.png').write_bytes(plate)
    assert Path('plate.png').read_bytes()==plate
    print('Chromium',b.version,'plate.png',len(plate),hashlib.sha256(plate).hexdigest())
    assert js('[k,id,m,d]')==[0,5,1,8]
    controls=js("""()=>seq(44).map(i=>{
      choose(i)
      return [+$('pick').value,...[...$('test').rows[3].cells].slice(1).map(td=>+td.textContent),...[...document.querySelectorAll('#raw tr')].slice(1).map(r=>+r.cells[2].textContent)]
    })""")
    assert controls==[[i]+[t[i]for t in D['probes']]+D['tests'][i]for i in range(44)]
    for z in range(16):
        q=p.locator('#grid button[data-cell="%d"]'%z)
        assert q.inner_text()=='%d · %d'%(D['z'].count(z),D['signs'][z])
        js('document.querySelector(\'#grid button[data-cell="%d"]\').click()'%z)
        assert js('D.z[k]')==z
        assert js("[...document.querySelectorAll('#moves tr')].slice(1).map(r=>+r.cells[2].textContent)")==[r[z]for r in D['actions']]
    print('PASS 44 × 7 probes, 44 × 19 wires, 16 cells, 80 image cells')
    for m in range(2):
        js('setMenu(%d)'%m)
        for d in range(9):
            js('setDepth(%d)'%d)
            assert js("Array.from(document.querySelectorAll('#sizes tr')).slice(1).map(r=>Array.from(r.cells).slice(1).map(v=>+v.textContent))")==[a[d]for a in D['rows']]
            assert js("$('word').options.length")==D['rows'][m][d][0]
        observations=js("""()=>D.truth[m].map((v,i)=>{
          show(i)
          const mask=[...document.querySelectorAll('#edge button')].reduce((s,j)=>s+(+j.innerText.split(' · ')[1]<<+j.dataset.cell),0)
          const parity=+$('note').querySelector('b').innerText
          const next=seq(4+m).map(j=>{show(i);append(j);return D.truth[m][id]})
          return [mask,parity,next]
        })""")
        for q,(mask,parity,nexts),path in zip(D['truth'][m],observations,D['paths'][m],strict=True):
            assert q==mask and parity==(q&29728).bit_count()%2
            for k,w in enumerate(nexts):
                u=0
                for i in range(16):
                    j=i
                    for a in path+[k]:j=D['actions'][a][j]
                    u|=D['signs'][j]<<i
                assert u==w
        print('PASS',m+4,'actors, nine horizons,',len(observations),'questions, append controls and parity')
    js('reset()')
    for w in [1330,1024,941,850,512,390,320]:
        p.set_viewport_size(dict(width=w,height=910))
        js("document.querySelectorAll('details').forEach(t=>t.open=true);show(179)")
        assert js('document.documentElement.scrollWidth<=innerWidth'),w
        assert js("[...document.querySelectorAll('section,table,.controls,button')].every(e=>e.scrollWidth<=e.offsetWidth+2)"),w
        js("document.querySelectorAll('details').forEach(t=>t.open=false)")
    assert not errors,errors
    p.set_content('<iframe id="host"></iframe>')
    js("v=>document.getElementById('host').srcdoc=v",raw)
    p.frame_locator('#host').locator('#origin').wait_for()
    assert 'Core record' in p.frame_locator('#host').locator('#origin').inner_text()
    assert not errors,errors
    print('PASS seven widths through 320 px, standalone and iframe.srcdoc')
    b.close()
