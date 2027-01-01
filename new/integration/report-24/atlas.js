const $=id=>document.getElementById(id), put=(id,v)=>$(id).innerHTML=v, ix=id=>$(id).selectedIndex, val=id=>$(id).value;
const opts=xs=>xs.map(s=>'<option>'+s+'</option>').join(''),fmt=x=>x.toLocaleString('en-US'),wcol='#046c67',fire='#b94e1a';
const block=()=>DATA.stream[val('n')],plans=()=>DATA.front.plans[ix('tag')],pick=()=>plans()[ix('plan')],routes=()=>block().new.routes;
let k=9;
const labels=['0','1','2','2′','3','4','4′','5','7'];
function selectWord(){
 const a=routes().filter(([w])=>w.toUpperCase()==val('w'));
 put('miss',opts(a.map(([w])=>w.toUpperCase()===w?'All fresh':'Position '+(1+w.search(/[a-z]/)))));
 $('miss').selectedIndex=Math.max(0,a.findIndex(([w])=>w[4]==='e'))
}
function menu(){put('w',opts(routes().map(([w])=>w).filter(w=>w===w.toUpperCase())));$('w').value='ABCDEDCBA';selectWord()}
function step(j){k=j;draw()}
function plan(j){
 $('plan').selectedIndex=$('plan2').selectedIndex=j;
 const P=pick();put('loc',opts(['None',...P.grades.map((g,i)=>i===7?'':'Slot '+i).filter(Boolean)]));
 $('loc').selectedIndex=P.grades.length-1;draw()
}
function draw(){
 const obj=block(),Q=obj.new.q, [w,T]=routes().filter(([v])=>v.toUpperCase()===val('w'))[ix('miss')];
 const [q,r]=T[k],d=Q[q],e=d.in.find(x=>x[2]<=r&&r<x[3]), g=ix('tag'),p=pick(),i=ix('plan');
 put('trace',T.map(([a,b],j)=>'<button onclick="step('+j+')" class="'+(j===k?'active':w[j-1]==='e'?'hot':'')+'">'+(w[j-1]||'0')+'<b>'+Q[a].g+'</b></button>').join(''));
 $('undo').disabled=!k;$('go').disabled=k===9;
 put('status','Cut '+k+' · '+(k<5?'awaiting E':'E committed')+' · '+(d.seen?'stale seen':'fresh so far'));
 put('address','<div class="big">q '+q+' &nbsp; j '+r+'</div><p>'+d.count+' prefix'+(d.count===1?'':'es')+' lead here · '+(d.in.length||'no')+' incoming block'+(d.in.length===1?'':'s')+'</p>');
 put('interval',d.in.map(x=>'<div class="'+(x===e?'sel':'')+'" style="flex:'+ (x[3]-x[2])+'">'+(x===e?'<b style="left:'+100*(r-x[2]+0.5)/(x[3]-x[2])+'%"></b>':'')+'</div>').join(''));
 put('legend',d.in.map(([a,b,l,u])=>b+' ['+l+', '+u+')').join(' · ')||'Root has no incoming edge.');
 let history='',x=q,y=r;
 while(x){
    const [z,c,l,h]=Q[x].in.find(a=>a[2]<=y&&y<a[3]);
    x=z;y-=l;history=c+history;
 }
 if(y!==0||history!==w.slice(0,k))throw Error('bad inverse');
 put('previous',e?'<div class="big">'+e[1]+' → ('+e[0]+', '+(r-e[2])+')</div><p>Subtract '+e[2]+' from '+r+' inside the unique incoming interval.</p>Recovered prefix &nbsp;<b class="mono">'+history+'</b>':'At root. Nothing to invert.');
 put('bars',obj.new.live.map((n,j)=>'<div class="'+(j===k?'sel':'')+'">'+n+'<i style="height:'+Math.round(114*n/obj.new.live[9])+'px"></i>'+j+'</div>').join(''));
 put('res','<table><tr><th>Obligation</th><th>Plain</th><th>Audited</th></tr>'+[['Q','Signed futures'],['prefix','Label rollback'],['local','Peak per grade'],['index','Peak per residual']].map(([key,name])=>'<tr><td>'+name+'</td><td>'+obj.old[key]+'</td><td>'+obj.new[key]+'</td></tr>').join('')+'</table>');
 put('line','At this cut, '+obj.new.monitor[k]+' residual classes suffice for future validity, formal sign and stale status. Unlabelled reversal needs '+obj.new.live[k]+' records. The installed stamp alphabet has '+obj.stamp.clique.length+' values.');
 const cap=+val('cap'),V=obj.prices,axis=['D','h','writes'][ix('axis')],max=Math.max(...V.map(a=>a[axis])),y0=y=>278-232*y/max,x0=x=>73+34*(x-5);
 let svg='';
 for(let j=0;j<=4;j++){
   const m=Math.round(max*j/4),z=y0(m);svg+='<path d="M64 '+z+'H503" stroke="#cdd8d4"/><text x="59" y="'+(z+5)+'" text-anchor="end" fill="#405b65" style="font-size:13px">'+fmt(m)+'</text>'
 }
 for(let n=5;n<=17;n+=2)svg+='<text x="'+x0(n)+'" y="300" fill="#405b65" text-anchor="middle">'+n+'</text>';
 svg+='<text x="285" y="325" fill="#405b65" text-anchor="middle">Signed reads</text>';
 for(let j=0;j<V.length;j++){
    const a=V[j], col=j===i?fire:a.reads>cap?'#9eaeb6':wcol;
    let x=x0(a.reads),y=y0(a[axis]);
    if(j===6 && ix('axis')===0)y-=3;
    const shift=a.reads===12&&j===4?22:-13;
    svg+='<g onclick="plan('+j+')"><circle cx="'+x+'" cy="'+y+'" r="'+(j===i?9:6)+'" fill="'+col+'"/><text text-anchor="middle" x="'+x+'" y="'+(y+shift)+'" fill="'+col+'">'+labels[j]+'</text><title>'+a.name+' · '+a[axis]+'</title></g>'
 }
 put('dots',svg);put('money',cap+' reads');
 const best=V.filter(o=>o.reads<=cap).sort((a,b)=>a.D-b.D)[0],v=V[i];
 put('best','<div class="big">'+fmt(best.D)+'</div><p>'+best.name+' · '+best.reads+' signed reads · '+best.writes+' worst writes</p>');
 put('budget','<b>'+fmt(v.D)+' states</b> · '+v.writes+' worst writes plus E<br>'+p.h+' marker states × '+(obj.new.prefix-obj.new.live[9])+' live prefixes<br>'+p.s+(p.s===1?' sample':' samples')+' at each end + '+p.r+' products = '+p.reads+' reads');
 put('totals','Opening '+v.start+' + live '+fmt(v.live)+' + return '+fmt(v.tail)+' + corrections '+fmt(v.repair)+' = <b>'+fmt(v.D)+'</b>. The restored receipt has '+fmt(v.receipt)+' possible codes.');
 const c0=DATA.reread[g][i].costs[val('root')],newD=v.start+v.live+(v.tail+v.repair)*c0.fibre;
 put('reread',val('root')+' allowed · read '+(c0.read.length?'slots '+c0.read.join(', '):'no slots')+' · '+c0.fibre+' labels per diagnosis · <b>'+fmt(newD)+' stop states</b>. The actual letters need no extra reads.');
 const loc=ix('loc')===0?-1:Number(val('loc').split(' ')[1]),u=w.toUpperCase().replace('E','');
 let parity=0;for(let a=0;a<u.length;a++)for(let b=0;b<a;b++)parity^=+(u[b]>u[a]);
 const theta=parity^ix('flip'),c=p.closed[7]*theta^(p.closed[loc]||0),m=p.mark[7]*theta^(p.mark[loc]||0);
 const dec=p.locator.filter(([y,t])=>y===c&&t===m);
 if(dec.length!==1||dec[0][2]!==theta||dec[0][3]!==loc)throw Error('bad diagnosis');
 put('shelf',p.grades.map((a,j)=>'<button disabled class="'+(j===7?'active':j===loc?'hot':'')+'">'+j+'<b>'+a+'</b></button>').join(''));
 put('mask','Sampled slots &nbsp;<b>'+(p.slots.join(', ')||'none')+'</b><br>Temporal difference &nbsp;<b class="mono">'+(p.d?m.toString(2).padStart(p.d,'0'):'—')+'</b><br>Closed products &nbsp;<b class="mono">'+c.toString(2).padStart(p.r,'0')+'</b><p>'+p.locator.length+' distinct diagnoses</p>');
 put('fix','Formal parity '+parity+' · observed phase '+theta+'<p>Correct '+([theta?'target 7':'',loc<0?'':'slot '+loc].filter(Boolean).join(' and ')||'nothing')+'.</p>Close '+p.k+' diagnostic children, invert five hits and the silent write, then close slot 8.');
 put('recovered','This execution needs <b>'+(22+2*p.k+theta+Number(loc>=0))+'</b> successful actions and the committed E refusal. The actual prefix remains recoverable from the retained receipt.');
 put('counter',['Omit E at the silent cut or substitute a different miss. Both preserve the signed payload. Only a committed comparison distinguishes the attempts.','Use an actor in one contact and an equal driver in another. Both marginal counts can be one without any joint handoff.','Equal signed words with copied stamps agree on every value test. An exclusive continuing connection is required.','A lone product witness changes sign identically under a target flip and a child flip. The two corrections differ.','Different prefixes can have identical signed futures. Even the previous stale status can be lost if the index is discarded.','A flip after the last protected read survives a common correction. The trusted interval must extend through the inverse.'][ix('attack')]);
 const ap=DATA.actor[[val('n'),g].join(',')];
 put('aperture','Roster '+val('tag')+' · '+val('n')+' words<p><b>'+ap.joint+' combined adaptive reads</b> versus '+ap.separate+' actor and 5 audit reads optimized separately. Fixed timing costs '+(ap.price+obj.stamp.fixed)+'.</p>Also charge nine mandatory guard responses. These counts use the optional live comparison socket.');
 put('shifts','For a hidden chart and the attempted-input map, the target-only service needs '+obj.stress.filter(a=>a.map===2&&a.cost===1).map(a=>'<b>'+fmt(a.D)+'</b> '+(a.k?'witness':'temporal')).join(' or ')+'.<p>Budget five adaptive or six fixed grade reads after source-bound actions. With an extra fault, the nine-role calibrated service uses '+fmt(DATA.joint.totals[val('n')][2].states)+' stops and 17 signed reads. The child frontier uses the genuine chart.</p>')
}
for(let j of ['n','w','miss','tag','axis','cap','root','flip','loc','attack'])$(j).oninput=()=>{if(j==='n')menu();if(j==='w')selectWord();draw()};
for(let j of ['plan','plan2'])$(j).oninput=()=>plan(ix(j));
$('undo').onclick=()=>step(Math.max(0,k-1));$('go').onclick=()=>step(Math.min(9,k+1));$('refuse').onclick=()=>step(5);
for(let id of ['plan','plan2'])put(id,opts(plans().map((p,j)=>p.name+' · '+p.reads+' reads')));
menu();plan(7)
