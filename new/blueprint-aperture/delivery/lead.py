"""Compare the displayed pre-sum signal against the twenty extra native programs."""
from pathlib import Path
import json, re, shutil
from playwright.sync_api import sync_playwright
root=Path(__file__).resolve().parents[1]
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    page=browser.new_page(offline=True)
    page.set_content((root/"visual/index.html").read_text())
    page.evaluate("panel","aperture")
    n=flipped=0
    for i in range(1,15):
        if i.bit_count()<2:
            continue
        table=page.evaluate("""m=>{
          S=m;liveMin();
          return Array.from(document.querySelectorAll('#wireCost tbody tr'),
            tr=>Array.from(tr.cells,td=>td.textContent));
        }""",i)
        sites=''.join(str(b+1) for b in range(4) if i >> b & 1)
        for j,frame in enumerate('EU'):
            source=(root/'native'/f'Wire{frame}{sites}.obl').read_text()
            obs=json.loads(re.search(r'other\(observed,(\[[0-9,]+\])\)',source)[1])
            for row,slot in [(0,0),(1,len(sites)+2)]:
                assert int(table[row][j+2])==obs[slot]
            n+=1
            flipped+=int(obs[0]!=obs[len(sites)+2])
    assert (n,flipped)==(20,12)
    print(n,'ordered leads matched both displayed comparisons,',flipped,'flipped when swapped')
    browser.close()
