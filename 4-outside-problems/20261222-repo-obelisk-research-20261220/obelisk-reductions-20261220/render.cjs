const {chromium}=require('playwright'), {marked}=require('marked'), katex=require('katex'),fs=require('fs'),path=require('path'),{pathToFileURL}=require('url');
const dir='output/pdf';fs.mkdirSync(dir,{recursive:true})
const nav=[['join','The price of a rare command'],['rate','The reversible capacity theorem'],['menu','Which questions are allowed?'],['graph','Why two steps cost 13 instead of 12'],['sharp','Sharp quantum tests and memory growth'],['qary','Noisy sums on finite abelian groups'],['group','Ordered products on every finite group'],['strategy','Publication choices across all 64 programs'],['checks','Evidence and prior work']];
const css=fs.readFileSync('../obelisk-revised-20261220/mobile.css','utf8').replaceAll('.accent','div.accent').replaceAll('.tag','div.tag')+' h1{font-size:31px} h2{font-size:25px} html,body{font-size:16.8px;line-height:1.38} section p{margin-bottom:11px} .katex-display{overflow:visible} .katex{font-size:1.02em} .menu a{padding:7px 0} .head{font-size:13px;letter-spacing:0.4px} .hero h1{font-size:33px} .tag{letter-spacing:.65px} th,td{padding:4px} .katex-html{overflow:visible} a{text-decoration-thickness:.7px} td .katex{white-space:normal} #join th{font-size:12px}';
const url=pathToFileURL(path.join(path.dirname(require.resolve('katex')),'katex.min.css')).href
function md(s){
 let parts=[]
 const math=(x,b)=>'XXMATH'+(parts.push(katex.renderToString(x.trim(),{throwOnError:true,strict:false,output:'html',displayMode:b}))-1)+'ENDXX'
 s=s.replace(/\$\$([\s\S]+?)\$\$/g,(_,x)=>math(x,true)).replace(/\$([^$\n]+)\$/g,(_,x)=>math(x,false))
 if(s.includes('$'))throw Error('unparsed math')
 return marked.parse(s).replace(/XXMATH(\d+)ENDXX/g,(_,i)=>parts[i])
}
let body='<section id="home"><div class="hero"><div class="tag">OBELISK &nbsp; / &nbsp; RESEARCH NOTE &nbsp; • &nbsp; 20 DEC 2026</div><h1>The cost of keeping an answer available</h1><p>What changes when a controller selects the next operation, a reader chooses a question or a reversible device must retain the past?</p></div><div class="menu">'+nav.map(([k,s],i)=>'<a href="#'+k+'"><em>0'+(i+1)+'</em><b>'+s+'</b></a>').join('')+'</div><p class="muted">Written proofs, finite checks and publication decisions. Tap a chapter to begin. Tap OBELISK to return here.</p></section>'
for(let [i,[k,s]]of nav.entries()){
 let content=fs.readFileSync(k+'.md','utf8')
 body+='<section id="'+k+'"><div class="top"><span>0'+(i+1)+' &nbsp; / &nbsp; RESEARCH NOTE</span><a href="#home">Contents</a></div>'+md(content).replace('OBELISKCHART',fs.readFileSync('chart.svg','utf8'))+'</section>'
}
fs.writeFileSync('reader.html','<!doctype html><html lang="en"><head><meta charset="UTF-8"><title>Obelisk | The cost of keeping an answer available</title><link rel="stylesheet" href="'+url+'"><style>'+css+'</style></head><body>'+body+'</body></html>')
async function run(){
 if(process.env.HOME!='/Users/will')throw Error('home changed')
 let profile=fs.mkdtempSync('/tmp/obelisk-synthesis-')
 let c=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run']})
 try{
 await c.route(/^https?:/,r=>r.abort())
 let p=await c.newPage()
 await p.goto(pathToFileURL(path.resolve('reader.html')).href)
 await p.emulateMedia({media:'print'})
 console.log(await p.evaluate(async()=>{
 await document.fonts.ready
 let bad=[]
 for(let el of document.querySelectorAll('.katex-display,td .katex,th .katex')){
 let w=el.closest('td,th')?.clientWidth||401;w-=el.closest('td,th')?9:0
 const k=el.querySelector('.katex-html')||el
 let obs=Math.max(k.scrollWidth,k.getBoundingClientRect().width)
 if(obs>w){let scale=w/obs*.97;el.style.fontSize=parseFloat(getComputedStyle(el).fontSize)*scale+'px';if(scale<.69)bad.push([k.textContent.slice(0,45),scale])}
 }
 const issues=[]
 for(let k of document.querySelectorAll('.katex-html .base,table,.tag')){
 let r=k.getBoundingClientRect()
 if(r.right>405||r.left< -1)issues.push([r.left,r.right,k.textContent.slice(0,60)])
 }
 return [document.body.scrollWidth,document.querySelector('#home').offsetHeight,bad,issues.slice(0,15),issues.length]
 }))
 let hf='font:11px Helvetica;color:#496571;width:100%;margin:0 26px;display:flex;justify-content:space-between'
 await p.pdf({path:'raw.pdf',preferCSSPageSize:true,printBackground:true,displayHeaderFooter:true,headerTemplate:'<div style="'+hf+'"><b>OBELISK</b><span>FOUNDATIONAL REDUCTIONS</span></div>',footerTemplate:'<div style="'+hf+'"><span>20 DEC 2026 &nbsp; / &nbsp; PRIVATE RESEARCH</span><span><span class="pageNumber"></span> &nbsp; / &nbsp; <span class="totalPages"></span></span></div>',tagged:true,outline:true,margin:{top:'41px',bottom:'44px',left:'26px',right:'26px'}})
 }finally{await c.close();fs.rmSync(profile,{recursive:true,force:true})}}
run().catch(e=>{console.error(e);process.exitCode=1})

