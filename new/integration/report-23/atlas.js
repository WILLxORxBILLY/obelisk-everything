const $=k=>document.getElementById(k),ix=k=>$(k).selectedIndex,val=k=>$(k).value,set=(k,s)=>$(k).innerHTML=s;
const S=D.service,B=D.bills,words=S.histories,opts=a=>a.map(x=>'<option>'+x+'</option>').join('');
let focus=5;
set('z',opts(S.worlds.map(a=>a.z)));
function choose(w){let a=D.clock[val('n')].words;set('word',opts(a));$('word').value=a.includes(w)?w:a[0]}
function draw(){
 const n=val('n'),w=val('word'),z=+val('z'),f=ix('fault'),l=ix('tag'),v=ix('wit'),a=S.worlds.find(r=>r.z==z),h=words.find(y=>y.w===w);
 const [run,bit]=D.runs[[l,z,w,v,a.early?0:f].join('-')];
 $('tick').max=run.length-1;
 const k=+val('tick'),[lab,g,p]=run[k];
 set('bank',Array.from({length:10},(_,j)=>'<div class="'+(j>=g.length?'':j===7?'active':j===9?'bad':[36,96,67,99,100].includes(g[j]^z)?'actor':'')+'"><small>slot '+j+'</small><b>'+(j<g.length?(p[j]?'−':'+')+g[j]:'·')+'</b></div>').join(''));
 set('state',k+' / '+(run.length-1)+' · '+lab+(k===run.length-1?' · returned':''));
 set('sig',a.early?'Aborted before any accepted hit. The unchanged baseline can be cleared.':(v?'W⁻¹ X′ A':'s ⊕ final sign')+' = <b>'+bit+'</b><br>Predicted '+h.p+' ⊕ late insertion '+f+'. '+(bit?'Correct before closure.':'No correction needed.'));
 set('chart',a.early?'The first contact fails. Restore the seven opening moves.':'u t b c &nbsp; <b class="mono">'+a.mask[l].join(' ')+'</b> &nbsp; · &nbsp; '+(z?'displaced':'genuine')+'<br>128 → 128, fifth request refused.');
 set('echo',a.early?'Rollback has no completed history.':(z?'Stress play with a paired change at the silent issuer. ':'Genuine opening. ')+(a.square?'ABCABC fails here. AA works for this square.':'ABCABC is a negative closed correction here.')+' The slider uses local sign repair.');
 $('echo').className='note'+(z?' warn':'');
 const b=ix('broad'),c=ix('tariff')?(b?8:6):1,t=ix('task'),s=ix('audit'),get=i=>B[n].prices[[i,c,b,t,s].join(',')],m=get(v);
 const extra=n==44?(v?[0,1,2,3]:[0,2,3,5]):[0,0,0,0];
 const y=m.live.map((x,i)=>x+s*(i<4?extra[i]:x)),sum=y.reduce((a,b)=>a+b);
 if(sum+m.prefix+m.tail!==m.low)throw Error('incorrect total');
 const stages=['1','2','3','4−','4+','5','6','7'];
 set('bars',y.map((r,j)=>'<div>'+r+'<i style="height:'+Math.round(106*r/y[7])+'px"></i>'+stages[j]+'</div>').join(''));
 set('nums',[[m.low,'stop states'],[m.terminal,'clean final labels'],[22+2*v+c,'worst writes incl. repair']].map(([x,u])=>'<div class="box"><b class="big">'+x+'</b>'+u+'</div>').join(''));
 set('comp',[0,1].map(i=>{let d=get(i);return (i?'Held product':'Temporal samples')+' · <b>'+d.low+'</b><div class="bar" style="width:'+100*d.low/Math.max(get(0).low,get(1).low)+'%">'+[d.prefix,d.low-d.prefix-d.tail,d.tail].map(x=>'<b style="flex:'+x+'"></b>').join('')+'</div>'}).join(''));
 set('compare','Green covers opening and abort, blue the eight live cuts and rust the completed return. '+B[n].movers[t===2?1:0]+' words move the hub under the '+(t===2?'attempt':'hits')+' convention.');
 const q=s&&!v&&n==44?20:D.clock[n].history;
 set('bill','<b>'+m.prefix+' + '+sum+' + '+m.tail+' = '+m.low+'</b>. Sufficient fixed reads for a hidden bank &nbsp; '+q+' history + '+(b?6:0)+' chart. Also pay one refused attempt, '+(v?'one invariant read':'two samples')+(s?', nine version checks':'')+' and '+(9+v)+' resident roles. '+(s&&n==44?'Joint encoding saves two states on the temporal path.':''));
 const {colors,conflicts,clique}=B[n].roles,G=[...h.g.slice(0,5),...h.g.slice(4)],position=['X','1','2','3','4','R','5','6','7','8'],x=j=>29+j*61;
 set('buttons',position.map((r,j)=>'<button class="'+(j===focus?'active':'')+'" onclick="focusAt('+j+')">'+r+'<b>'+G[j]+'</b></button>').join(''));
 let edges=conflicts.slice().sort(([i,j],[k,l])=>Number(k===focus||l===focus)-Number(i===focus||j===focus));
 set('network','<svg viewBox="0 0 607 216" role="img" aria-label="Same grade conflict graph">'+edges.map(([i,j])=>'<path d="M'+x(i)+' 181 Q'+(x(i)+x(j))/2+' '+(154-(j-i)*33)+' '+x(j)+' 181" stroke="'+(G[i]===G[j]?'#143349':'#b9662e')+'" stroke-width="'+(i===focus||j===focus?3:1.3)+'" opacity="'+(i===focus||j===focus?1:0.35)+'" fill="none"/>').join('')+colors.map((c,j)=>'<circle cx="'+x(j)+'" cy="181" r="16" fill="'+(j===focus?'#a94e1f':'#046c67')+'"/><text x="'+x(j)+'" y="187" fill="white" text-anchor="middle">'+c+'</text>').join('')+'</svg>');
 set('clique','<h3>'+clique.length+' stamps are necessary and sufficient</h3>Pairwise conflicts on positions '+clique.join(', ')+' force this many colors. A single installed coloring works across the menu.');
 const older=G.map((r,j)=>r===G[focus]&&j<focus?j:-1).filter(j=>j>=0);
 set('game','<h3>Version '+focus+' · genuine chart</h3>'+(older.length?'A stale copy from '+older.join(' or ')+' has the same grade. Its bound stamp differs.':'This grade has no earlier match on the displayed word.')+' The audit returns equality alone.');
 const j=ix('attack');set('result',['Under the stated once-only promise, XORing mismatches detects a stale presentation. The issuing event must still be bound to the version.','A retagged copy gives exactly the genuine replies. The required freshness labels differ.','Skipping E leaves every occupied grade unchanged. Without a committed attempt, completion cannot be inferred.','Flip the central sign after the last hit. All grade reads agree but the required repair differs.','An equal signed copy passes every comparison. Identity is invisible to this interface.'][j]);$('result').className='note'+(j?' warn':'');
}
function focusAt(i){focus=i;draw()}
$('n').oninput=()=>choose(val('word'));
document.querySelectorAll('select,input').forEach(e=>e.addEventListener('input',draw));
for(let [id,w] of [['odd','ABCDDABC'],['even','ABCDDCBA']])$(id).onclick=()=>{choose(w);$('z').value=0;draw()};
$('prev').onclick=()=>{$('tick').stepDown();draw()};$('next').onclick=()=>{$('tick').stepUp();draw()};
$('end').onclick=()=>{$('tick').value=$('tick').max;draw()};
$('failed').onclick=()=>{$('z').value=S.worlds.find(r=>r.early).z;$('tick').value=8;draw()};
$('shifted').onclick=()=>{$('z').value=134;draw()};
let dist=Object.entries(D.price.cliques);$('hist').style.gridTemplateColumns='repeat('+dist.length+',1fr)';
set('hist',dist.map(([x,n])=>'<div class="'+(x==99?'sel':'')+'">'+n+'<i style="height:'+Math.round(108*n/150)+'px"></i>'+x+'</div>').join(''));
set('schedule','<tr><th>Cut</th><th>History projection</th><th>Labels</th></tr>'+['—','A ⊕ D','B, D','—','A ⊕ D','A, C','B','A + panel'].map((x,j)=>'<tr><td>'+['1','2','3','4−','4+','5','6','7'][j]+'</td><td>'+x+'</td><td>'+B.fast[1].live[j]+'</td></tr>').join(''));
choose('ABCDDABC');draw()
