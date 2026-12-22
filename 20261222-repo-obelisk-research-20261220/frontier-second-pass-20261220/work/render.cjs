const fs=require('fs'),{marked}=require('marked'),katex=require('katex')
let raw=fs.readFileSync('Audit.md','utf8'), equations=[],errors=[];
function protect(eq,tex,displayMode=false){
 if(tex.length>2100||(!displayMode&&tex.includes('\n')))return eq
 let item;
 try{item=katex.renderToString(tex,{output:'mathml',displayMode,throwOnError:true,strict:false})}
 catch(e){errors.push(tex.slice(0,180)); item=katex.renderToString(tex,{output:'mathml',displayMode,throwOnError:false,strict:false})}
 return 'OBEQ'+(equations.push(item)-1)+'ZZ'
}
raw=raw.replace(/\$\$([\s\S]*?)\$\$/g,(a,b)=>protect(a,b,true)).replace(/\\\[([\s\S]*?)\\\]/g,(a,b)=>protect(a,b,true)).replace(/\\\((.+?)\\\)/g,(a,b)=>protect(a,b)).replace(/\$([^$\n]+?)\$/g,(a,b)=>protect(a,b))
let html=marked.parse(raw).replace(/OBEQ([0-9]+)ZZ/g,(z,n)=>equations[+n])
html=html.replace(/<table>/g,'<div class="table"><table>').replace(/<\/table>/g,'</table></div>')
html=html.replace('<div class="table">','<div id="controls"><input id="filter" placeholder="Search ranks, titles and verdicts" aria-label="Search ranks"><select id="wave" aria-label="Publication wave"><option value="">All waves</option><option>W1</option><option>W2</option><option>W3</option><option>Archive</option></select><button id="clear">Reset</button><span id="shown"></span></div><div class="table" id="ranking">')
html=html.replace(/<p>(<a id="[^"]+"><\/a>)<\/p>/g,'$1')
html=html.replace(/<a id="(p[^"]+)"><\/a>\s*<h3>([^<]+)<\/h3>/g,'<h3 class="card" id="$1">$2</h3>')
html=html.replace(/<a id="(e[^"]+)"><\/a>\s*<h3>([^<]+)<\/h3>/g,'<h3 class="note" id="$1">$2</h3>')
html=html.replace(/<a id="([^"]+)"><\/a>\s*<h2>([^<]+)<\/h2>/g,'<h2 id="$1">$2</h2>')
html=html.replace(/<a href="http/g,'<a target="_blank" rel="noreferrer" href="http')
html=html.replace(/<a href="\/Volumes\//g,'<a href="file:///Volumes/').replace(/(<a href="file:\/\/\/Volumes\/[^"]*?):(\d+)"/g,'$1#L$2"')
const css=fs.readFileSync('work/layout.css','utf8'),js=fs.readFileSync('work/control.js','utf8')
const nav='<nav><strong>OBELISK II <span> / 20 DEC 2026</span></strong><a href="#matrix">01 Matrix</a><a href="#dossiers">02 Evidence</a><a href="#sleepers">03 Triage</a><a href="#roadmap">04 Sequence</a><a href="#eCoverage">Methods</a><a href="Decisions.csv">Ledger ↗</a></nav>'
fs.writeFileSync('index.html','<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Obelisk · Frontier audit II</title><style>'+css+'</style></head><body>'+nav+'<main>'+html+'</main><script>'+js+'</script></body></html>')
console.log('math',equations.length,'errors',errors.length,'scorecards',html.split('class="card"').length-1,'evidence',html.split('class="note"').length-1)
fs.writeFileSync('work/math-issues.txt',errors.join('\n'))
