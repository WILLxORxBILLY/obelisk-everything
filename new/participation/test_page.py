"""Offline check of the proposed routes on every subset of each target family."""
from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
base=Path(__file__).resolve().parent
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    for width in (360,1120):
        p=browser.new_page(viewport=dict(width=width,height=980),offline=True)
        errors=[]
        p.on("pageerror",lambda e:errors.append(str(e)))
        p.set_content((base/"index.html").read_text())
        if len(sys.argv)>1:
            p.screenshot(path=str(Path(sys.argv[1])/f"participation-{width}.png"),full_page=True)
        for n in (2,4,6,8):
            data=p.evaluate("""n=>{
              const id=s=>document.getElementById(s);
              document.querySelector('[data-n="'+n+'"]').click();
              const buttons=[...id("targets").children], data=[];
              id('parents').click();
              for(let i=0;i<(1<<n);i++){
                if(i)buttons[Math.log2(i & -i)].click();
                data.push([+id("d").textContent,+id("l").textContent,id("alias").textContent,id("avoid").textContent,
                  buttons.map(b=>b.getAttribute("aria-pressed")==="true"?1:0),
                  buttons.map(b=>+b.querySelector('b').textContent[0]),
                  document.documentElement.scrollWidth<=innerWidth]);
              }
              id("direct").click();
              return [data,+id("d").textContent];
            }""",n)
            assert data[1]==n
            for i,row in enumerate(data[0]):
                mask=i^(i>>1)
                bits=[(mask>>j)&1 for j in range(n)]
                assert row==[sum(bits),2*n-sum(bits),f"{n+1} acts",f"{2*n} acts",bits,[2-b for b in bits],True],row
        assert not errors,errors
        print(width,"PASS. All 340 subsets for N in 2, 4, 6, 8. Counts, switches, aliases and layout.")
        p.close()
    browser.close()
