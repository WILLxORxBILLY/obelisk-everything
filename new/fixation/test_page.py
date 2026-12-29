"""Offline comparison of both worlds and every button history through length six."""
from pathlib import Path
import shutil,sys
from playwright.sync_api import sync_playwright
base=Path(__file__).resolve().parent
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=shutil.which("chromium"),args=["--no-sandbox"])
    for width in (360,1120):
        page=browser.new_page(viewport=dict(width=width,height=980),offline=True)
        errors=[]
        page.on("pageerror",lambda e:errors.append(str(e)))
        page.set_content((base/"index.html").read_text())
        if len(sys.argv)>1:
            page.screenshot(path=str(Path(sys.argv[1])/f"fixation-{width}.png"),full_page=True)
        for k in range(7):
            for w in range(2**k):
                vals=page.evaluate("""([k,w])=>{
                const id=x=>document.getElementById(x), click=x=>id(x).click();
                click("reset");
                for(let j=0;j<k;j++) click((w>>j)&1?"use":"again");
                click("end");
                return ["aValue","bValue","local","count","depth","parity"].map(x=>id(x).textContent).concat(
                    document.querySelectorAll("tbody tr").length,
                    ["again","use","end"].every(x=>id(x).disabled),
                    document.documentElement.scrollWidth<=innerWidth,
                    [...document.querySelectorAll("tbody tr")].slice(0,k).map(r=>r.lastChild.textContent).join(""));
                }""",[k,w])
                m=w.bit_count()
                assert vals==["ab"[m%2],"ba"[m%2],"01",str(3+k),str(2+m),("Even","Odd")[m%2],k+3,True,True,format(w,f"0{k}b") if k else ""],(k,w,vals)
        assert not errors,errors
        print(width,"PASS. 127 histories through length six, both worlds, depth, parity, ending and layout.")
        page.close()
    browser.close()
