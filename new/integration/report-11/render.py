from playwright.sync_api import sync_playwright
import shutil
from pathlib import Path
with sync_playwright() as s:
    b=s.chromium.launch(executable_path=shutil.which('chromium'),headless=True,args=['--no-sandbox'])
    p=b.new_page(viewport={'width':1280,'height':1024},device_scale_factor=1.5)
    errors=[]
    p.on('pageerror',lambda e:errors.append(str(e)))
    p.on('request',lambda r:errors.append(r.url) if not r.url.startswith(('blob:','file:')) else None)
    def start():
        p.set_content(Path('index.html').read_text())
        assert not errors,errors
        assert p.locator('svg').count()==10
    def snap(j,name):p.locator('#'+name).screenshot(path=f'figures/{j:02}-{name}.png')
    start()
    snap(1,'stair')
    p.locator('#calls button').nth(0).click()
    snap(2,'device')
    snap(3,'banks')
    p.locator('#variables').select_option(index=1)
    snap(4,'signature')
    p.locator('#upper').click()
    snap(5,'banks')
    snap(7,"residue")
    p.locator("#lift").click()
    snap(8,"residue")
    assert "599,999,999" in p.locator("#facts").inner_text()
    assert p.evaluate("""()=>{for(let k=1;k<=12;k++)for(let j=1;j<=k;j++){ $('save').value=k;grid();$('rem').value=j;grid();if($('bandanswer').textContent.includes("V = 1") !== (2*j>=k))return false}return true}""")
    print("78 residue tiles and the three-bank lift checked")
    assert p.evaluate("""()=>{
    for(let i=0;i<=5000;i+=5){
       $('p').value=5000+i;$('p').oninput();
       const v=5000+i,need=v===5000?10:v<=6414?14:3*v<=20000?15:5*v<=40000?16:9*v<=80000?17:18;
       if(parseInt($('dv').textContent)!==need)throw Error('step '+v);
    }
    for(let [id,value] of [['below',14],['at',14],['above',15]]){
       $(id).click();if(parseInt($('dv').textContent)!==value)throw Error(id);
    }
    for(let [j,e] of Array.from($('marks').children).entries()){
       e.click();if(parseInt($('dv').textContent)!==[10,14,14,15,16,17,18][j])throw Error('mark '+j)
    }
    for(let j=0;j<9;j++)for(let i=0;i<2;i++){
       $('bit').selectedIndex=i;$('edge').selectedIndex=j;reset();
       for(let k=0;k<512;k++){
          if(k)$('calls').children[Math.log2(k&-k)].click();
          const req=i^(((k^(k>>1))>>j)&1);
          if(!$('state').textContent.startsWith('Answer '+req+' · Expectation '+(req?'-':'')+'0.8008991'))throw Error('sign '+k)
       }
    }
    for(let [j,item] of points.entries())for(let side=0;side<=1;side++){
        $('degree').selectedIndex=j;$(side?'upper':'lower').click();
        if(!$('admit').textContent.includes(item.sides[side].dim+' dimensions'))throw Error('side '+j)
    }
    for(let m=0;m<=1;m++)for(let j=0;j<=2;j++){
       $('target').selectedIndex=j;$('variables').selectedIndex=m;signs();
       if($('answer').textContent.includes('Feasible')!==(j<2))throw Error('slack')
    }
    $('n').value=100;$('d').value=1;sizes();$('d').value=199;sizes();
    return !document.querySelector('main').textContent.includes('NaN')
    }""")
    print('1001 grid values plus exact contacts, 9216 signed outputs, 30 endpoint tests and 6 slack cases')
    p.reload();start()
    for w in [360,390,768,1024,1280]:
        p.set_viewport_size({'width':w,'height':1024})
        p.wait_for_timeout(100)
        if w==390:snap(6,'stair')
        for id in ['below','above','at']:
            p.locator('#'+id).click()
            assert p.evaluate('document.documentElement.scrollWidth<=innerWidth'),w
    assert not errors,errors
    print('Ten charts at five widths, no page errors or external requests')
    b.close()
