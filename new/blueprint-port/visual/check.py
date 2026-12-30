"""Check all offline diagrams, update controls and numeric data for report 06."""
import csv
from itertools import product
from pathlib import Path
import shutil
from xml.etree import ElementTree as ET

from playwright.sync_api import sync_playwright

HERE = Path(__file__).resolve().parent


def verify(page):
    errors = []
    page.on('request', lambda req: errors.append(req.url))
    page.on('pageerror', lambda e: errors.append(str(e)))
    html = (HERE/'index.html').read_text()
    assert '@@' not in html
    plates = sorted(HERE.glob('*.svg'))
    assert len(plates) == 12
    for svg in plates:
        fig = svg.read_text().strip()
        assert ET.fromstring(fig).tag.endswith('svg') and fig in html
    page.set_content(html)
    page.set_default_timeout(7000)
    run, loc = page.evaluate, page.locator
    assert not errors, errors
    run('document.querySelectorAll("details").forEach(e=>e.open=true)')
    run("$('size').value=10;scaling();$('family').value='trade';$('depth').value=7;updateFamily()")
    for width in (1200, 960, 820, 705, 390, 320):
        page.set_viewport_size({'width': width, 'height': 960})
        assert run('document.documentElement.scrollWidth <= innerWidth'), width
        assert run("""[...document.querySelectorAll('svg text')].every(e=>{
            const b=e.getBBox(),v=e.ownerSVGElement.viewBox.baseVal;
            return b.x>=0 && b.y>=0 && b.x+b.width<=v.width && b.y+b.height<=v.height
        })"""), width
    page.set_viewport_size({'width': 1200, 'height': 800})

    for size,rounds in [('3',[0,5,16]),('7',[0,35,167])]:
        loc('#kernel').select_option(size)
        for level,cost in enumerate(rounds):
            loc('#refine').select_option(str(level))
            assert int(loc('#paid').inner_text())==cost
            assert loc('#cgap').inner_text().startswith(str(2-level))
            assert loc('#barmap div').count()==(33 if size=='3' else 37)-(level==2)
    # Compare every setting and length-four word against a raw two-bit run.
    assert run("""()=>{
      let tests=0;
      for(let mask=0;mask<8;mask++){
        $('ask').checked=!!(mask&1);$('guard').checked=!!(mask&2);$('allow').checked=!!(mask&4);
        for(let x=0;x<4;x++)for(let w=0;w<16;w++){
          $('start').value=bin(x,2);restart();
          const track=[x];
          let resets=0;
          const check=()=>{
            const u=track.at(-1),p=(u===0||u===3)?0:1;
            if(state!==(mask?u:p)||digits.length!==resets||length!==track.length-1||
              letters.length!==(mask&4?length:0)||$('back').disabled!==(track.length===1)||
              $('flip').disabled!==!!((mask&2)&&u<2)||$('reset').disabled!==!(mask&4)||
              $('reply').textContent!==(mask&1?p+' · '+(u>>1):String(p)))
              throw Error([mask,x,w,track,state,letters,digits]);
          };
          check();
          for(let j=0;j<4;j++){
            const a=(w>>j)&1,u=track.at(-1);
            if(a?(mask&4):(!(mask&2)||u>=2)){track.push(a?(u%2):3-u);resets+=a}
            $(a?'reset':'flip').click();check();
          }
          while(track.length>1){
            if(letters.endsWith('1'))resets--;
            track.pop();$('back').click();check();
          }
          tests++;
        }
      }
      return tests;
    }""") == 512

    # Check every ledger independently against explicit raw pairs.
    ledger = run("""()=>{
      const out=[],opts=['*','0','1'];
      for(const domain of opts)for(const left of opts)for(const xor of opts)for(const right of opts)
      for(let weight=0;weight<=5;weight++){
        for(const [id,v] of Object.entries({domain,left,xor,right,weight}))$(id).value=v;
        condition();
        out.push(['counts','masses','parities','forced','share'].map(id=>$(id).textContent));
      }
      return out;
    }""")
    assert len(ledger) == 486
    for actual, args in zip(ledger, product([None, 0, 1], [None, 0, 1], [None, 0, 1], [None, 0, 1], range(6))):
        c, m = [0, 0], [0, 0]
        for l, r in product(range(2), repeat=2):
            if all(a is None or a == b for a, b in zip(args[:4], [l ^ r, l, l ^ r, r])):
                c[r] += 1
                m[r] += 3 if l == r else args[-1]
        force = 'Empty support' if not sum(c) else 'Both replies legal' if min(c) else f'Forced to {int(bool(c[1]))}'
        assert actual == [str(tuple(c)), str(tuple(m)), str(tuple(x % 2 for x in c)), force,
                          f'{m[1]} / {sum(m)}' if sum(m) else 'undefined'], (args, actual)
    for button, result in [('zero','Both replies legal'),('equal','Forced to 1'),('opposite','Forced to 0')]:
        loc('#'+button).click()
        assert loc('#forced').inner_text() == result

    # Verify all 18 families, every displayed split and every single full cell.
    for d, mode in product(range(2,8), ('single','missing','trade')):
        actual = run("""([d,mode])=>{
          $('family').value=mode;$('depth').value=d;updateFamily();
          const {n,tables,results}=data;
          for(let i=0;i<n;i++){
            $('omit').value=i;
            for(let j=0;j<Math.max(1,results.length);j++){
              $('witness').value=j;showMarginal();
              for(const tr of $('local').rows){
                const [s,c,a,b]=Array.from(tr.cells,e=>e.textContent);
                if(+c!==tables[i][parseInt(s,2)]||(!results.length?(a!=='—'||b!=='—'):(+a+ +b!==+c)))throw Error('bad split');
              }
            }
          }
          return results;
        }""", [d, mode])
        cells = range(1 << (d+1))
        if mode == 'single':
            expected = [[int(w in [1<<j for j in range(d-1)]) for w in cells]]
        elif mode == 'missing':
            expected = []
        else:
            expected = [[int(w.bit_count() % 2 == p) for w in cells] for p in (1,0)]
        assert actual == expected, (d, mode)
    for n in (2,3,8,50):
        for h in (0,n-1,n):
            result = run("""([n,h])=>{$('n').value=n;trade();$('h').value=h;trade();
              return Array.from($('diff').rows[1].cells,e=>e.textContent).slice(1)}""",[n,h])
            assert result == (['1','0'] if n == h else [str(1 << (n-h-1))]*2)

    # Recompute ranks, receipts and global offsets in Python.
    file = HERE.parent/'evidence'/'scaling.csv'
    with file.open() as fh:
        frozen = list(csv.DictReader(fh))
    assert [{k:str(v) for k,v in row.items()} for row in run('samples')] == frozen
    assert len(frozen) == 11
    for i,row in enumerate(frozen):
        for domain in ('shared','independent'):
            b = int(row['b'])
            B = b if domain=='shared' else 2*b
            S = 1<<B
            assert int(row[domain]) == S+S//2 and int(row[domain+'_bits']) == B+1
            run("([i,d])=>{$('mode').value=d;$('size').value=i;scaling()}",[i,domain])
            for x in [0, S//2, S-1, S//3]:
                got = run("""x=>{
                   $('rank').value=x;$('load').click();
                   const a=String(z);$('erase').click();
                   const y=String(z),r=Number(D);$('undo').click();
                   return [a,y,r,String(z),D];
                }""",str(x))
                assert got == [str(x),str(S+x//2),x%2,str(x),None], (domain,b,x,got)
            run("s=>{$('rank').value=s;$('load').click()}",str(S))
            assert run("String(z)")==str(S//3)
    # Two periods with and without the injected unit, all offsets to depth 8.
    checked = run("""()=>{
        let n=0;
        for(let j=1;j<=8;j++)for(let r=0;r<j;r++)for(const e of [0,1]){
            for(let x=1;x<=2**j;x++){
                const a=chain(x,j,r,e),b=chain(x+2**j,j,r,e);
                if(a.pred+2**j!==b.pred||a.excess!==b.excess)throw Error('bad period');
                n++;
            }
        }
        return n;
    }""")
    assert checked == 7172, checked
    with page.expect_download() as download:
        loc('#export').click()
    assert Path(download.value.path()).read_text()==file.read_text()
    assert not errors, errors


if __name__=='__main__':
    with sync_playwright() as pw:
        browser=pw.chromium.launch(executable_path=shutil.which('chromium'))
        verify(browser.new_page(offline=True))
        browser.close()
    print('PASS · offline · 6 widths, 12 SVGs, 512 reversible runs, 486 conditioned ledgers, '
          '18 extension families, 12 parity tests, 88 packed replays, 11 Rust samples, 6 guard certificates, CSV export and 7172 period checks')

