import sys,shutil,io
from pathlib import Path
from contextlib import redirect_stdout
from playwright.sync_api import sync_playwright
sys.path.insert(0,str(Path(__file__).resolve().parent))
from density import *
from duality import duality,rhs
from sympy import Matrix,eye,kronecker_product as tensor
out=Path(sys.argv[1]).resolve()
ok,sizes=chart()
good=sorted(set(sum(outside,[]))|{r[i]for r in rows.values()for i,h in enumerate(pairs)if 0 in h})
with redirect_stdout(io.StringIO()):selected=duality()
edges=sorted({i for j in selected for i,s in F[j]})
faces=[[j,[edges.index(i)for i,s in F[j]],rhs(F[j])]for j in selected]
V={v for i in edges for v in E[i]}
nodes=[[v,2*a-1,2*b-1,2*c-1] for a,b,c in product(range(2),repeat=3) if (v:=106^a^(7*b)^(19*c))in V]
assert {v for v,*rest in nodes}==V
fold=json.load(open('fold.json'))
links=[[[i,j] for i,j in C(range(4),2)if edge(r['ts'][i],r['ts'][j]) in I and I[edge(r['ts'][i],r['ts'][j])]not in J]for r in fold]
i2=eye(2);x=Matrix([[0,1],[1,0]]);z=Matrix.diag(1,-1);r=Matrix([[5,4],[-4,-5]])/3
w=[tensor(u,v)for u,v in ((x,i2),(z,i2),(x*z,x),(i2,z),(i2,r))]
maps=[[[[int(x) for x in row]for row in ((m.inv()if inv else m)*(3 if j==4 else 1)).tolist()]for j,m in enumerate(w)]for inv in range(2)]
payload=dict(good=good,grid=list(rows.values()),outside=outside,sets=[x for group in sorted(ok) for x in group],pairs=[''.join(map(str,p))for p in pairs],faces=faces,edges=[E[i] for i in edges],nodes=nodes,fold=fold,links=links,orders=list(permutations(range(5))),maps=maps)
Path('Lab.html').write_text(Path('studio.html').read_text().replace('DATA24',json.dumps(payload,separators=(',',':'))).replace('SCRIPT24',Path('lab.js').read_text()))
tests=["for(let j=4;j>=0;j--){star(j);svg=controls='';if(coverage()||good.size!==70)throw Error('star')}for(let v of stations.filter(x=>!good.has(x))){good.add(v);svg=controls='';if(!coverage())throw Error('cover');good.delete(v)}", "for(plate=0;plate<53;plate++){svg=controls='';if(glue()!==2513)throw Error('edges')}", "for(face=0;face<6;face++){svg=controls='';twist()}", "for(drop=0;drop<6;drop++)for(order=0;order<120;order++){svg=controls='';let d=five();if(drop?d!==0:Math.abs(d)!==32)throw Error('five')}"]
with sync_playwright()as w:
 browser=w.chromium.launch(executable_path=shutil.which("chromium"),args=['--no-sandbox','--disable-webgl'])
 page=browser.new_page(viewport={'width':1320,'height':960})
 errors=[];page.on('pageerror',lambda e:errors.append(str(e)))
 page.set_content(Path('Lab.html').read_text())
 for j,name in enumerate(['Cover','Gluing','Twist','Returns']):
    page.locator("nav button").nth(j).click()
    plate=page.locator('svg')
    Path(name+'.svg').write_text(plate.evaluate('e=>e.outerHTML')+'\n')
    plate.screenshot(path=out/(name+'.png'))
    with page.expect_download() as e:page.locator('#export').click()
    assert e.value.path().read_text().strip()==Path(name+'.svg').read_text().strip()
    page.evaluate(tests[j])
    assert not errors,errors
 page.evaluate("face=mode=drop=order=plate=0;draw()")
 page.set_viewport_size({'width':390,'height':820})
 for j in range(4):
    page.locator("nav button").nth(j).click()
    assert page.evaluate('document.body.scrollWidth<=innerWidth')
 assert not errors,errors
 browser.close()
print('Four plates, 60 deletion tests, 53 templates, 6 faces, 720 word tests passed.')
