const trials=get('trialData').textContent.trim().split('\n');
const tables=['(0, 0)','(1, 0)','(0, 1)','(1, 1)'];
let before=15,after=15;
for(const id of ['offerA','offerB']){
 const el=get(id);
 el.add(new Option('Unavailable','0'));
 for(let v=0;v<8;v++)el.add(new Option('Key '+(v&1)+' · cost '+((v>>1)&1)+' · reply '+(v>>2),String(v+1)));
 el.onchange=meeting;
}
get('policy').onchange=meeting;
for(let i=0;i<4;i++){
 const b=create('button',tables[i]);b.onclick=()=>{if((before^(1<<i))!==0){before^=1<<i;meeting()}};
 get('prior').append(b);
 get('post').append(create('span',tables[i]));
}
function meeting(){
 const a=+get('offerA').value,b=+get('offerB').value,m=get('policy').selectedIndex;
 const i=(((before-1)*9+a)*9+b)*5+m;
 const [s,x,y,mode,r1,r2,choice,status,next,price]=trials[i].split(' ').slice(1).map(Number);
 if(s!==before||a!==x||b!==y||mode!==m)throw Error('Bad encounter index');
 after=next;
 get('scores').textContent='First rank '+(r1||'unavailable')+'    /    Second rank '+(r2||'unavailable')+'    /    Charged '+price;
 get('decision').textContent=['No available offer','Tie left unresolved','Requested offer unavailable','Contradiction refused','Reply accepted'][status];
 let msg=['Neither sender can offer a reading.','Both scores are equal. No priority is authorized.','The directed request cannot use this slot.','No table fits that reply. The original possibilities survive.',s===next?'The receiver already knew the answer. A new event leaves the same possibilities.':'Only tables consistent with the chosen reply survive.'][status];
 get('explain').textContent=(choice===1?'First selected. ':choice===2?'Second selected. ':'')+msg;
 get('wire').textContent=trials[i];get('which').textContent='Row '+(i+1)+' / 6075';
 for(let j=0;j<4;j++){
  const b=get('prior').children[j];b.setAttribute('aria-pressed',String(!!(s&(1<<j))));b.disabled=(s===(1<<j));
  get('post').children[j].className=(next&(1<<j))?'present':'gone';
 }
}
function preset(s,a,b,m){
 before=s;get('offerA').selectedIndex=a;get('offerB').selectedIndex=b;get('policy').selectedIndex=m;meeting();
}
get('sym').onclick=get('startOver').onclick=()=>preset(15,5,2,0);
get('priority').onclick=()=>preset(15,5,2,1);
get('contradiction').onclick=()=>preset(1,5,2,1);
get('known').onclick=()=>preset(1,5,2,2);
get('cost').onclick=()=>preset(3,3,2,0);
get('again').onclick=()=>{before=after;meeting()};
get('sym').onclick();

