const fs=require('node:fs'),vm=require('node:vm'),assert=require('node:assert/strict');
class Element{
 constructor(){this.children=[];this.value=''}
 setAttribute(k,v){this[k]=v}
 scrollIntoView(){}
 append(...a){this.children.push(...a);this.firstChild=this.children[0]}
 replaceChildren(...a){this.children=[];this.append(...a)}
}
const ids={},document={getElementById:id=>ids[id]??=new Element(),createElement:()=>new Element(),querySelectorAll:()=>[new Element(),new Element()]};
const context=vm.createContext({document,window:{},location:{hash:''},setTimeout,clearTimeout,assert});
const file=fs.readFileSync('index.html','utf8');
for(const [,src,code] of file.matchAll(/<script(?: src="(.*?)")?>([\s\S]*?)<\/script>/g))vm.runInContext(src?fs.readFileSync(src,'utf8'):code,context);
vm.runInContext(`
assert.equal(primary.length,269);assert.equal(more.length,43114);assert.equal(hits.length,269);assert.equal(by('entries').children.length,24);
assert.ok(all.every(x=>x.length===9&&x.every(t=>typeof t==='string')));
for (const x of primary) {location.hash='#'+x[0];openHash();assert.equal(hits[0][0],x[0])}
for(const k of groups.keys()){q.value='';jump(k);assert.equal(hits.length,groups.get(k).length);page=Math.floor((hits.length-1)/per);render();assert.ok(by('entries').children.length)}
q.value='23/128';jump('All evidence');assert.ok(hits.some(x=>x[0]==='MS153'));
q.value='carrier-algebra';jump('Branch editions');assert.equal(hits.length,1);
q.value='invalidtermwithnoresults';jump('All evidence');assert.equal(hits.length,0);
`,context);
console.log('Passed. Catalogue IDs, filtering, extended index, pagination and empty state.');
