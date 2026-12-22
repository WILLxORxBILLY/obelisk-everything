const fs=require('fs'),path=require('path'),k=require('../Foundations/lib/katex.min.js'),{marked}=require('../Foundations/lib/marked.umd.js')
const chapters={'Start':'The reduction','Network':'Lost comparisons','Pool':'Pooled measurements','Curvature':'Entropy and geometry','join/Control':'Control','join/Time':'Time','join/Quantum':'Quantum memory','read/O':'Otherness','read/C':'CLOCK','read/J':'Joint records','read/B':'ONE BIT','read/P':'Prior art','read/X':'COPY','Scope':'Sources and verification'}
let nav='',body='',count=0
for(let [n,title] of Object.entries(chapters)){
 const p=n+'.md',id=path.basename(n)
 nav+='<a href="#'+id+'">'+title+'</a>'
 const eq=[]
 function math(src,displayMode){let i=eq.push(k.renderToString(src.trim(),{displayMode,strict:false,throwOnError:true,trust:false,output:'htmlAndMathml'}));count++;return 'KATEXMARK'+i+'END'}
 let input=fs.readFileSync(p,'utf8').replace(/\]\(([^)]+)\)/g,(all,t)=>{
 if(t.startsWith('#')||t.includes('://'))return all
 let [u,anchor]=t.split('#'),q=path.relative('.',path.resolve(path.dirname(p),u))
 if(!fs.existsSync(q)) console.log('Broken',p,q)
 if(q.endsWith('.md')&&q.slice(0,-3) in chapters)return '](#'+path.basename(q,'.md')+')'
 return ']('+encodeURI(q)+(anchor?'#'+anchor:'')+')'
 }).replace(/\$\$([\s\S]*?)\$\$|\\\[([\s\S]*?)\\\]/g,(_,a,b)=>math(a??b,true)).replace(/\$([^$\n]+?)\$|\\\((.+?)\\\)/g,(_,a,b)=>math(a??b,false))
 body+='<section id="'+id+'"><small>'+title.toUpperCase()+' &nbsp; / &nbsp; <a href="'+p+'">SOURCE</a></small>'+marked.parse(input).replace(/KATEXMARK(\d+)END/g,(_,i)=>eq[i-1])+'</section>'
}
console.log(count,'equations')
fs.writeFileSync('Reader.html',`<!doctype html><html lang="en"><meta charset=utf-8><title>Obelisk · What a comparison preserves</title><meta name="viewport" content="width=device-width, initial-scale=1"><link rel=stylesheet href="../Foundations/lib/katex.min.css">
<style>
*{box-sizing:border-box}body{margin:auto;max-width:1180px;display:grid;grid-template-columns:250px minmax(0,1fr);color:#162a30;background:#fcfbf6;font:18px/1.65 Georgia,serif}nav,small,h2{font:600 14px/1.6 system-ui}nav{position:sticky;top:0;height:100vh;overflow:auto;padding:5vh 20px}nav a{display:block;padding:4px 0;text-decoration:none}a{color:#04695d;overflow-wrap:anywhere;text-underline-offset:3px}small{color:#974627;letter-spacing:1.7px}section{padding:48px 5%;border-bottom:1px solid #b1c0bb}h1{font-size:2.25em;line-height:1.12;margin:.5em 0}h2{font-size:1.21em;margin:1.6em 0 .4em}th,td{text-align:left;padding:7px;border-bottom:1px solid #c9d6d0}table{font:15px/1.5 system-ui;border-collapse:collapse}.katex{font-size:1.04em}.katex-display,table{display:block;overflow:auto;padding:5px}p,li{overflow-wrap:anywhere}blockquote{margin:0;border-left:3px solid #bf542f;padding-left:18px}code{font-size:.86em}
@media(max-width:800px){body{display:block;font-size:16px}nav{position:static;height:auto;columns:2}section{padding:30px 6%}}@media print{nav{display:none}body{display:block;font-size:11pt}section{break-before:page}h2{break-after:avoid}}
</style><nav><small>OBELISK · 18 DEC</small>${nav}<hr><a href="../Derivations/Book.html">Earlier proof library ↗</a><a href="Turns.tsv">Turn table ↗</a></nav><main>${body}</main></html>`)
