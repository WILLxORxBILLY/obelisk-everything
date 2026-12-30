"""Check the offline atlas against literal guarded paths and the exact scaling receipt."""
import shutil
from pathlib import Path
from xml.etree import ElementTree as ET
from playwright.sync_api import sync_playwright

HERE=Path(__file__).resolve().parent
DATA=HERE.parent/'evidence'/'scaling.csv'

# An independent evaluator uses literal paths on one starting point at a time.
PROBE="""()=>{
 function literal(x,a){
   const bit=(n,i)=>n>>i&1;
   return (bit(x,0)*bit(a,1)^bit(x,1)*bit(a,0)^bit(x,2)*bit(a,3)^bit(x,3)*bit(a,2))?(x^a):0;
 }
 function check(k,b){if(!b)throw new Error(k)}
 let runs=0,ends=0;
 for(const n of [2,4]){
   const N=1<<n;
   for(let t=0;t<=H;t++){
     const l=machines[n][t],r=row(n,t);
     check('totals',l.size===+r.words&&l.nodes.length===+r.effects&&Math.max(...l.nodes.map(e=>e.count))===+r.max_fibre);
     for(let z of [-1,l.size,1.25]) check('unused',!unpack({n,t,z}));
     for(const e of l.nodes){
       let offset=0,prev=-1;
       for(const v of e.incoming){
         const order=(v.a*65536+v.e.d)*16+v.e.s;
         check('order',prev<order);prev=order;
         check('partition',v.lo===offset&&v.hi-v.lo===v.e.count);
         for(let j of [v.lo,v.hi-1]){
            const x={n,t,z:e.base+j},u=undo(x),y=append(u.x,u.a);
            check('inverse',u.a===v.a&&u.x.z===v.e.base+j-v.lo&&u.x.t===t-1&&x.z===y.z&&x.t===y.t);
            ends++;
         }
         offset=v.hi;
       }
       if(t)check('coverage',offset===e.count);
     }
     if(n===2||t<=4)for(let z=0;z<l.size;z++){
       const x={n,t,z},{e}=unpack(x),w=decode(x);
       check('spelling',w.length===t&&loadWord(n,w).z===z);
       let ok=false;
       for(let start=1;start<N;start++){
          const y=w.reduce(literal,start);
          check('partial map',y===((e.d>>start&1)?start^e.s:0));
          ok||=!!y;
       }
       check('effective',ok);
       runs++;
     }
   }
 }
 return [runs,ends];
}"""

