"""Offline UI verification against the native comparison matrix."""
from pathlib import Path
import ast,itertools,shutil,sys
from playwright.sync_api import sync_playwright
base=Path(__file__).resolve().parent
D=ast.literal_eval((base/'Chain.obl').read_text().split('compare = ')[1].split('}')[0].strip())
names='abcdgrte'
words=[''.join(w) for n in range(5) for w in itertools.product('cdgt',repeat=n)]+['ttcdg','cctcdg']
def expected(word):
    row=[a^b for a,b in zip(D[0],D[1])]
    mark=0;hits=0;tokens='';state=set()
    for x in word:
        i=names.index(x)
        if row[i]:
            hits+=1
            state.symmetric_difference_update([x])
            if mark<3 and x=='cdg'[mark]:
                mark+=1;tokens+=x
            row=[a^b for a,b in zip(row,D[i])]
    return [' + '.join(['p']+sorted(state)),str(row[5]),tokens,f'{hits} positive / {len(word)} calls']
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which('chromium'),args=['--no-sandbox'])
    for width in [360,1120]:
        page=browser.new_page(offline=True,viewport=dict(width=width,height=1000))
        errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
        page.set_content((base/'index.html').read_text())
        if len(sys.argv)>1:
            page.screenshot(path=str(Path(sys.argv[1])/f'five-{width}.png'),full_page=True)
        for exemplar in ['cdg','tcdg','ttcdg','cdgg']:
            page.click('[data-word="'+exemplar+'"]')
            assert page.inner_text('#goal')[4]==expected(exemplar)[1]
            assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        got=page.evaluate("""words=>words.map(w=>{
          const by=id=>document.getElementById(id);
          by('reset').click();
          for(const x of w)by('actor-'+x).click();
          return [by('value').textContent,by('goal').textContent[4],[...document.querySelectorAll('.found')].map(b=>b.textContent).join(''),by('score').textContent];
        })""",words)
        for w,r in zip(words,got):assert r==expected(w),(w,r)
        vals=page.locator('#rows td').all_text_contents()
        assert vals==['c → d','10','00','01','d → c','10','11','01'],vals
        page.click('#middle')
        assert page.locator('#rows td').all_text_contents()[2::4]==['—','—']
        assert page.inner_text('#shortRead')=='Unavailable'
        page.click('#access')
        out=''.join(str(a^b^c^d^g) for a,b,c,d,g in zip(*D[:5]))
        assert page.inner_text('#shortRead')==page.inner_text('#longRead')==out and out[5]=='1'
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
        assert not errors,errors
        print(width,'PASS.',len(words),'words, all four presets, both availability settings, both middle records and hiding them, and viewport fit.')
        page.close()
    browser.close()
