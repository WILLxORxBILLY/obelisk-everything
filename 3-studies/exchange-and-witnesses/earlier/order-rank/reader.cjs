// Node 22, marked 15.0.12 and katex 0.16.22. Static MathML, no runtime dependencies.
const fs=require('node:fs'), katex=require('katex'), {marked}=require('marked');
process.chdir(__dirname);
const chapters={guide:'Overview',space:'Register size',trade:'Order rank',joint:'Joint memory',sight:'Observation',borrow:'Borrowing',gram:'Compilation',checks:'Proof & replay'};
const parts=Object.keys(chapters);
let total=0, catalog=[];
function render(name,index) {
  let expr=[];
  const raw=fs.readFileSync(name+'.md','utf8').replace(/\\\[([\s\S]*?)\\\]|\\\(([\s\S]*?)\\\)/g,(_,a,b)=>{
    const math=katex.renderToString((a||b).trim(),{displayMode:!!a,output:'mathml',throwOnError:true,strict:'ignore'});
    expr.push(a?'<span class="display">'+math+'</span>':math);
    total++;
    return 'MATHBLOCK'+(expr.length-1)+'OUT';
  });
  let body=marked.parse(raw)
  .replace(/MATHBLOCK(\d+)OUT/g,(_,i)=>expr[+i])
  .replace(/href="(\w+)\.md"/g,(_,p)=>'href="#'+p+'"')
  .replace(/href="\/Users/g,'href="file:///Users')
  .replace(/<table>/g,'<div class="scroll"><table>').replace(/<\/table>/g,'</table></div>');
  body=body.replace(/<h([12])>(The [^<>]+ Theorem)<\/h[12]>/g,(_,n,title)=>{
    const id=title.toLowerCase().replace(/[^a-z0-9]+/g,'-');
    if(catalog.some(y=>y.id===id))throw Error('Repeated theorem '+title);
    catalog.push({id,title,name});
    return '<h'+n+' id="'+id+'">'+title+'</h'+n+'>';
  });
  return '<article id="'+name+'"><div class="cap">'+String(index+1).padStart(2,"0")+' &nbsp; / &nbsp; '+chapters[name]+'</div>'+body+'<a href="#top">Back to contents ↑</a></article>';
}
const css='*{box-sizing:border-box}html{scroll-padding-top:16px}body{margin:0;color:#112f31;background:#f8f6ef;font:19px/1.62 Georgia,serif}header,main{max-width:876px;width:92%;margin:auto}header{padding-top:32px}header b,.cap,small{font:650 12px/1.4 system-ui;letter-spacing:.115em;text-transform:uppercase;color:#a74923}nav{margin:22px 0 12px;display:flex;flex-wrap:wrap;gap:8px 20px;font:560 14px/1.6 system-ui}article{border-top:1px solid #adc1b9;margin-bottom:78px;padding:38px 0 0}h1,h2{line-height:1.12;font-weight:400;letter-spacing:-.036em;text-wrap:balance}h1{font-size:clamp(37px,5.3vw,59px);margin:15px 0 30px}h2{font-size:clamp(28px,3.7vw,38px);margin:46px 0 20px}h3{font:650 16px/1.4 system-ui;margin:26px 0 10px}p{margin:14px 0}a{color:#006353;text-underline-offset:3px;overflow-wrap:anywhere}a:hover{color:#a74923}.scroll,pre,.display{display:block;overflow:auto;max-width:100%}.display{padding:10px 2px;margin:10px 0}math[display=block]{margin:auto;width:max-content}math{font-size:1em}table{border-collapse:collapse;width:100%;font:15px/1.5 system-ui;background:#fffef8}th,td{padding:11px 16px;border-bottom:1px solid #c4cfc7}th{background:#ddebe1}pre{font:14px/1.6 monospace;background:#edeee7;padding:15px}li{margin:12px 0}code{font-size:.89em}figure{margin:34px 0;padding:25px;border:1px solid #b9c9c1;background:#fffef8}.ribbon{display:grid;grid-template-columns:repeat(22,1fr);gap:3px;font:650 13px/2.5 system-ui;color:white;text-align:center}.E{background:#075f50}.O{background:#a74923}.M{background:#635183}figcaption{margin-top:18px;font:13px/1.55 system-ui;color:#4d6261}@media(max-width:600px){body{font-size:17px}figure{padding:12px}.ribbon{font-size:10px;gap:1px}}@media print{article{page-break-before:always}nav,article>a{display:none}.display{overflow:visible;font-size:80%}body{background:white;font-size:12pt}}';
const contents=parts.map(p=>'<a href="#'+p+'">'+chapters[p]+'</a>').join('');

const essays=parts.map(render).join('');
const theoremList='<details class="catalog"><summary>'+catalog.length+' theorem headlines</summary><ol>'+catalog.map(o=>'<li><a href="#'+o.id+'">'+o.title+'</a></li>').join('')+'</ol></details>';
const exhibits=[['trace','Where the bit stays','Register · order rank'],['stack','Which pairs still tell?','Order · every budget'],['sight','One probe, sixteen addresses','Observation · cuts'],['privacy','Can a swap keep a secret?','Compiler · transcript'],['selector','The three-flip selector','Operations · truth table']];
const gallery='<div class="gallery">'+exhibits.map(([u,t,v])=>'<a href="'+u+'.html"><span>'+v+' ↗</span>'+t+'</a>').join('')+'</div>';
const layout='@media(max-width:365px){p>.katex,li>.katex{display:inline-block;max-width:100%;overflow-x:auto;vertical-align:middle}}.gallery{display:grid;grid-template-columns:1fr 1fr;gap:1px;background:#36535e;border:1px solid #21434a;margin:20px 0}.gallery a{background:#0c222f;color:#f2f5ef;text-decoration:none;padding:16px 20px;font:400 23px/1.3 Georgia,serif}.gallery span{margin-bottom:5px;display:block;color:#8ce5d2;font:550 11px/1.3 system-ui;text-transform:uppercase;letter-spacing:.105em}.gallery a:hover{background:#163e4d}.catalog{margin:15px 0 25px}.catalog summary{color:#005643;cursor:pointer;font:600 15px/1.5 system-ui}.catalog ol{columns:2;line-height:1.21;font-size:16px}.catalog li{break-inside:avoid;margin-top:0}h1:target,h2:target{background:#daefe2}body{overflow-wrap:anywhere}.display,.scroll{overflow-wrap:normal}article{min-width:0}math{overflow-wrap:normal}@media(max-width:540px){.gallery{grid-template-columns:1fr}.gallery a{font-size:20px;padding:12px 16px}.catalog ol{columns:1}header{padding-top:15px}}';
const html='<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1"><title>The price of erasing order · Obelisk</title><style>'+css+layout+''+'.gallery a{background:#091625}.gallery a:first-child{grid-column:1/-1}.gallery span{color:#65ead5}article:first-of-type{padding-top:22px}article:first-of-type h1{margin-top:10px}.display{overflow-y:hidden}body{font-size:19px}p,li{hyphens:auto}table{min-width:360px}tr{break-inside:avoid} @media print{.gallery,nav,.catalog,article>a{display:none}article{break-before:page;margin-bottom:0}article:first-child{break-before:auto}h1,h2,h3{break-after:avoid}body{font-size:11pt}h1{font-size:25pt}h2{font-size:19pt}header,main{width:100%}.display{font-size:10.5pt;overflow:visible}.scroll{overflow:visible}table{font-size:10pt}}'+'</style></head><body><header id="top"><b>Obelisk &nbsp; / &nbsp; The price of erasing order</b>'+gallery+'<nav>'+contents+'</nav>'+theoremList+'</header><main>'+essays+'</main></body></html>';
if(/MATHBLOCK|katex-error/.test(html))throw Error('Math rendering failure');
fs.writeFileSync('Index.html',html);
fs.writeFileSync('Theorems.md','# The price of erasing order\n\n[Reader](Index.html) · '+catalog.length+' theorems\n\n'+catalog.map((o,i)=>(i+1)+'. ['+o.title+'](Index.html#'+o.id+')').join('\n')+'\n');
console.log(parts.length,'chapters,',catalog.length,'unique theorem headings,',total,'math expressions');
