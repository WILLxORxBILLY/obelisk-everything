const fs=require('fs'),assert=require('assert'),{marked}=require('../Foundations/lib/marked.umd.js')
const data=JSON.parse(fs.readFileSync('Book.html','utf8').split('const D=')[1].split(';\nconst $=')[0])
let n=0,links=0
for (let [k,x] of Object.entries(data.docs)){
 const body=x.body.replace(/\$\$[\s\S]*?\$\$|\$[^$\n]+?\$/g,'FORM')
 const h=marked.parse(body)
 assert(h.includes('<h1>'),k)
 for(let m of h.matchAll(/href="([^"]+)"/g)){
  let t=m[1].split('#')[0]
  if(m[1].startsWith('#book/'))assert(data.docs[m[1].slice(6)],m[1])
  else if(m[1].startsWith('#file/'))assert(data.files[m[1].slice(6)],m[1])
  else if(t.startsWith('file://'))assert(fs.existsSync(decodeURI(t.slice(7))),t)
  else if(t&&!t.includes('://')&&!t.includes('&amp;'))assert(fs.existsSync(decodeURI(t)),t)
  links++
 }
 n+=x.body.trim().split(/\s+/g).length
}
for(let [f,i] of data.index.decls.concat(data.index.sections))assert(data.files[f].body.split('\n',i).length===i)
for(let r of data.ledger.rows)assert(data.turns[r.id].length===r.bodies)
console.log('documents',Object.keys(data.docs).length,'words',n,'links',links,'turns',data.ledger.rows.length,'files',Object.keys(data.files).length,'declarations',data.index.decls.length,'headings',data.index.sections.length)
