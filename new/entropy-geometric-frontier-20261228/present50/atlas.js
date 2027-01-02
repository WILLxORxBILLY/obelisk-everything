"use strict";
const $=id=>document.getElementById(id), v=id=>$(id).value, n=id=>+v(id), set=(id,s)=>$(id).innerHTML=s, put=(id,s)=>$(id).value=s;
const on=(ids,f)=>ids.split(' ').forEach(id=>$(id).oninput=f), click=(id,f)=>$(id).onclick=f, range=m=>Array.from({length:m},(_,i)=>i), sum=a=>a.reduce((x,y)=>x+y,0), eq=(x,y)=>String(x)===String(y),rat=q=>String(q).split('/').map(Number).reduce((a,b)=>a/b), fmt=x=>x.toLocaleString('en-US'), pm=x=>x>=0?'+'+x:'−'+(-x),sign=i=>i%2?-1:1;
const opt=(k,s)=>'<option value="'+k+'">'+s+'</option>', opts=(id,entries)=>set(id,entries.map(x=>opt(...x)).join('')), metrics=a=>a.map(([s,t])=>'<div>'+s+'<b>'+t+'</b></div>').join(''),table=(head,a,hot=-1)=>'<table><thead><tr>'+head.map(x=>'<th>'+x+'</th>').join('')+'</tr></thead><tbody>'+a.map((r,i)=>'<tr class="'+(i==hot?'sel':'')+'">'+r.map(c=>'<td>'+c+'</td>').join('')+'</tr>').join('')+'</tbody></table>';
const names={live:"Moving service",reset:"Renewal",law:"Which replies?",face:"Local radius",privacy:"Private labels",work:"Logic",cone:"December 21",data:"Plates & source"};
set('tabs',Object.keys(names).map(k=>'<button data-tab="'+k+'">'+names[k]+'</button>').join(''));
function tab(k,scroll=true){for(let b of $('tabs').children){let t=b.dataset.tab;b.setAttribute('aria-current',String(k===t));$(t).hidden=k!==t}if(scroll)$('tabs').scrollIntoView()}
for(let b of $('tabs').children)b.onclick=()=>tab(b.dataset.tab);tab("live",false);
const steel='#48616a',teal='#007368',rust='#ae4026',blue='#345eac',ink='#142e41',grey='#d3dde2';
const svg=(s,w=480,h=264)=>'<svg viewBox="0 0 '+w+' '+h+'" xmlns="http://www.w3.org/2000/svg">'+s+'</svg>',line=(x,y,X,Y,c=ink,l=1)=>'<line x1="'+x+'" y1="'+y+'" x2="'+X+'" y2="'+Y+'" stroke="'+c+'" stroke-width="'+l+'"/>',dot=(x,y,c=teal,r=4)=>'<circle cx="'+x+'" cy="'+y+'" fill="'+c+'" r="'+r+'"/>',text=(x,y,s,a='middle')=>'<text x="'+x+'" y="'+y+'" text-anchor="'+a+'">'+s+'</text>',path=(points,c=teal,l=2)=>'<polyline fill="none" stroke="'+c+'" stroke-width="'+l+'" points="'+points.join(' ')+'"/>';
function axes(xs,ys,w=480,y0=22,y1=207){
 const x=i=>55+(w-80)*(i-xs[0])/(xs.at(-1)-xs[0]),y=j=>y1-(y1-y0)*(j-ys[0])/(ys.at(-1)-ys[0]);
 return {x,y,s:ys.map(j=>line(55,y(j),w-25,y(j),j===0?steel:grey)+text(45,y(j)+5,j,'end')).join('')+xs.map(i=>text(x(i),y1+21,i)).join('')};
}
const get=k=>JSON.parse(source[k+'.json'][1]),D=get('diamond'),W=get('walk'),B=get('boxes'),E=get('filter'),J=get('joint'),H=get('carry'),O=get('opening'),C=get('logic'),lab=s=>text(240,255,s),dec=x=>'≈ '+x.toFixed(5);
function bars(y,l,cap=1){
 let a=axes([0,1],[0,cap/2,cap]),x=i=>a.x((i+.5)/y.length)
 return svg(a.s.split('<text x="55" y="228"')[0]+y.map((z,i)=>line(x(i),a.y(0),x(i),a.y(z),i%2?blue:teal,34)+text(x(i),230,l[i])).join('')+(cap===1?line(55,a.y(.125),455,a.y(.125),rust,2):''))
}
const sel=(id,k)=>opts(id,range(k).map(i=>[i,i])),pretty=z=>JSON.stringify(z,null,2)
sel('lp',6);sel('rp',6);put('rp',4);opts('ix',[.13,.25,.5,.75,1].map((x,i)=>[i,x]));put('ix',4)
const req=(l,r)=>D.requests[30*l+5*r+n('ix')],sym=q=>!q.results.at(-1)[2]?'×':q.results.length===1?'H':'L'
function live(){
 let i=n('lp'),j=n('rp'),r=req(i,j),s=D.stock[j],res=sym(r),h=r.results.at(-1)
 set('liveScore',metrics([['Phase return',res==='×'?'Refused':(i+5)%6],['Successful role',res],['Attempts',r.results.length],['Output radius',res==='×'?'—':dec(Math.sqrt(rat(h[1])))]]))
 set('sr',table(['L / R',...range(6)],range(6).map(l=>[l,...range(6).map(k=>'<button data-id="'+(6*l+k)+'" aria-pressed="'+(l===i&&k===j)+'">'+sym(req(l,k))+'</button>')])))
 $('sr').querySelectorAll('button').forEach(b=>b.onclick=()=>{put('lp',Math.floor(+b.dataset.id/6));put('rp',+b.dataset.id%6);live()})
 let y=[r.sq,s.high2,s.low2],names=['Left','High','Low'];if(res!=='×'){y.push(h[1]);names.push('Out')}
 set('radii',bars(y.map(x=>Math.sqrt(rat(x))),names));set('lv','Red is the detector floor. '+(res==='×'?'No output exists on this order.':'Actual output uses the '+(res==='L'?'low':'high')+' reference.'));$('raw').textContent=pretty({reference:s,request:r})
}
on('lp rp ix',live);click('meet',()=>{put('rp',(n('lp')+4)%6);live()});click('rev',()=>{let i=v('lp');put('lp',v('rp'));put('rp',i);live()});live()
opts('wk',W.map((x,i)=>[i,x.key]));opts('wa',range(3).map(i=>[i,'ABC'[i]]))
function renew(){
 let r=W[n('wk')],i=n('wa'),[j,m,h,l]=r.cert[i],a=axes([0,1,2,3,4,5],[0,.25,.5,.75,1]),s=a.s
 for(let k=0;k<6;k++){
  let x=a.x(k),y=f=>a.y(2**((Number(r[f][k%3])/1e24-3)/2)),Y=y(k<3?'Y':'Z')
  s+=dot(x,y(k<3?'H':'L'),blue,5)+'<polygon points="'+[[x,Y-6],[x+6,Y],[x,Y+6],[x-6,Y]].join(' ')+'" fill="'+teal+'"/>'
 }
 set('renew',svg(s+line(55,a.y(.125),455,a.y(.125),rust)+lab('0–2: H on A, B, C     •     3–5: L on A, B, C')))
 set('wc',metrics([['Mode',r.mode],['Attempts',fmt(r.calls)],['Hits',fmt(r.writes)],['Refusals',fmt(r.calls-r.writes)]]))
 set('sel','<p>Estimates in thousandths of a log unit</p><b>'+r.est.join(' · ')+'</b><p>Box '+j+' of 0–155 · '+m+' low leaves</p>'+table(['Tree','Postfix'],[['High',h],['Low',l]]))
 $('wraw').textContent=pretty({box:B[j],receipt:r})
}
on('wa wk',renew);renew()
for(let id of ['qa','qb','qc'])opts(id,[[-1,'Omit'],...range(64).map(i=>[i,i])])
const parity=(x,m)=>((x&m).toString(2).match(/1/g)||[]).length%2
let adapt=false,ell=0,useLive=false
function law(){
 let d={},ms=['qa','qb','qc'].map(n).filter(m=>m>=0)
 E.phase.forEach((x,i)=>{let b=parity(x,4),z=adapt?[parity(x,1),b,parity(x,b?42:48)]:ms.map(m=>parity(x,m)),k=z.join('')||'∅';if(!d[k])d[k]=[0,0,[]];d[k][0]++;d[k][1]+=sign(parity(x,51));d[k][2].push(i)})
 let A=Object.entries(d).sort(),ch=A.map(x=>x[1][1]),b=Math.max(...ch.map(Math.abs),1)
 ell=sum(A.map(([k,[m,t]])=>t*t/m))/512
 let num=0n,den=1n;for(let [_,[m,t]] of A){num=num*BigInt(m)+BigInt(t*t)*den;den*=BigInt(m)}den*=512n;const gcd=(a,b)=>b?gcd(b,a%b):a;let g=gcd(num,den);let exact=String(num/g)+(den===g?"":"/"+String(den/g));
 let a=axes([0,1],[-b,0,b]),x=i=>a.x((i+.5)/A.length)
 set('charges',svg(a.s.split('<text x="55" y="228"')[0]+ch.map((t,i)=>line(x(i),a.y(0),x(i),a.y(t),t<0?rust:teal,18)+dot(x(i),a.y(t),t<0?rust:teal,3)+text(x(i),229,A[i][0])).join('')))
 set('fs',metrics([['Cut',adapt?'Adaptive':ms.join(', ')||'Name'],['Cells',A.length],['Active loss',exact],['Crossing',ell?'Lost':'Exact']]))
 set('cell',table(['Reply','Count','Charge','m'],A.map(([k,[m,t]],i)=>['<button data-i="'+i+'">'+k+'</button>',m,t,t+'/'+m])))
 function inspect(i){$('which').textContent='Phases at '+A[i][0]+'\n'+A[i][1][2].join(', ')}
 $('cell').querySelectorAll('button').forEach(b=>b.onclick=()=>inspect(+b.dataset.i));inspect(0)
 if(useLive)face()
}
function choose(z,r=false){adapt=r;['qa','qb','qc'].forEach((id,i)=>put(id,z[i]));law()}
on('qa qb qc',()=>{adapt=false;law()});click('safe',()=>choose([1,32,-1]));click('third',()=>choose([1,32,26]));click('adapt',()=>choose([1,4,-1],true));choose([1,32,-1])
sel('ch',16)
const clamp=(id,l,h)=>Math.max(l,Math.min(h,Math.round(n(id)||0)))
function face(){
 let u=4/147*(1-(useLive?ell:n('lost')/8)),x=t=>143+190*t,y=t=>211-190*t,ok=u<=1/49+1e-12
 set('fscore',metrics([['Source',useLive?'Reply cut':n('lost')+' exposed'],['U',dec(u)],['r²',dec(36/49+u)],['Finite hull',ok?'Inside':'Outside']]))
 set('ball',svg('<polygon points="143,211 143,21 333,211" fill="#b2dcd0"/>'+line(143,211,333,211)+line(143,211,143,21)+path(range(101).map(i=>[x(i/100),y(Math.sqrt(1-i*i/10000))]),blue)+line(143,21,333,211,teal)+dot(x(6/7),y(Math.sqrt(u)),rust,5)+[0,.5,1].map(t=>text(x(t),230,t)+text(130,y(t)+4,t,'end')).join('')+text(75,118,'Length')+lab('Axial mean')))
 set('fb','Red is the requested fold. The finite bound is 1/7 in transverse length at d = 6/7. Blue is the full ball boundary. '+(useLive?'Using the cut on the replies tab.':'Move to two names for equality.'))
 let z=J.modes[16*clamp('pi',0,269)+n('ch')],t=z.slice(2)
 set('coeff','<p>Local multiplicity '+(t.every(x=>!x)?1920:24)+'</p>'+table(['Word A','Mean','Word B','Mean'],range(5).map(i=>[J.blocks[0][i],t[i],J.blocks[1][i],t[i+5]])))
}
on('pi ch',face);click('linked',()=>{useLive=true;face()});on('lost',()=>{useLive=false;face()});face()
opts('policy',[['singles8','Least exposure'],['singles7','Seven queries'],['entropy','Most remaining entropy']]);opts('grade',H.S.map(i=>[i,i]))
function priv(){
 let r=O[v('policy')],L=Object.values(r.leaves),y=range(7).map(i=>sum(L.map(l=>l.length===i+1?l.length:0))),p=clamp('budget',9,512),b=r.tree,steps=[],seq=''
 while(b.actor!==undefined){
 let h=parity(n('grade'),J.rows.reduce((m,x,i)=>m^(parity(b.actor,x)?x:0),0));seq+=h;steps.push([steps.length+1,b.actor,h]);b=h?b.hit:b.miss}
 let pool=r.leaves[seq];if(!pool.includes(n('grade')))throw Error('wrong grade')
 set('ps',metrics([['Public states',p<65?1920:p<135?270:p<270?2:1],['Singletons',y[0]],['Paths',L.length],['Questions',seq.length]]));set('hist',bars(y,range(7).map(i=>i+1),100));set('steps',table(['Read','Actor','Hit'],steps));set('pool','Label '+b.label+' · Possible grades '+pool.join(', '))
}
on('policy grade budget',priv);priv()
const sweeps=C.path.pulse;$('sweep').max=sweeps.length
function work(){
 let k=n('sweep')-1,u=sweeps[k],a=axes([0,200,400,sweeps.length],[0,.25,.5,.75,1]),f=(r,i)=>Math.sqrt(Number(r[i])/2**160)
 set('ws',metrics([['Sweep',k+1],['Layer',u[0]+1],['Attempts',u[2]],['Fills',u[5]]]))
 set('traj',svg(a.s+[7,8].map(i=>path(sweeps.map((r,j)=>[a.x(j+1),a.y(f(r,i))]),i===7?teal:blue,1.5)).join('')+line(a.x(k+1),22,a.x(k+1),207,rust)+lab('Sweep index · teal minimum, blue maximum')))
 set('calls',table(['Mismatches','Overflow','Filled slots'],[[u[3],u[4],u[6]]]))
 $('witness').textContent='Within layer, sweep '+u[1]+'\nSuccess rows: step, slot, clause, parent slots, colors, squared bounds\n'+pretty(C.path.history[u[0]].fired.filter(f=>f[0]===u[1]))
}
on('sweep',work);click('next',()=>{let i=sweeps.findIndex((r,k)=>k>=n('sweep')&&r[5]);put('sweep',i<0?1:i+1);work()});work()
const csv=source['../marked/packet.csv'][1].trim().split(/\r?\n/).map(s=>s.split(',')),entropy=x=>x===1?0:-sum([(1+x)/2,(1-x)/2].map(z=>z*Math.log2(z)))
function cone(){
 let i=n('name'),r=csv.slice(1).filter(a=>+a[0]===i),m=rat(E.means[i]),z=n('r2')/1000
 set('ni',i);set('fibre',metrics([['Rows',r.length],['Count units',sum(r.map(x=>+x[2]))],['Sign mean',m],['Fibre variance',1-m*m],['Conditional bits',entropy(Math.abs(m))]]))
 set('rows',table(csv[0],r))
 let x=i=>137+196*i,y=i=>215-196*i,g=j=>Math.sqrt(32/3*(1-Math.sqrt(1-3*j*j/16)))
 set('plane',svg('<polygon fill="#e6edec" points="137,19 333,19 137,215"/>'+line(x(0),y(0),x(0),y(1))+line(x(0),y(0),x(1),y(0))+line(x(0),y(0),x(1),y(1),steel)+path(range(401).map(j=>j/400).filter(j=>g(j)<=1).map(j=>[x(j),y(g(j))]),'#955c0c')+[0,.5,1].map(j=>text(x(j),236,j)+text(125,y(j)+4,j,'end')).join('')+text(75,116,'Radius')+lab('Absolute bias')+dot(x(0),y(Math.SQRT1_2),blue,5)+dot(x(6/7),y(Math.sqrt(16/21)),rust,5)+dot(x(Math.abs(m)),y(1),teal,5)))
 let a=axes([0,.25,.5,.75,1],[0,.5,1,1.5,2]),f=v=>entropy(Math.sqrt(v)),sumE=v=>f(v)+f(1-v)
 set('entropy',svg(a.s+[[f,blue],[j=>f(1-j),teal],[sumE,ink]].map(([fn,c])=>path(range(401).map(i=>[a.x(i/400),a.y(fn(i/400))]),c)).join('')+dot(a.x(z),a.y(sumE(z)),rust,5)+lab('Squared radius')))
 set('rr',z);set('ent','Blue spectral '+dec(f(z))+' bits. Teal conditional '+dec(f(1-z))+' bits. Sum '+dec(sumE(z))+' bits. This continuous family is separate from the selected name.')
}
on('name r2',cone);click('flat',()=>{put('name',0);cone()});click('mixed',()=>{put('name',293);cone()});cone()
window.checkData={source,D,W,C,O,E,H,J,csv,put,priv};
set('files',table(['Source file','SHA-256'],Object.entries(source).map(([k,[sha,s]])=>['<a download="'+k.split('/').at(-1)+'" href="'+URL.createObjectURL(new Blob([s]))+'">'+k+'</a>','<code>'+sha+'</code>'])))
