from pathlib import Path
import json,os,shutil,sys
p=Path(__file__).resolve().parent
g=p.parent/'generated'
a=json.loads((g/'install.json').read_text())
a['parts']=json.loads((g/'parts.json').read_text())
src=(p/'page.html').read_text().replace('DATA_JSON',json.dumps(a,separators=(',',':')))
if '--write' in sys.argv:(p/'index.html').write_text(src)
assert src==(p/'index.html').read_text()
if '--browser' in sys.argv:
    from playwright.sync_api import sync_playwright
    with sync_playwright() as ps:
        b=ps.chromium.launch(executable_path=os.getenv('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
        q=b.new_page();errors=[];q.on('pageerror',lambda e:errors.append(str(e)))
        q.set_content(src)
        result=q.evaluate("""()=>{
          let checks=0;
          for(let k of ['E','U']) for(let p of data.parts){
           for(let i of I){
            init(p,'orbit',k,i);
            for(let j=0;j<5;j++){
             if(panel().filter(u=>u.h).map(u=>u.i).join()!=String(i))throw Error('orbit');
             offer(i);checks++;
            }
            while(T.length)undo();
            if(Z.some(z=>z!==X))throw Error('undo');
           }
           init(p,'chain',k,0);I.forEach(offer);
           if(panel().some(w=>w.h)||panel()[0].q!==+(Math.max(...p)===0))throw Error('chain');
           init(p,'old',k,0);offer(0);offer(0);
           if(!T[0].h||T[1].h)throw Error('old');
           checks+=2;
          }
          reset();return checks
        }""")
        for w in [340,768,1240]:
            q.set_viewport_size(dict(width=w,height=1140))
            for mode in ['old','chain','orbit']:
                q.select_option('#mode',mode);q.click('#late');q.click('#scan');q.click('#undo');q.click('#repeat')
                assert q.evaluate("document.body.scrollWidth<=innerWidth")
        assert not errors,errors
        print('Browser',result,'panels checked and controls exercised at three widths')
        b.close()
