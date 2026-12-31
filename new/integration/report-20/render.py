from pathlib import Path
from playwright.sync_api import sync_playwright
import shutil
with sync_playwright() as p:
    b=p.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    t=b.new_page(viewport={'width':1250,'height':1100},device_scale_factor=1.5)
    err=[]
    t.on('pageerror',lambda e:err.append(str(e)))
    t.on('request',lambda r:err.append(r.url) if not r.url.startswith(('file:','blob:')) else None)
    t.set_content(Path('index.html').read_text())
    assert not err,err
    for i,key in enumerate(['game','queries','modes','word','info','guarded','episodes'],1):
        t.locator('#'+key).screenshot(path=f'figures/{i:02}-{key}.png')
    assert t.locator('#sg').inner_text()=='5,144'
    assert t.locator('#xg').inner_text()=='5,398'
    assert '649' in t.locator('#qNote').inner_text()
    assert '114/121' in t.locator('#areaNote').inner_text()
    t.get_by_text("Back",exact=True).click()
    assert 'ACCEPT' in t.locator('#status').inner_text()
    t.get_by_text("Clear",exact=True).click()
    assert 'REJECT' in t.locator('#status').inner_text()
    assert t.evaluate("""()=>{
      function ok(){if(/undefined|NaN|Infinity/.test(document.body.innerText))throw Error('numeric')}
      for(let i=0;i<18;i++){
        $('rec').value=i
        for(let k=0;k<=500;k++){
          let c=C[i],l=live(c,k,false),u=live(c,k,true)
          if(l>u||l<40||u>64||k===500&&u!==40)throw Error('budget')
          if(k%100===0){$('err').value=k;price();ok()}
        }
      }
      for(let k=0;k<7;k++)for(let e of [0,125,250,400,500]){
        $('paid').value=k;$('risk').value=e;queries();ok()
      }
      for(let i=0;i<T.length;i++){
        $('type').value=i;modes()
        for(let k=0;k<T[i].stair.length;k++){$('cut').value=k;modes();ok()}
      }
      for(let i=0;i<8;i++)for(let k=0;k<=1;k++){
        $('view').selectedIndex=i;$('target').selectedIndex=k;info(true)
        for(let w=0;w<$('label').length;w++){$('label').value=w;info(false);ok()}
      }
      for(let a=0;a<2;a++)for(let z=0;z<64;z++){
        $('guard').selectedIndex=a;$('reader').value=z;guards()
        let text=[...$('outcomes').querySelectorAll('text')].map(t=>t.textContent)
        if(text[7+a]!=='0' && !a ||text[7+1-a]!=='Refuse'||text[13]!=='0'||Number(text[14])!==((z&1)^((z>>2)&1)))throw Error('refusal '+text)
      }
      for(let j=0;j<=6;j++){$('extraK').value=j;episodes();ok()}
      return true
    }""")
    for w in [1280,900,821,768,414,360,320]:
        t.set_viewport_size({'width':w,'height':1050})
        assert t.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
        assert t.evaluate("[...document.querySelectorAll('article')].every(e=>e.scrollWidth<=e.clientWidth+1)"),w
        bad=t.evaluate("""()=>[...document.querySelectorAll('svg text')].filter(t=>{
          let b=t.getBBox();return b.x< -1||b.x+b.width>501||b.y< -1||b.y+b.height>t.ownerSVGElement.viewBox.baseVal.height+1
        }).map(e=>e.textContent)""")
        assert not bad,(w,bad)
    assert not err,err
    b.close()
print('Offline atlas PASS · 9018 record prices, 218 mode settings, 16 disclosure/target pairs, 128 guard/reader choices, roster controls and seven viewport widths')
