const corpus=forms.bad.concat(forms.good);
function showMatrix(){
 const d=+val('candidate'),a=corpus.find(r=>r.d===d);
 put('funnel',nums([['Calibrated',1024],['Basis pass',52],['Spurious',20],['Frame products',32,true]]));
 put('matrix',table(['d',...forms.pairs.map((p,j)=>btn('data-pair="'+j+'"',p.join(''),bit(mask,j))),'Panel'],forms.bad.map(r=>[btn('data-d="'+r.d+'"',r.d,r.d===d),...r.flags.map((a,j)=>'<i title="'+(a?'Fails at y = '+a.y:'Pass')+'" class="'+(a?bit(mask,j)?'focus':'fill':'')+'"></i>'),mask&r.mask?'Reject':'Pass'])));
 const pass=forms.bad.filter(r=>!(r.mask&mask)).length;
 put('survive',nums([['Tests',weight(mask)],['False left',pass,!pass],['Real left',32],['Minimum panels',forms.costs[3]]])+'Three whole-map tests are necessary and sufficient among these 15. Deep green marks selected failures. Grey marks failures outside your panel.');
 put('witness',table(['x','y','z','First','Second','Bit'],queries.map((r,i)=>r.concat(a.witness[i])))+'<p>Candidate '+d+(a.mask?' fails reuse.':' is a frame product.')+' All 20 spurious products give 01 or 10. All 32 frame products give 00.</p>');
}
function panel(id){
 page=id;document.querySelectorAll('section').forEach(t=>t.hidden=t.id!==id);
 document.querySelectorAll('[data-view]').forEach(t=>t.setAttribute('aria-pressed',t.dataset.view===id));
 $('controls').hidden=id==='defects';$('bits').hidden=id==='pilots'||id==='aggregate';
}
function reset(){
 const n=+val('rank');p=[16,32,n===8?64:1];
 put('lane',seq(n,i=>'<option value="'+i+'">'+(i+1)+'</option>').join(''));
 $('omit').value='-1';$('bad').value='real';$('lane').value='3';$('frame').value='U';$('stage').value=3;$('route').value='real';$('kind').value='common';views();
}
put('route',Object.entries(routes).map(([k,v])=>'<option value="'+k+'">'+v+'</option>').join(''));
put('candidate',corpus.map(r=>'<option value="'+r.d+'">'+r.d+(r.mask?' · false':' · frame')+'</option>').join(''));
for(let k of ['lane','frame','kind','route','candidate'])$(k).onchange=views;
$('stage').oninput=views;$('rank').onchange=reset;
document.onclick=e=>{
 const a=e.target.dataset,id=e.target.id;if(a.view)return panel(a.view);
 if(id==='reset')return reset();
 if(id==='print')return window.print();
 if(a.bit){let [j,i]=a.bit.split('-');p[j]^=1<<i}
 else if(a.pair)mask^=1<<a.pair;
 else if(a.d)$('candidate').value=a.d;
 else if(id==='prev')$('stage').stepDown();
 else if(id==='next')$('stage').stepUp();
 else if(id==='minimal')mask=7;
 else if(id==='clear')mask=0;
 else if(id==='all')mask=32767;
 else return;
 const sl=$('matrix').firstChild.scrollLeft;
 views();$('matrix').firstChild.scrollLeft=sl;
 if(a.bit||a.pair||a.d)$(a.bit?'bits':'matrix').querySelector('[data-'+(a.bit?'bit':a.pair?'pair':'d')+'="'+(a.bit||a.pair||a.d)+'"]').focus({preventScroll:true});
};
reset();panel('echo');