def verify(p):
    errors=[]
    p.on('request',lambda r:errors.append(r.url))
    p.on('pageerror',lambda e:errors.append(str(e)))
    html=(HERE/'index.html').read_text()
    assert '@@' not in html
    plates=sorted(HERE.glob('*.svg'))
    assert len(plates)==6
    for f in plates:
        fig=f.read_text().strip()
        assert fig in html and ET.fromstring(fig).tag.endswith('svg')
    p.set_default_timeout(10000)
    p.set_content(html)
    q=p.locator
    run=p.evaluate
    assert not errors, errors
    p.add_style_tag(content='html{scroll-behavior:auto!important}')
    a,b=run(PROBE)
    assert a==sum(int(r.split(',')[3]) for r in DATA.read_text().splitlines()[1:] if r.startswith('2,') or r.startswith('4,') and int(r.split(',')[1])<=4)
    print(f'{a} complete packed words and {b} block endpoints')
    assert q('#word').inner_text()=='1 · 1 · 2'
    q('#alternative').click()
    assert q('#word').inner_text()=='2 · 3 · 3'
    y=run('register')
    q('#undo').click()
    assert q('#word').inner_text()=='2 · 3'
    q('[data-a="3"]').click()
    assert run('register')==y
    q('#reset').click()
    assert q('#undo').is_disabled()
    run('document.querySelectorAll("details").forEach(e=>e.open=true)')
    q('#directT').fill('3');q('#directZ').fill(str(y['z']));q('#restore').click()
    assert run('register')==y
    q('#directZ').fill('21');q('#restore').click()
    assert run('register')==y and 'Invalid' in q('#action').inner_text()
    q('#rank').select_option('4')
    assert q('#numRow strong').first.inner_text()=='6'
    q('#example').select_option('1');q('#alternative').click()
    assert q('#word').inner_text()=='4 · 1'
    q('#example').select_option('4')
    assert q('#numRow strong').first.inner_text()=='1,075,200'
    q('#blocks button').first.click()
    assert run('unpack(register).j')==0
    q('#six').click()
    assert q('#peak').inner_text()=='44 bits' and q('#max_fibre').inner_text()=='16,862,860,541,952'
    assert run("""()=>{
     let n=0;
     for(let u=0;u<2;u++)for(let v=0;v<2;v++){
       $('first').value=u;$('third').value=v;schedule();
       const z=nativeCode(u,v),a=nativeBack(z.g,z.h),b=nativeBack(z.g,z.h^1);
       if(a.join(',')!==[1+2*u,2,5+2*v,8].join(',')||
          unpack(loadWord(4,a)).e!==unpack(loadWord(4,b)).e||
          $('gh').textContent!==''+(u^v)+v)throw Error('schedule');
       n++;
     }
     return n;
    }""")==4
    assert run("""()=>{
      let tests=0;
      for(let t=0;t<8;t++){
        edges=[t&1,(t>>1)&1,(t>>2)&1];cycle();
        const good=edges.reduce((u,v)=>u^v)===0;
        if(($('triples').innerText==='∅')===good)throw Error('triangle');
      }
      for(mode=0;mode<3;mode++){
        for(let t=0;t<16;t++){
          weights=[0,1,2,3].map(i=>t>>i&1);renderPorts();
          for(const x of ['*','0','1'])for(const y of ['*','0','1']){
            $('condL').value=x;$('condR').value=y;updateLedger();
            const rows=['00','01','10','11'].filter(q=>(mode===2||(+q[0]^+q[1])===mode)&&(x==='*'||x===q[0])&&(y==='*'||y===q[1]));
            const m=rows.reduce((m,q)=>m+(t>>parseInt(q,2)&1),0),s=new Set(rows.map(q=>q[1]));
            const f=!s.size?'Infeasible':s.size===1?'Forced to '+[...s][0]:'Both answers remain';
            if(+$('count').innerText!==rows.length||+$('parity').innerText!==rows.length%2||
              +$('mass').innerText!==m||$('force').innerText!==f)throw Error('ledger');
            tests++;
          }
        }
      }
      return tests;
    }""")==432
    q('#zero').click()
    assert 'zero-weight witness' in q('#counter').inner_text()
    q('[data-q="1"]').fill('7')
    assert q('#mass').inner_text()=='11'
    q('[data-mode="1"]').click(); q('#condL').select_option('0')
    assert q('#force').inner_text()=='Forced to 1'
    assert q('#txJ').inner_text()=='1,075,199'
    q('#bankN').select_option('6')
    assert q('#txJ').inner_text()=='16,862,860,541,951'
    q('#direction').select_option('pop')
    assert q('#rxAct').inner_text()=='63' and q('#txKey').inner_text()=='449'
    assert q('#multiply tr').count()==6
    diag=0
    for i in range(14):
        q('#pairCode').select_option(str(i))
        diag+=int(q('#pairLeft').inner_text()==q('#pairRight').inner_text())
    assert diag==8
    for w in (1280,960,820,640,390,320):
        p.set_viewport_size({'width':w,'height':900})
        assert run('document.documentElement.scrollWidth<=innerWidth'),w
        assert run("""[...document.querySelectorAll('figure svg text')].every(e=>{
           const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
           return b.x>=0&&b.y>=0&&b.x+b.width<=v.width&&b.y+b.height<=v.height;
        })"""),w
    q('#route').click();assert q('#large').is_visible();q('#close').click()
    assert not q('#large').is_visible()
    with p.expect_download() as d:
        q('#csv').click()
    assert Path(d.value.path()).read_text()==DATA.read_text()
    assert not errors,errors
    print('PASS · offline · 6 plates, 6 widths, 4 schedule rows, 14 joint codes, 432 conditioned ledgers, 8 cycles and 33 CSV rows')

if __name__=='__main__':
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
        verify(browser.new_page(offline=True))
        browser.close()
