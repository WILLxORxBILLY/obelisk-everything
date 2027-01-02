'use strict';
// Enumerate endpoint assignments independently of the partition enumeration in exact.py.
function mismatch(labels) {
  let bits=0;
  for(let i=0;i<3;i++)for(let j=0;j<3;j++)
    if(labels[i]!==labels[j+3])bits|=(1<<(3*i+j));
  return bits;
}
function parityWord(g) {
  let p=0;
  for(let i=0;i<3;i++)for(let j=0;j<3;j++)
    if(g&(1<<(3*i+j)))p^=(1<<i)|(1<<(3+j));
  return p;
}
function group(q) {
  const words=new Set(), records=new Map();
  if(q===0)for(let i=0;i<512;i++)words.add(i);
  else for(let n=0;n<q**6;n++){
    let indices=[],k=n;
    for(let i=0;i<6;i++){indices.push(k%q);k=Math.floor(k/q);}
    words.add(mismatch(indices));
  }
  for(const g of [...words].sort((a,b)=>b-a)){
    const r=parityWord(g);
    if(!records.has(r))records.set(r,[]);
    records.get(r).push(g);
  }
  return records;
}
function digits(k,n){return Array.from({length:n},(_,i)=>(k>>i)&1).join('');}
function renderGrid(doc){
  const $=s=>doc.getElementById(s);
  const sets=new Map([2,3,4,0].map(q=>[q,group(q)]));
  const keys=[...sets.get(0).keys()].sort((a,b)=>b-a);
  $('parities').innerHTML=keys.map(k=>'<option value="'+k+'">'+digits(k,3)+' · '+digits(k>>3,3)+'</option>').join('');
  $('parities').value='63';
  let q=3;
  function draw(){
    const p=Number($('parities').value), tables=sets.get(q).get(p);
    const total=[...sets.get(q).values()].reduce((v,a)=>v+a.length,0);
    for(const key of sets.keys())$('opt'+key).setAttribute('aria-pressed',String(q===key));
    $('nwords').textContent=total;
    $('nmatch').textContent=tables.length;
    $('notice').textContent= q===0?'Every entry can be set independently. Four corner entries determine the rest at fixed parities.':
        q===2?'The row, column and total parities determine each entry. Reversing all the labels preserves the table.':
        'Two rows sharing a match must have identical matches. '+(p===63?'The possibilities are all differences, or a rectangle of four agreements.':'This restriction rules out some tables compatible with the parities.');
    $('album').innerHTML=tables.map(g=>{
      let marks=digits(g,9);
      return '<div class="mini" role="img" aria-label="Rows '+marks.match(/.../g).join(', ')+'">'+[...marks].map(e=>'<span aria-hidden="true" class="dot d'+e+'">'+e+'</span>').join('')+'</div>';
    }).join('');
  }
  for(const key of sets.keys())$('opt'+key).onclick=()=>{q=key;draw();};
  $('parities').onchange=draw;
  draw();
}
if(typeof document!=='undefined')renderGrid(document);
if(typeof module!=='undefined')module.exports={mismatch,parityWord,group,renderGrid};
