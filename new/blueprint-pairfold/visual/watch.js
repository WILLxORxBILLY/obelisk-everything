// Literal register programs for the same II preparation, including fault wiring.
const witness=@@WATCH@@;
function scan(name){
 const {data,events,width,windows,cuts,values}=witness[name],d=unpack(data);
 const m=new Uint8Array(width),read=(p,n)=>sum(seq(n,j=>m[p+j]<<j));
 m.set([0,1,2,4,8,16,32,64,128,1,1,3,1]);m.set(second,420);
 const boot=m.slice(),size=d.length/5,n=loader.length/5;
 for(let j=0;j<n;j++)body(m,loader,j);
 let at=0;
 function to(stop){while(at<stop)body(m,d,at++)}
 const rows=[];
 for(let h=0;h<10;h++){
  const [pos,,k,r]=events[h],[t,expected]=schedule[h];
  to(pos);
  const live=seq(3,i=>m[i+9]),copy=r>11?m[r]:null,phase=read(430,2);
  requireOK(phase===t-1,'Phase');
  to(windows[h][3]);
  const value=read(values[h],5+2*t),id=read(216+10*h,10),count=read(316+2*h,2),reply=m[336+h];
  requireOK(m[9]===1&&m[10]===1&&m[11]===3,'Site reset');
  rows.push({expected,live,copy,t,k,phase,value,id,count,reply,at:at+n});
 }
 to(cuts.continue);
 const ok=m[406],next=read(407,2),reply=m[419],kept=sum(m.slice(13,118));
 requireOK(ok===+(name==='Guarded')&&next===ok&&read(409,10)===17*ok,'Command');
 requireOK(kept===(ok?0:4),'Discharge');
 for(let j=size-1;j>=0;j--)body(m,d,j);
 for(let j=n-1;j>=0;j--)body(m,loader,j);
 requireOK(m.every((v,i)=>v===boot[i]),'Reverse');
 return {rows,ok,next,reply,kept,total:2*(n+size),width};
}
function watch(){
 const name=val('guardMode'),a=scan(name),i=+val('scrub')-1,R=a.rows[i];
 $('scrubLabel').textContent='Window '+(i+1)+' of 10';
 $('earlier').disabled=i===0;$('later').disabled=i===9;
 html('guardStats',stats([['Tick · cut',R.t+' · '+R.expected],['Phase rails',R.phase.toString(2).padStart(2,'0')],['Numerator',R.value],['Captured ID',R.id,true]]));
 html('scanGrid',table(['Installed tap','Before','During','Restored'],R.live.map((v,l)=>['Tap '+(l+1),[1,1,3][l],v===[1,1,3][l]?v:'<b style="color:#ad4b11">'+v+' · changed</b>',[1,1,3][l]])));
 html('scanRead','<b>Command '+format(R.at)+'</b> · '+(R.copy===null?'Acted on installed tap '+R.k:'Copy changed to '+R.copy+' outside the bank')+'. Local hits '+R.count+', reply '+R.reply+'.');
 const decision=a.ok?'All ten accepted. Input rails clear. Tap '+a.next+' replied '+a.reply+'.':'Refused at validation. No next pulse. Input retained.';
 html('scanEnd','<b>'+decision+'</b> After '+format(a.total)+' commands all '+format(a.width)+' slots match their initial values.');
}
$('guardMode').onchange=$('scrub').oninput=watch;
$('earlier').onclick=()=>{$('scrub').stepDown();watch()};
$('later').onclick=()=>{$('scrub').stepUp();watch()};
watch();
