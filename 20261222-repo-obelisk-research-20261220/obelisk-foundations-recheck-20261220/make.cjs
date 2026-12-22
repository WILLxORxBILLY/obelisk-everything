const fs=require('fs'),path=require('path'),os=require('os'),{marked}=require('marked'),{JSDOM}=require('jsdom'),katex=require('katex'),{chromium}=require('playwright');
const load=f=>fs.readFileSync(f,'utf8')
const esc=s=>String(s).replaceAll('&','&amp;').replaceAll('<','&lt;').replaceAll('>','&gt;');
const sty=load('mobile.css'),url=require('url').pathToFileURL(path.join(path.dirname(require.resolve('katex')),'katex.min.css')).href
const nav=(id,l)=>'<a href="#'+id+'">'+l+'</a>'
const top=(caption)=>'<div class="top"><span>'+caption+'</span>'+nav('start','Contents')+'</div>'
const page=(id,title,body,cl='')=>'<section id="'+id+'" class="'+cl+'">'+top(title)+body+'</section>'
const cover=(n,t,sub,items,foot)=>'<section id="start"><div class="hero"><div class="tag">Obelisk &nbsp; / &nbsp; '+n+' &nbsp; • &nbsp; 20 Dec 2026</div><h1>'+t+'</h1><p>'+sub+'</p></div><div class="menu">'+items.map(([id,label],i)=>nav(id,'<em>'+String(i+1).padStart(2,'0')+'</em><b>'+label+'</b>')).join('')+'</div><p class="muted">'+foot+'</p></section>'
let err=[]
function md(s){
 let eq=[]
 function protect(m,t,displayMode=false){
  try{let h=katex.renderToString(t.trim(),{displayMode,output:'html',macros:{'\\F':'\\mathbb{F}','\\HC':'\\mathrm{HC}','\\AND':'\\mathrm{AND}'},throwOnError:true,strict:false});return 'XXFORM'+(eq.push(h)-1)+'ENDXX'}
  catch(e){err.push(t.slice(0,110));return esc(t)}
 }
 s=s.replace(/^<a id=.*$/gm,'').replace(/\$\$([\s\S]*?)\$\$/g,(x,t)=>protect(x,t,true)).replace(/\\\[([\s\S]*?)\\\]/g,(x,t)=>protect(x,t,true)).replace(/\\\((.+?)\\\)/g,(x,t)=>protect(x,t)).replace(/\$([^$\n]+?)\$/g,(x,t)=>protect(x,t))
 return marked.parse(s).replace(/XXFORM(\d+)ENDXX/g,(_,i)=>eq[i])
}
const prepare=x=>x
const book=()=>{
 let pages=load('book.md').trim().split(/^@/m).slice(1).map(t=>{let [header,...body]=t.split('\n');return [...header.split('|'),body.join('\n')]})
 return cover('04','The missing foundations','Critical binary width, entropy and P versus NP. A correction to the portfolio audit.',pages.map(([id,cap,title])=>[id,title]),'Tap any title. Each chapter links back to this page.')+pages.map(([id,cap,title,body],i)=>page(id,String(i+1).padStart(2,'0')+' / '+cap,md(body))).join('')
}
const all=[['Obelisk-Foundations',book,'Foundations']]
async function run(){
 if(process.env.HOME!='/Users/will')throw Error('home changed')
 let profile=fs.mkdtempSync('/tmp/obelisk-reader-')
 let context=await chromium.launchPersistentContext(profile,{headless:true,executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--disable-sync','--no-first-run']})
 try{
 await context.route(/^https?:/,r=>r.abort())
 for(let [name,build,title] of all){
 if(process.argv[2]&&!name.includes(process.argv[2]))continue
 const p=await context.newPage()
 p.on("console",m=>console.log(m.text()))
 let body=prepare(build(),name)
 let f='tmp/pdfs/'+name+'.html'
 fs.writeFileSync(f,'<!doctype html><html lang="en"><head><meta charset="utf-8"><title>Obelisk | '+title+'</title><link rel="stylesheet" href="'+url+'"><style>'+sty+'</style></head><body>'+body+'</body></html>')
 await p.goto(require('url').pathToFileURL(path.resolve(f)).href)
 await p.emulateMedia({media:'print'})
 let checks=await p.evaluate(async()=>{
 await document.fonts.ready
 for(let s of document.querySelectorAll("section")){if(s.offsetHeight>705)s.classList.add("small");if(s.offsetHeight>705)s.classList.add("tiny");if(s.offsetHeight>705)console.log(s.id,s.offsetHeight)}
 for(let c of document.querySelectorAll('.card')){
   if(c.offsetHeight>701)c.classList.add('small')
   if(c.offsetHeight>701&&!c.querySelector('h3'))c.classList.add('tight')
   if(c.offsetHeight>701&&c.querySelector('h3')){
    c.classList.remove('small')
    let h=c.querySelector('h3')
    h.innerText=c.id.slice(1)+' · Score rationale'
    if(h.offsetTop-c.offsetTop<690)c.classList.add('long')
   }
 }
 for(let l of document.querySelectorAll('.rec'))if(l.offsetHeight>705)l.style.breakInside='auto'
 let bad=[]
 for(let x of document.querySelectorAll('.katex-display,pre')){
  if(x.scrollWidth>x.clientWidth+1){
   let ratio=x.clientWidth/x.scrollWidth
   x.style.fontSize=(parseFloat(getComputedStyle(x).fontSize)*ratio*0.96)+'px'
  }
 }
 for(let el of document.querySelectorAll('.katex,.tile,.rec,.menu a,pre,.reason')){
 let rect=el.getBoundingClientRect()
 if(rect.right>405||rect.left< -1||el.scrollWidth>el.clientWidth+5&&el.clientWidth>0)bad.push([el.textContent.slice(0,60),rect.right,el.scrollWidth,el.clientWidth])
 }
 return [document.body.scrollWidth,document.querySelectorAll('a').length,bad.length,bad.slice(0,5)]})
 console.log(name,checks)
 let head='<div style="font:11px Helvetica;color:#496571;letter-spacing:1.3px;width:100%;margin:0 26px;display:flex;justify-content:space-between"><b>OBELISK</b><span>'+title.toUpperCase()+'</span></div>'
 let foot='<div style="font:11px Helvetica;color:#496571;width:100%;margin:0 26px;display:flex;justify-content:space-between"><span>20 DEC 2026 &nbsp; / &nbsp; PRIVATE RESEARCH</span><span><span class="pageNumber"></span> &nbsp; / &nbsp; <span class="totalPages"></span></span></div>'
 await p.pdf({path:'output/pdf/'+name+'.pdf',preferCSSPageSize:true,printBackground:true,displayHeaderFooter:true,headerTemplate:head,footerTemplate:foot,tagged:true,outline:true,margin:{top:'41px',bottom:'44px',left:'26px',right:'26px'}})
 await p.close()
 }
 }finally{await context.close();fs.rmSync(profile,{recursive:true,force:true})}
 console.log('math errors',err.length,err.slice(0,30))
}
run().catch(e=>{console.error(e);process.exitCode=1})
