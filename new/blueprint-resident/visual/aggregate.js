const panels={6:[5,16,35],8:[246,131,233,185]};
function unitTest(n,f,drop){
 const b=banks[n],F=b.F[f],u=(1<<n)-1,t=b.inv[u],all=panels[n];
 const y=all.filter((_,j)=>j!==drop);
 const packed=v=>sum(y.map((a,j)=>b.B(v,a)<<j));
 const s=F.map(packed),c=packed(t),rules=[!!c,s.every(v=>v&&v!==c),true,true];
 for(let i=0;i<n;i++)for(let j=0;j<i;j++){
  if(!b.B(F[i],F[j])&&s[i]===s[j])rules[2]=false;
  if(b.B(F[i],F[j])&&(s[i]^s[j])===c)rules[3]=false;
 }
 let issue;
 if(!c)issue={allOff:true};
 for(let i=0;i<n&&!issue;i++)for(const a of [0,...F])for(const e of [0,1]){
   if(a===F[i]&&e)continue;
   const predicted=((e^b.B(F[i],a))*packed(a))^((1-e)*c);
   if(s[i]===predicted)issue={i,a,e};
 }
 hard(!!issue!==rules.every(Boolean),'signature classification');
 return {b,F,u,t,y,s,c,rules,issue};
}
function runTest(job,mode,k){
 const {b,F,u,t,y,s,c,rules,issue}=job;
 const n=F.length,inst=F.map((v,i)=>{
   let a=v,e=1,w=v;
   if(mode==='auto'&&issue){
     if(issue.allOff)w=0;
     else if(issue.i===i){a=issue.a;e=issue.e}
   }else if(mode==='rotate')a=w=F[(i+1)%n];else if(k===i){
     if(mode==='wrong')a=F[(i+1)%n];
     if(mode==='silent')a=0;
     if(mode==='middle')e=0;
     if(mode==='absent')w=0;
     if(mode==='last')w=F[(i+1)%n];
   }
   return {a,e,w};
 });
 const values=y.map((a,j)=>{
  const d=inst.map(({a:v,e,w})=>{
    const mid=b.turn(e*t,b.turn(v,a)),end=b.turn(w,mid);
    hard(b.turn(v,b.turn(e*t,b.turn(w,end)))===a,'undo');
    return mid^end;
  });
  const total=xor(d),expect=bit(c,j)*u;
  return [a,bit(c,j),total,expect,total===expect?'Match':'Miss'];
 });
 return {values,inst,accept:values.every(r=>r[4]==='Match'),honest:mode!=='copy'&&new Set(inst.map(r=>r.a)).size===n&&inst.every(r=>r.a&&r.e&&r.w===r.a)};
}
function aggregate(){
 const old=val("omit"),trials=panels[+val("rank")];put("omit",'<option value="-1">Full panel</option>'+trials.map((v,i)=>'<option value="'+i+'">Drop y = '+v+'</option>').join(""));if(old&&+old<trials.length)$("omit").value=old;
 const n=+val('rank'),f=val('frame'),k=+val('lane'),mode=val('bad'),job=unitTest(n,f,+val('omit'));
 const {values,inst,accept,honest}=runTest(job,mode,k);
 const {F,u,t,y,s,c,rules,issue}=job;
 const word=w=>seq(y.length,j=>bit(w,j)).join('');
 put('totals',nums([['Actor t',t],['Signature c',word(c)],['Launches',y.length],['Forward turns',3*n*y.length],['Undo turns',3*n*y.length]])+table(['Signal y','c bit','Final XOR','Expected','Trial'],values));
 $('aggVerdict').className='note'+(accept&&honest?'':' warn');
 put('aggVerdict',!accept?'Reject. One mismatch suffices.':!honest?mode==='copy'?'False acceptance. A duplicate outside the promised source set reproduces every number.':'False acceptance. The shortened panel admits the faulty route shown below.':issue?'Pass here. The panel still allows an invalid route. Select the automatic counterexample.':mode==='auto'?'Complete panel. No allowed counterexample exists. The display uses the honest routes.':'Pass. These signatures certify the paths under the stable installation promise.');
 put('signatures',table(['Slot','Resident','Signature','Entry','Middle','Last'],F.map((v,i)=>[i+1,v,word(s[i]),inst[i].a,inst[i].e?t:0,inst[i].w]),k));
 put('criteria',table(['Required signature property','Panel'],['Some c bit is one','No signature equals zero or c','Equal signatures imply contact','Contacts avoid XOR equal to c'].map((label,i)=>[label,rules[i]?'Holds':'Fails'])));
}
$('omit').onchange=aggregate;$('bad').onchange=aggregate;
