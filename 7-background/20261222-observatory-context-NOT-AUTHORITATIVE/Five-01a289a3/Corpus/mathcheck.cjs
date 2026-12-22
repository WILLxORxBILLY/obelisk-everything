const fs=require('fs'),katex=require('../Foundations/lib/katex.min.js')
let txt=fs.readFileSync('Book.html','utf8').split('const D=')[1].split(';\nconst $=')[0],D=JSON.parse(txt)
let total=0,bad=0
for(let [k,x] of Object.entries(D.docs)){
 let n=0
 function test(src,displayMode){
  try{katex.renderToString(src.trim(),{displayMode,throwOnError:true,strict:false,trust:false,output:'html'})}catch(e){bad++;console.log(k,JSON.stringify(src.slice(0,190)),e.message.slice(0,110))}
  n++;return ' eq '
 }
 let b=x.body.replace(/\$\$([\s\S]*?)\$\$|\\\[([\s\S]*?)\\\]/g,(_,a,b)=>test(a??b,true)).replace(/\$([^$\n]+?)\$|\\\((.+?)\\\)/g,(_,a,b)=>test(a??b,false))
 if(/[\x01-\x08\x0b\x0c]/.test(x.body)){bad++;console.log(k,'control characters')}
 console.log(k,n);total+=n
}
console.log({total,bad});if(bad)process.exitCode=1
