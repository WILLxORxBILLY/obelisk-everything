// Algebraic model. Each route must bind its actual actor and nominal label.
const routes=['live','clone','wrong','omit','restored','late','split'];
const labels=['Genuine','Equal copy','Wrong set','First omitted','Restored','Too late','Split route'];
const turn=(actor,target)=>target^(actor*B(actor,target));
const incidence=i=>[[1,2],[1,3],[3,4],[5,6]].map(pair=>+pair.includes(i)).join('');
function active(frame,s,route){
 const k=pop[s],group=masks(k),wrong=k===2?s^15:group[(group.indexOf(s)+1)%group.length];
 const request=ids(s),actual=ids(route==='wrong'?wrong:s),alias=route==='clone'||route==='split';
 const identity=actual.map((i,h)=>h===0&&route==='clone'?0:i);
 const calls=actual.map((i,h)=>h===0&&alias?'Copy '+i:String(i));
 const good=identity.every((n,h)=>incidence(request[h])===incidence(n)),trials=[];
 function run(x,y){
  const lanes=actual.map((i,h)=>{
   const v=banks[frame][i-1],initial=h===0&&route==='omit'?0:x;
   const mid=turn(v,initial),back=turn(v,mid);
   test(back===initial,'Local inverse');
   return {v,initial,mid,back,delta:mid^initial,hit:B(initial,route==='late'?back:mid)};
  });
  const value=xor(lanes.map(o=>o.delta)),word=B(value,y);
  const id=sum(lanes.map((o,i)=>o.hit<<i));
  trials.push({x,y,lanes,value,word,id});return word;
 }
 const a=k===2?run(240,48):run(48,64);
 const b=k===2?run(16,a?32:64):run(192,16);
 const id=trials[0].id|trials[1].id;
 return {trials,request,actual,identity,calls,good,id,ok:good&&id===(1<<k)-1,bits:''+a+b,u:k===2?b:a^b};
}
let stage=3;
const stages=['Launch','Turn','Capture','Restore','Erase record'];
function capture(){
 const frame=val('basis'),mode=val('route'),o=active(frame,S,mode);
 const {trials:t,id,ok,bits,u}=o;
 const open=stage===1||stage===2,retained=stage===2||stage===3;
 put('probes',table(['Probe','Launch x','Reader y','XOR change','Bit','Marked lanes'],t.map(({x,y,value,word,id},j)=>[j+1,x,y,retained?value:'·',retained?word:'·',retained?setName(id):'·'])));
 put('stages',stages.map((s,i)=>'<button aria-pressed="'+(i===stage)+'" data-stage="'+i+'">'+s+'</button>').join(''));
 put('lanes',table(['Lane','Want site','Actor from','Want ID','Seen ID','Probe 1','Probe 2','Hit'],o.request.map((i,h)=>{
   const p=t.map(a=>{const l=a.lanes[h];return open&&l.mid!==l.initial?'<b class="signal">'+l.mid+'</b>':l.initial});
   return [h+1,i,o.calls[h],incidence(i),stage===4?'·':incidence(o.identity[h]),...p,retained?bit(id,h):'·'];
 })));
 put('trace',metrics([['Reference',setName(S)],['IDs agree',stage===4?'—':o.good?'Yes':'No'],['Returned bits',retained?bits:'—'],['Verdict',retained?ok?'Accept '+(u?'U':'E'):'Refuse':'—',retained&&ok]]));
 let message=[
  'Both probes are aligned by stage here. In execution, the first reading determines the second reader at size two.',
  'Copper entries are intermediate recipient values at the current probe. A clone can produce the same change.',
  'The local comparison B(x, Tᵥx) records an effective change. A genuine run covers every selected lane over both launches.',
  'Every recipient is back at its launch value. The evidence survives because the changes were measured in flight.',
  'Hypothetical erasure of all marks and readings. The terminal recipient values alone cannot establish service. The native evaluator keeps its intermediate bindings.'
 ][stage];
 if(retained&&mode==='late')message='The monitor samples after restoration. The correct values arrive, yet every displacement now reads zero.';
 if(retained&&mode==='split')message='False acceptance. The first turn uses an equal copy while the ID channel reads the intended name. All accessible readings agree.';
 if(retained&&mode==='clone')message='An equal copy gives identical reader bits and hits. Its own name has no incidence with the calibration lines.';
 if(retained&&mode==='wrong')message='The delivered set has the right size. Checking each name against the requested site catches the substitution.';
 if(retained&&mode==='omit')message='The first lane receives zero on both probes. Its label agrees, but the required effective change never occurs.';
 note('verdict',message,retained?ok&&mode!=='split'?'good':'amber':'');
 $('back').disabled=!stage;$('advance').disabled=stage===4;
 put('attacks',table(['Route','Actor sites','Bits','ID match','Marked lanes','Decision'],routes.map((r,i)=>{
  const a=active(frame,S,r);
  return [labels[i],a.calls.join(' · '),a.bits,a.good?'Yes':'No',setName(a.id),a.ok?r==='split'?'<b class="signal">False accept</b>':'<b class="hit">Accept</b>':'Refuse'];
 }),routes.indexOf(mode)));
}
