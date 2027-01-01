"""Offline integration checks against native source, full masks and all plotted bits."""
from pathlib import Path
import sys,json,csv,hashlib
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path('../native').resolve()))
from five import rows,out,expected,gates,slots,evaluate,pack
D=json.loads(Path('data.json').read_text())
W,Y=evaluate()
with sync_playwright() as pw:
    b=pw.chromium.launch(executable_path='/usr/bin/chromium')
    p=b.new_page(viewport={'width':1280,'height':980})
    errors=[];p.on('pageerror',lambda e:errors.append(str(e)))
    p.set_content(Path('index.html').read_text())
    ev=p.evaluate
    assert not errors,errors
    assert ev('D')==D
    for j,name in enumerate(['bank','slots','calibration','residues']):
        ev('i=>tab(i)',j)
        if j==2:ev('choose(256)')
        if j==3:ev('choose(35); setmask(1)')
        png=p.screenshot(full_page=True)
        f=Path(name+'.png')
        if '--write'in sys.argv:f.write_bytes(png)
        assert f.read_bytes()==png,name
        print(name,len(png),hashlib.sha256(png).hexdigest())
    for w in [1280,1024,925,720,390,320]:
        p.set_viewport_size({'width':w,'height':850})
        for j in range(4):
            p.locator('nav button').nth(j).click()
            ev("document.querySelectorAll('details').forEach(d=>d.open=true)")
            assert ev("document.documentElement.scrollWidth")<=w,(w,j)
            if j==0:
                box=p.locator('#bankcanvas').bounding_box()
                assert abs(box['width']-box['height'])<.01
            if j in [2,3]:
                assert ev("()=>[...document.querySelectorAll('#'+(tabs[2]==='cal'&&!$('cal').hidden?'cases':'masks')+' button')].every(e=>e.scrollWidth<=e.clientWidth)"),(w,j)
    # Compare every generated role, named basis wire and case on all 4488 coordinates.
    stage=ev("range(4489).map(i=>role(Math.floor(i/67),i%67))")
    assert [stage.count(k)for k in range(6)]==D['stageCount']
    desc=ev("range(4489).map(i=>wire(Math.floor(i/67),i%67))")
    for j,L in enumerate(out):
        if len(L)==1:
            assert desc[j+1].startswith(('Raw input w'+str(L[0])+'.','w'+str(L[0])+' = ')),(j,desc[j+1],L)
        else:assert j in [65,4421]
    rec=ev('rows')
    for i,r in enumerate(rec):
        z=r['z'];test=[a&d for a in r['a']for d in r['b']][1:]
        assert test==expected(z)
        assert r['f'][2:]==[test[4487],test[938],z[0]&z[5]&1,int(i==256)]
        if i==256:continue
        for t,(raw,J)in enumerate(zip(r['s'],slots)):
            assert raw[2]==W[4355+t]>>i&1
            assert raw[4]==sum(z[k]&(z[k]>>3)&1 for k in J)%2
            assert raw[3]==raw[2]^raw[4]
    # Reconstruct the quotient masks from their independent tables and click tests.
    info=ev('maskInfo')
    for j,row in enumerate(csv.DictReader(Path('masks.csv').read_text().splitlines())):
        assert info[j]['key']==int(row['residual_integer'])
        assert info[j]['sites']==[int(t)for t in (row['A_site_parities']+' '+row['B_site_parities']).split()]
    ev("tab(3)")
    for m in [0,31,231,248,255,1,91]:
        p.locator('#masks [data-n="%d"]'%m).click()
        assert ev('mask')==m
        assert ev("Array.from($('equivalent').children,b=>+b.textContent)")==sorted(m^t for t in [0,31,231,248])
    ev("tab(2)")
    for k in range(6):
        p.select_option('#field',str(k))
        assert ev("Array.from($('cases').children).filter(x=>x.tagName==='BUTTON').map(x=>+x.textContent)")==[r['f'][k]for r in rec[:256]]
    p.locator('#cases [data-n="63"]').click()
    assert ev('idx')==63
    p.locator('.panel button').last.click()
    assert ev("idx===256&&$('error').textContent.includes('Mismatch')")
    p.get_by_text('Trace y938',exact=True).click()
    assert ev("!$('bank').hidden && $('selected').textContent.startsWith('y938') && $('wire').textContent.includes('w975')")
    for i,rec0 in enumerate(D['omissions']):
        ev('i=>{tab(1);chooseSlot(i);viewOmission()}',i)
        assert ev('[idx,arow*67+bcol-1]')==[rec0['first_row'],rec0['first_output']]
    assert not errors,errors
    b.close()
print('PASS 4 plates, 6 viewport widths, 4489 role assignments, 257 × 4488 outputs, 2048 slot values, all 256 masks, alias and eight omissions')
