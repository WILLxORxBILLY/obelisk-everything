const {JSDOM}=require("jsdom"),fs=require('node:fs'),assert=require('node:assert');
let dom=new JSDOM(fs.readFileSync('index.html','utf8'),{runScripts:'dangerously'}),d=dom.window.document,$=s=>d.querySelector(s),shown=()=>Array.from(d.querySelectorAll('#ranking tbody tr')).filter(r=>!r.hidden);
assert.equal(shown().length,50);assert.equal(d.querySelectorAll('h3.card').length,50)
$('#wave').value='W1';$('#wave').onchange();assert.equal(shown().length,24)
$('#filter').value='B03a';$('#filter').oninput();assert.equal(shown().length,1)
$('#clear').click();assert.equal(shown().length,50)
$('#ranking thead th:nth-child(10)').click();assert.equal(shown()[0].cells[9].textContent,'-5')
$('#ranking thead th:nth-child(10)').click();assert.equal(shown()[0].cells[9].textContent,'+5')
$('#clear').click();assert.equal(shown()[0].cells[0].textContent,'1')
for(let l of d.querySelectorAll('a[href^="#"]')) assert(d.getElementById(l.hash.slice(1)))
console.log('DOM checks passed for 50 rows, wave selection, B03a search, reset, wait sorting, both directions and all anchor targets.')
