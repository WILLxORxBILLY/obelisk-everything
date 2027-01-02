from playwright.sync_api import sync_playwright
from pathlib import Path
import fitz,json,os,shutil,xml.etree.ElementTree as ET
assert __debug__
def read(k):return json.loads(Path('evidence/'+k+'.json').read_text())
data=dict(cases=read("cases"),costs=read("costs"))
html=Path('lab.html').read_text().replace('DATA_HERE',json.dumps(data,sort_keys=True,separators=(',',':')))
Path('index.html').write_text(html)
with sync_playwright()as p:
 b=p.chromium.launch(executable_path=os.environ.get('CHROMIUM',shutil.which('chromium')),args=['--no-sandbox'])
 t=b.new_page(viewport={'width':1350,'height':1100})
 errors=[];t.on('pageerror',lambda e:errors.append(str(e)))
 t.set_content(html)
 assert not errors,errors
 def check(w=''):
    assert not errors,errors
    if w:assert w in t.locator('#stage').inner_text() or w in t.locator('#stage').text_content(), w
    out=t.evaluate('Array.from(document.querySelectorAll("svg text")).filter(t=>{let b=t.getBBox();return b.x<0 || b.y<0 || b.x+b.width>1200 || b.y+b.height>638}).map(t=>t.textContent)')
    assert not out,out
 for i,m in enumerate(["REVERSIBLE CHANGE","VALUE RANK","Two turns","MINIMUM FLIPPED"]):
    t.locator('nav button').nth(i).click()
    check(m)
    with t.expect_download() as x:t.locator('#save').click()
    svg=x.value.path().read_text()
    ET.fromstring(svg)
    Path('plates/'+str(i+1)+'.svg').write_text(svg+'\n')
 count=t.evaluate("""()=>{
   let count=0;const ok=s=>$('stage').textContent.includes(s)
   go(0)
   for(let a=0;a<3;a++)for(let b=0;b<3;b++){
     $('first').value=a;$('retain').value=b;draw();count++
     if(!ok(a&&b===0?'THE EXTRA PROBE DISTINGUISHES':'NO OBSERVED BIT FLIPS'))return -1
   }
   for(let i=0;i<data.cases.demo.length;i++){
     let d=data.cases.demo[i],c=data.costs[i]
     go(1);$('case').value=i;draw()
     for(let m=0;m<d.U.length;m++){
       $('mask').value=m;draw();count++
       if(!ok('Grade '+d.U[m]+'  →  '+d.V[m])||document.querySelectorAll("svg rect[fill='#b5461d']").length!==d.row.flat().filter(Boolean).length+(d.s?1:0))return -2
     }
     go(2);$('case').value=i;draw()
     for(let a=0;a<c.xs.length;a++)for(let b=0;b<c.ys.length;b++){
       $('old').value=a;$('new').value=b;draw();count++
       if(!ok('Old grade '+c.xs[a]+'     →     New grade '+c.ys[b])||!ok(['Unreachable','Free fusion','One turn','Two turns'][c.grid[a][b]+1]))return -3
     }
   }
   go(3)
   for(let m=0;m<=8;m++){
     $('n').value=m;draw();count++
     if(document.querySelectorAll("svg line[stroke='#db906e']").length!==m*(8-m))return -4
   }
   return count
 }""")
 assert count==9+9+sum(len(d['U']) for d in data['cases']['demo'])+sum(len(c['xs'])*len(c['ys'])for c in data['costs']),count
 t.set_viewport_size({'width':375,'height':840})
 for i in range(4):
    t.evaluate('go('+str(i)+')');check()
    assert t.evaluate('document.documentElement.scrollWidth<=375 && $("stage").scrollWidth>750')
 b.close()
 print('Four exported plates. All',count,'interactive settings and four mobile layouts passed.')
