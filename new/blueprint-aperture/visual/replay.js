// Audit the used components of the 36 fixed programs. This does not invoke the interpreter.
const [words,fixtures]=@@WORDS@@;
function replay(key){
 const item=fixtures[key],program=words[item.kind],names=item.inp;
 // Negative numbers are literal Port identities. Numeric profiles are nonnegative.
 const r=names.map((v,i)=>-1-i);r.push(0);
 const value=x=>x<0?names[-1-x]:x;
 const lists={};let calls=0;
 for(const c of program.cmd){
   const a=r[c[1]],b=r[c[2]],d=r[c[3]];
   let result;
   switch(c[0]){
    case 'copy':case 'read':result=a;break;
    case 'lanes':result=256;break;
    case 'list':lists[c[1]]=c.slice(2).map(i=>r[i]);result=0;break;
    case 'mux':result=d?b:a;break;
    case 'compare':
      if(b===256){test(a<0,'Label');result=Number.parseInt(incidence(-a),2)}
      else result=B(value(a),value(b));
      break;
    case 'constant':result=+(a===0||a===15);break;
    case 'other':result=value(a)^value(b);break;
    case 'change':result=a&b;break;
    case 'branch':result=a?b:d;break;
    case 'braid':result=turn(value(a),value(b));calls++;break;
    default:throw Error(c[0]);
   }
   r.push(result);
 }
 test(eq(lists.observed,item.expected),'Native observations '+key);
 if(item.kind.startsWith('min')){
  const [r,b,u,ok,...marks]=lists.sealed;
  test(ok===1&&sum(marks)===marks.length&&eq(lists.observed,[...lists.sealed,...seq(8*marks.length,()=>0)]),'Sealed '+key);
  return {ok,r,b,u,marks,calls,scored:lists.observed.length,steps:program.steps};
 }
 const hits=sum(lists.changed),go=r[program.go],ok=r[program.ok];
 let k=0;
 const packet=plan.slice(0,item.packet.length).map(([t])=>sum(seq(5+2*t,j=>lists.packet[k++]<<j)));
 test(k===lists.packet.length&&hits===item.hits&&go===item.go&&eq(packet,item.packet),'Unpacked packet '+key);
 return {ok,go,hits,packet,calls,scored:lists.observed.length,steps:program.steps};
}
function replayCase(){
 const key=val('case'),a=replay(key);
 put('runStats',metrics([['Body assignments',a.steps],['Braid calls',a.calls],['Effective data turns',a.hits],['Scored bits',a.scored,true]]));
 note('runVerdict','<b>'+key+'.obl · All scored bits match.</b> Admission '+a.ok+' and go '+a.go+'. The raw numerators are '+a.packet.join(', ')+'. Suppressed windows carry zero numerators.','good');
}
put('case',Object.keys(fixtures).filter(x=>!x.startsWith('Min')).map(x=>'<option>'+x+'</option>').join(''));
$('case').onchange=replayCase;
$('rerun').onclick=replayCase;
replayCase();
