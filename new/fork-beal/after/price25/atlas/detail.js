const ax=@ANSWERS@, folds=['F1','F2','F3','T']
function lookup(t){
 const z=[t%16,t>>4], turns=(a,s)=>s.reduce((x,j)=>D.acts[j][x],a)
 const f=[turns(z[0],[1,2]),turns(z[1],[2])], q=f.map(x=>ax.sign[x])
 const r=[q[0],q[0]^q[1],q[1],q[0]^q[1]]
 let w=[1,...range(8).map(i=>bit(t,i))]
 const combine=mask=>xor(mask.map(j=>w[j]))
 ax.gates.forEach(([a,b])=>w.push(combine(a)&combine(b)))
 return {z,f,r,w,y:ax.out.map(combine),p:[turns(ax.pi[z[0]],[1,2]),turns(ax.pi[z[1]],[2])]}
}
let sample25=range(256).map(lookup),idx25=5,who25=0,term25=0
function direct25(t,m){return sample25[t].r.every((a,i)=>a||!bit(m,i))?1:0}
function inspect25(j){
 term25=j
 const s=sample25[who25],bits=s.y[j],wires=mask=>mask.map(i=>'w'+i).join(' ⊕ ')
 const errors=sample25.filter(t=>t.y[j]).length
 $('omit25').textContent='Omit y'+j+' · '+errors+' of 256 answers flip. Here the result becomes '+(direct25(who25,idx25)^bits)+'.'
 $('mask25').textContent='y'+j+' = '+wires(ax.out[j])+'. w0 = 1. w1…w8 give A then B, low bit first. '+ax.out[j].filter(i=>i>8).map(i=>'w'+i+' = ('+wires(ax.gates[i-9][0])+') × ('+wires(ax.gates[i-9][1])+') = '+s.w[i]).join('. ')
 for(let b of $('trace25').children)b.setAttribute('aria-pressed',+b.dataset.n===j)
}
function mark25(t){
 who25=t
 const {z,f,r,y,p}=sample25[t],list=ax.lists[idx25-1]
 for(let b of $('patterns').querySelectorAll('button'))b.classList.toggle('chosen',+b.dataset.t===t)
 $('case25').textContent='Native case '+t+' · A = '+z[0]+' and B = '+z[1]
 table('taps25',['Site','Raw','After turns','Final sign'],z.map((a,i)=>tr(['AB'[i],a,f[i],ax.sign[f[i]]])))
 $('fold25').textContent=folds.map((k,i)=>k+' = '+r[i]).join('  ·  ')+'  →  product '+direct25(t,idx25)
 $('weight25').textContent='Mask '+idx25+' selects '+list.length+' of 224 coordinates. Their XOR is '+xor(list.map(j=>y[j]))+'.'
 $('trace25').innerHTML=list.map(j=>'<button data-n="'+j+'" onclick="inspect25('+j+')">y'+j+' = '+y[j]+'</button>').join('')
 if(list.length)inspect25(list.includes(term25)?term25:list[0])
 else{$('mask25').textContent='Empty XOR.';$('omit25').textContent='Identically zero. There is no term to omit.'}
 $('pull25').textContent=z.map((a,i)=>'AB'[i]+' maps '+a+' → '+ax.pi[a]+' with sign '+ax.sign[a]+'. Turning that image gives sign '+ax.sign[p[i]]+' versus '+ax.sign[f[i]]+' on the original.').join(' ')
}
function show25(m){
 idx25=m
 let labels=['',...range(16)].map(n=>'<span>'+n+'</span>').join(''),count=0
 for(let t=0;t<256;t++){
  if(t%16===0)labels+='<span>'+(t>>4)+'</span>'
  const i=16*(t%16)+(t>>4),a=direct25(i,m)
  count+=a
  labels+='<button aria-label="A '+(i%16)+', B '+(i>>4)+', answer '+a+'" data-t="'+i+'" class="'+(a?'on':'')+'" onclick="mark25('+i+')">'+a+'</button>'
 }
 $('question').value=m
 $('patterns').innerHTML=labels
 $('count25').textContent=count+' ones and '+(256-count)+' zeros · 216 products shared across the bank'
 mark25(who25)
}
$('question').innerHTML=range(15).map(i=>'<option value="'+(i+1)+'">'+folds.filter((n,j)=>bit(i+1,j)).join(' × ')+'</option>').join('')
$('question').onchange=()=>show25(+$('question').value)
show25(5)
mark25(sample25.findIndex((s,i)=>direct25(i,5)&&s.f.some((x,k)=>ax.sign[x]!==ax.sign[s.p[k]])))
