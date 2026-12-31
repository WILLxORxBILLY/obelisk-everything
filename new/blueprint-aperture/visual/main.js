const views=['twins','aperture','capture','feedback'];
function panel(id,scroll=false){
 views.forEach(k=>$(k).hidden=k!==id);
 $('controls').hidden=id==='feedback';
 for(const e of $('panels').children)e.setAttribute('aria-pressed',String(e.dataset.view===id));
 if(scroll)$('panels').scrollIntoView();
}
function choose(s){
 if(!s||s===15)return;
 S=s;
 for(const e of $('sites').children){
   const change=1<<+e.dataset.i;
   e.setAttribute('aria-pressed',String(!!(change&S)));
   e.disabled=!((change^S)>0&&(change^S)<15);
 }
 put('set',setName(s)+'　·　k = '+pop[s]);
 drawGraphs();liveMin();showQueries();capture();
}
function start(){
 put('pins',pins.map(p=>'<button>'+p+'</button>').join(''));
 put('sites',seq(4,i=>'<button aria-label="Toggle site '+(i+1)+'" data-i="'+i+'">'+(i+1)+'</button>').join(''));
 put('hold',masks(2).map(s=>'<option value="'+s+'">'+setName(s)+'</option>').join(''));
 $('paper').onclick=()=>window.print();
 $('input').oninput=drawGraphs;
 $('minStep').onchange=liveMin;
 $('known').onchange=()=>showQueries(true);
 $('reads').onchange=()=>showQueries();
 for(const key of ['basis','route'])$(key).onchange=()=>{stage=3;capture()};
 for(const key of ['address','high'])$(key).oninput=tag;
 for(const key of ['prep','machine','priv','hold','service','issue'])$(key).onchange=feedback;
 $('swap').onclick=()=>{$('issue').value=val('issue')==='run'?'stop':'run';feedback()};
 $('reset').onclick=()=>{
  $('input').value=16;$('minStep').value=2;$('known').value='yes';$('basis').value='E';$('route').value='live';stage=3;choose(1);showQueries(true);
 };
 $('cycle').onclick=()=>choose(all[(all.indexOf(S)+1)%14]);
 $('hard').onclick=()=>{$('basis').value='E';$('route').value='clone';stage=3;choose(3)};
 $('back').onclick=()=>{if(stage>0)stage--;capture()};
 $('advance').onclick=()=>{if(stage<4)stage++;capture()};
 document.addEventListener('click',e=>{
  const b=e.target.closest('button');if(!b)return;
  const d=b.dataset;
  if(d.view)panel(d.view);
  if(d.go){if(d.go==='feedback'){$('machine').value=val('basis');$('service').value=val('route');if(pop[S]===2)$('hold').value=S;feedback()}panel(d.go,true)}
  if(d.i!==undefined)choose(S^(1<<+d.i));
  if(d.pick)choose(+d.pick);
  if(d.stage!==undefined){stage=+d.stage;capture()}
  if(d.window!==undefined){cursor=+d.window;feedback()}
  if(b.parentElement?.id==='pins'){$('input').value=b.textContent;drawGraphs()}
 });
 for(let i=0;i<256;i++)test(partial('E',255,i)===partial('U',255,i),'Aggregate identity');
 choose(1);tag();feedback();panel('twins');
}
start();
