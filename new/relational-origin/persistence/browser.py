"""Match all 4,334 small trees against separate arithmetic and exercise the controls."""
from pathlib import Path
import shutil
from playwright.sync_api import sync_playwright
from control import inc,paths
from join import trees,make,move,bank,column

def show(t):
    if isinstance(t,int):return format(t,'X')
    return '('+show(t[0])+show(t[1])+')'

def cases():
    for d,depth in [(2,6),(4,3)]:
        for n in range(1,depth+1):
            for w in paths(d,1,n):
                q=inc(d,1,w)
                H=bank(d)
                for a in w:H=move(d,H,a,1)
                h=list(map(str,column(H,1)))
                for t in trees(w):
                    _,X=make(d,1,t)
                    yield [d,show(t),q,h,list(map(str,column(X,1)))]

def run():
    with sync_playwright() as w:
        b=w.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
        errors=[]
        examples=list(cases())
        q=b.new_page(offline=True)
        q.on('pageerror',lambda e:errors.append(str(e)))
        q.set_content(Path('boundary.html').read_text())
        assert q.evaluate('''cases=>{
          for(let [n,s,r,h,j] of cases){
            if(d!==n){d=n;init()}
            let c=measure(parse(s),1),z=decode(c.j);
            if(String(c.r)!==String(r)||String(c.h)!==String(h)||String(c.j)!==String(j)||
              z.x!==1||display(z.tree)!==s)throw Error('Mismatch '+n+' '+s)
          }
          return cases.length
        }''',examples)==4334
        print('matched',len(examples),'trees, three columns, original loading and every decoded node')
        fits='document.documentElement.scrollWidth<=innerWidth'
        for width in [1120,390,320]:
            q.set_viewport_size({'width':width,'height':900})
            q.evaluate("""()=>{for(let h=0;h<8;h++){
             $('scale').value=h;$('scale').dispatchEvent(new Event('input'));
             for(let j=0;j<=h;j++)$('halve').click();
             if(!$('halve').disabled||$('halftable').lastChild.lastChild.textContent!=='1 / 0')throw Error('depth '+h);
             if(document.documentElement.scrollWidth>innerWidth)throw Error('half width')
            }$('scale').value=0;$('again').click()}""")
            for i in range(6):
                q.locator('#presets button').nth(i).click()
                assert not q.is_visible('#warning') and q.evaluate(fits)
                assert q.locator('#rows tr').count()==8
                if i==0:
                    assert q.locator('#rows .diff').count()==1
                    if width>320:q.screenshot(path=f'evidence/boundary-{width}.png',full_page=True)
                if i==1:assert q.locator('#rows tr').nth(0).inner_text().endswith(('Same','SAME'))
                if i==2:
                    assert '18' in q.inner_text('#test')
                    q.locator('#scan button').first.click()
                    assert 'agree' in q.inner_text('#test')
                if i==3:
                    q.check('#all')
                    assert 'All probes agree' in q.inner_text('#scope')
                    assert q.evaluate(fits)
                    q.uncheck('#all')
            for bad in ['(1)','0','(12','1!','2','1'*17]:
                q.fill('#A',bad)
                assert q.is_visible('#warning') and not q.is_visible('#results')
            q.fill('#A','1'*16)
            assert q.evaluate(fits) and not q.is_visible('#warning')
            q.fill('#B','')
            q.select_option('#rank','4')
            q.select_option('#start','4')
            assert q.evaluate(fits) and not q.is_visible('#warning')
            q.locator('#undoA summary').click()
            assert q.evaluate(fits)
            assert not errors,errors
            print(width,'px, all 8 depths, presets, invalid inputs, 16-leaf inverse, probe and slot controls passed')
        b.close()
if __name__=='__main__':run()
