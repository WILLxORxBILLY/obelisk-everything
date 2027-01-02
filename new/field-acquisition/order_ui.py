import shutil
from pathlib import Path
from playwright.sync_api import sync_playwright
with sync_playwright() as api:
    browser=api.chromium.launch(executable_path=shutil.which('chromium'),headless=True)
    page=browser.new_page()
    errors=[]
    page.on('pageerror',lambda e:errors.append(str(e)))
    page.set_content(Path('order.html').read_text())
    for width in (360,720,1250):
        page.set_viewport_size(dict(width=width,height=990))
        for b,z in [('all',12),('late',20),('pair',16)]:
            page.click('#'+b)
            assert page.inner_text('#cost').startswith(str(z))
        page.select_option('#perm','2346')
        assert page.inner_text('#why').startswith('12')
        page.click('#swap')
        assert page.inner_text('#why').startswith('10')
        assert page.evaluate('document.documentElement.scrollWidth<=innerWidth')
    assert page.evaluate("""()=>{
      for(let i=0;i<120;i++){
        let q=i;release=release.map((r,j)=>{let v=q%(j+1);q=Math.floor(q/(j+1));return v});
        const B=render();
        let min=6;
        for(let m=0;m<32;m++)if(release.every((r,j)=>release.some((_,t)=>r<=t&&t<=j&&(m>>t&1))))min=Math.min(min,m.toString(2).split('1').length-1);
        if(B!=min)return false;
      }
      for(const seq of Object.keys(data)){
        $('perm').value=seq;show();
        const c='1'+seq+'1', j=c.indexOf('2');
        if((data[seq][0]==12)!=((+c[j-1]^+c[j+1])==2))return false;
      }
      return true;
    }""")
    assert not errors,errors
    browser.close()
