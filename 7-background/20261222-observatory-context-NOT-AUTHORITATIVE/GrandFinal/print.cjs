const fs=require('fs'),{chromium}=require('/Users/will/.codex/visualizations/2026/12/11/01a266ca-f048-7343-bc42-1cba1c37cadf/.preview/node_modules/playwright-core')
const assert=require('node:assert/strict')
const path=require('node:path')
;(async()=>{
assert.equal(process.env.HOME,'/Users/will')
const temp=fs.mkdtempSync('/tmp/obelisk-research-')
const ctx=await chromium.launchPersistentContext(temp,{executablePath:'/Applications/Google Chrome.app/Contents/MacOS/Google Chrome',headless:true,args:['--use-mock-keychain','--password-store=basic','--disable-background-networking','--no-first-run']})
try{
const p=await ctx.newPage(),errors=[]
p.on('pageerror',x=>errors.push(x.message))
await p.goto('file://'+path.resolve('index.html'))
await p.addStyleTag({path:'print.css'})
await p.emulateMedia({media:'print'})
await p.evaluate(async()=>{
 let a=el('article');a.innerHTML='<section><div class="flag">Obelisk Research Observatory  ·  Private edition</div><h1 class="hero">What an encounter<br>must leave behind</h1><p>Final synthesis of the Codex, Letta and Hermes investigations<br>20 December 2026</p><p style="margin-top:30pt">A public answer, a continuing capability and a history of the encounter can each require different information. Two experiments measure the difference.</p><div class="toc"></div><small>Open the accompanying local reader for the interactive experiment, earlier chapters, exported histories and per-session evidence. Source links refer to the originating workspace.</small></section>'
 for(let [i,d]of data.slice(0,11).entries()){
 let x=document.createElement('section');x.id=d.id;body(x,d.text,d.file)
 let label=(i+1).toString().padStart(2,'0')+'    /    '+d.title
 let flag=document.createElement('div');flag.className='flag';flag.textContent=label;x.prepend(flag);a.append(x)
 let link=document.createElement('a');link.href='#'+d.id;link.textContent=label;el('.toc').append(link)}
 await document.fonts.ready
})
await p.pdf({path:'Observatory.pdf',format:'A4',preferCSSPageSize:true,printBackground:true,outline:true,displayHeaderFooter:true,headerTemplate:'<div></div>',footerTemplate:'<div style="width:100%;font:9px Helvetica;margin:0 18mm;color:#40605c;display:flex;justify-content:space-between"><span>OBELISK     /     RESEARCH OBSERVATORY</span><span><span class="pageNumber"></span>     /     <span class="totalPages"></span></span></div>'})
console.log(errors)
}finally{await ctx.close();fs.rmSync(temp,{recursive:true,force:true})}
})().catch(e=>{console.error(e);process.exit(1)})
