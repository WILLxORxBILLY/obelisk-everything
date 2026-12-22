const fs=require('fs'), {marked}=require('marked'),katex=require('katex')
const get=p=>fs.readFileSync(p,'utf8')
const css=get('style.css')
const more=['Evidence','Memory','Quantum','Lifts','Return','logic/QuantumReview','logic/Foundations','frontier/Frontier','tripod/GraphReview','tripod/Review','frontier/Graph']
function render(name,main){
let raw=get(name+'.md'), eq=[],dir=name.includes('/')?'../':''
function math(x,t,displayMode=false){
 let val=katex.renderToString(t,{displayMode,output:'mathml',strict:false,throwOnError:true})
 return 'AXM'+(eq.push(val)-1)+'Z'
}
raw=raw.replace(/\$\$([\s\S]*?)\$\$/g,(x,t)=>math(x,t,true)).replace(/\\\[([\s\S]*?)\\\]/g,(x,t)=>math(x,t,true)).replace(/\\\((.+?)\\\)/g,(x,t)=>math(x,t)).replace(/\$([^$\n]+?)\$/g,(x,t)=>math(x,t))
let html=marked.parse(raw).replace(/AXM(\d+)Z/g,(_,n)=>eq[n]).replace(/<table>/g,'<div class="grid"><table>').replace(/<\/table>/g,'</table></div>')
html=html.replace(/<p>(<a id="[^"]+"><\/a>)<\/p>/g,'$1').replace(/<a id="([^"]+)"><\/a>\s*<h([23])>([^<]*)<\/h\2>/g,'<h$2 id="$1">$3</h$2>')
for(const path of more)if(main||dir==='')html=html.replaceAll('href="'+path+'.md"','href="'+path+'.html"')
if(main)html=html.replace('<p><strong>Three distinct decisions.',require('./plots.cjs')+'<p><strong>Three distinct decisions.').replace('<div class="grid"><table>',get('controls.txt')+'<div class="grid ranking"><table id="rank">').replace('<div id="explorer"></div>',get('explorer.txt'))
const nav='<nav><a class="brand" href="'+dir+'index.html">OBELISK &nbsp; / &nbsp; 20 DEC 26</a>'+['matrix','dossiers','sleepers','roadmap','library','receipt'].map((id,i)=>'<a href="'+(main?'':dir+'index.html')+'#'+id+'">'+['Matrix','Dossiers','Survivors','Roadmap','Library','Receipt'][i]+'</a>').join('')+'</nav>'
let data=main?'<script>const bank='+get('lookup.json').replaceAll('<','\\u003c')+';\n'+get('ui.js')+'</script>':''
let title=raw.split('\n')[0].replace(/^# /,'')
fs.writeFileSync((main?'index':name)+'.html','<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>'+title+'</title><style>'+css+'</style><body>'+nav+'<main>'+html+'</main>'+data+'</body></html>')
console.log(name,eq.length,'formulas')
}
for(let name of more)render(name,false)
render('Report',true)
