
function title(c,t,i,b,h){put('cap',c);put('title',t);put('intro',i);put('badge',b);put('heading',h)}
function meters(...M){put('meters',M.map(([a,b,c])=>'<div><small>'+a+'</small><strong class="'+(c?'lit':'')+'">'+b+'</strong></div>').join(''))}
function panel(h,b){put('panel','<h2>'+h+'</h2>'+b)}
function track(k,n,txt){stepKey=k;stepMax=n;put('track',row(btn('walk',-1,'−'),btn('auto',0,playing?'Pause':'Play'),btn('walk',1,'+'),range(k,n),'<b>'+s[k]+' / '+n+'</b>')+'<p>'+txt+'</p>')}
function method(t){put('method','<p>'+t+'</p><p class=small>Data from Observer 44, source 90be1e5e, and the unsigned checks of Observer 45. The 3D layout is an explanatory projection. Only the stated discrete quantities enter the calculations. Save data exports the current parameters and underlying arrays.</p>')}
const views=[apparatus,contact,orders,loop,modes,shutters,receiver,mixer,routes],titles=['Apparatus','Contacts','44 orders','Γ loop','Modes','Shutters','Receiver','Trit mixer','Routing'];
let previous=-1;
function show(){
 const focus=document.activeElement?.dataset?.control;
 if(s.tab!=previous){az=null;previous=s.tab}
 release();facts={};
 put('nav',titles.map((t,i)=>btn('tab',i,'<span>0'+(i+1)+'</span>'+t)).join(''));
 views[s.tab]();draw();
 put('camera',root?btn('camera',0,'Home')+btn('camera',1,'Top')+btn('camera',2,'−')+btn('camera',3,'+'):'');
 if(focus)document.querySelector('[data-control="'+focus+'"]')?.focus({preventScroll:true})
}
function stop(){clearInterval(playing);playing=0}
function advance(d){s[stepKey]=(s[stepKey]+d+stepMax+1)%(stepMax+1);show()}
function action(key,n){
 if(key=='camera'){if(n==0)[az,el,zoom]=home;if(n==1){az=0;el=1.565;zoom=.92}if(n>=2)zoom=Math.min(4,Math.max(.4,zoom*(n==2?.8:1.25)));draw();return}
 if(key=='auto'){
  if(playing)stop();else{if(s[stepKey]==stepMax)s[stepKey]=0;
  playing=setInterval(()=>{if(s[stepKey]+1>=stepMax)stop();advance(1)},s.tab>=5?355:1100)}show();return
 }
 stop();
 if(key=='walk'){advance(n);return}
 if(key=='sample'){s.u=n;s.v=2}
 else if(key=='swap')[s.x,s.y]=[s.y,s.x]
 else if(key=='diag')s.y=s.x
 else if(key=='reset'){Object.assign(s,z0);az=null}
 else if(key=='move'){s.move=n;s.pos=n?20:19}
 else if(key=='bank'){s.bank=n;if(s.tab==5)s.tick=s.bank?14:15}
 else s[key]=n;
 show()
}
document.addEventListener('click',e=>{
 const k=e.target.closest('[data-key]');if(k){action(k.dataset.key,+k.dataset.val);return}
 if(e.target.id=='next')action('tab',(s.tab+1)%8);
 if(e.target.id=='reset')action('reset');
 if(e.target.id=='export'){
 let a=document.createElement('a');a.download='Obelisk45-'+titles[s.tab].replaceAll(' ','-')+'.json';a.href=URL.createObjectURL(new Blob([JSON.stringify({view:titles[s.tab],parameters:s,readings:facts},null,2)],{type:'application/json'}));a.click();setTimeout(()=>URL.revokeObjectURL(a.href),1500)
 }});
document.addEventListener('change',e=>{let k=e.target.dataset.control;if(k)action(k,+e.target.value)});
document.addEventListener('input',e=>{if(e.target.type=='range'&&e.target.dataset.control){let k=e.target.dataset.control;stop();let node=e.target;
 // Keep the active slider in the DOM during the pointer gesture.
 if(k=='explode'&&root){s.explode=+node.value;for(let [n,o]of glb())o.position.y=n.translation[1]*1000+s.explode*.01*n.extras.rise_mm;
 center.y=9+s.explode*.60;span=390+.37*s.explode;for(let [p,z]of labels)z.style.visibility='hidden';draw()}
 else if(node.parentElement.closest('#track')){let place=$('track'),away=document.createElement('div');place.id='live';away.id='track';document.body.append(away);s[k]=+node.value;show();place.querySelector('b').textContent=away.querySelector('b').textContent;place.querySelector('p').innerHTML=away.querySelector('p').innerHTML;away.remove();place.id='track'}
 else{let tt=node.nextElementSibling; if(node.previousElementSibling?.classList.contains('label')) node.previousElementSibling.textContent=node.previousElementSibling.textContent.replace(/\d+$/g,node.value)}
 }});
document.addEventListener('keydown',e=>{if(['INPUT','SELECT'].includes(e.target.tagName)||e.metaKey||e.altKey||e.ctrlKey)return;
 if(e.key>='1'&&e.key<='9'&&e.key.length==1)action('tab',+e.key-1);
 if(e.key=='ArrowRight'||e.key=='ArrowLeft'){e.preventDefault();action('walk',e.key=='ArrowRight'?1:-1)}
 if(e.key==' '&&e.target.tagName!='BUTTON'){e.preventDefault();action('auto',0)}
});
if(location.hash==='#mixer')s.tab=7;
if(location.hash==='#routing')s.tab=8;
show();
