function routes(){
 const grid=data.route[bank()],test=grid.tests[s.want],key=s.plan.toString(2).padStart(10,'0'),g=grid.responses[s.plan],sym=['0','+','−'],types='VUZVUVUZVU';
 const error=v=>v.reduce((a,b,i)=>a+(b!=test.goal[i]),0),colors=['#008579','#c0dfd5','#ebba70','#d45a33'];
 title('09   /   Who actually acted?','Can the output force the route?','Choose each of ten visits independently. Test all three inputs together, then ask what one launch could have proved. Each square is one schedule.','Exact · no sampling','Rows give the first five choices   /   columns give the last five');
 let chart=each(1024,i=>rect(43+12*(i%32),31+12*(i>>5),11,11,colors[error(grid.responses[i])],1,'class=hit data-key="plan" data-val="'+i+'"'));
 let x=43+12*(s.plan%32),y=31+12*(s.plan>>5);
 chart+=rect(x-2,y-2,15,15,'none',1,'stroke="'+ink+'" stroke-width="3"')+line(19,y+5,40,y+5,ink,2)+line(x+5,10,x+5,28,ink,2)+text(234,438,'First 5 bits   '+key.slice(0,5)+'    /    last 5   '+key.slice(5),ink,16);
 chart+=text(459,44,'Number of wrong outputs',ink,18,'start')+each(4,i=>rect(461,64+i*30,16,16,colors[i])+text(489,78+i*30,(i==0?'Exact on all three':i+' incorrect')+'  ·  '+grid.responses.filter(t=>error(t)==i).length,ink,16,'start'));
 chart+=text(459,215,'Your ten acting grades',ink,18,'start')+each(10,i=>{let x=458+i%5*54,y=232+(i>=5?1:0)*67;
 let vals=types[i]=='V'?grid.arms.slice(2):types[i]=='U'?grid.arms.slice(0,2):wrd().bank.slice(0,2);
 return rect(x,y,49,57,+key[i]?ink:'#dae8e3',4,'class=hit data-key="plan" data-val="'+(s.plan^(512>>i))+'"')+text(x+24,y+20,types[i]+key[i],+key[i]?muted:ink,14)+text(x+24,y+44,vals[+key[i]],+key[i]?'white':ink,18)});
 chart+=text(458,394,'Select a grade to switch its offer.',ink,16,'start')+text(458,420,'Z0 is the original base. Z1 is D.',ink,15,'start');
 put('under',sv(760,453,chart));
 let feedback=data.feedback[bank()+[0,1,2][s.rail]+'011'],twin=feedback.change;
 panel('Change the permissions',bankSwitch()+sel('want',['Identity','Reflection'])+cap('Compare full recipient grades')+tab(['Trit','Start','Goal','Here'],g.map((v,i)=>[sym[i],grid.inp[i],test.goal[i],v+(v==test.goal[i]?' ✓':' ×')]),s.rail)+cap('Single input · reflection test')+sel('rail',sym)+row(btn('plan',891,'Intended'),btn('plan',891^(1024>>twin),'Silent substitution'))+tip('At visit '+feedback.tap+' the guard is '+feedback.reply+'. That one earlier bit selects visit '+twin+' for substitution. Every grade on input '+sym[s.rail]+' stays identical.',1)+cap('Five binary probes for the selected goal')+math(test.panel.map(t=>sym[t>>3]+' / p'+t%8).join('   ·   ')));
 track('plan',1023,'Move through all 1,024 words or select any cell. Releasing the two-choice restriction gives '+test.any6[0].toLocaleString('en-US')+' exact schedules out of 6¹⁰.');
 meters(['Word',key],['Right here',3-error(g)+' / 3'],['Typed exact',test.winners.length],['Distinct maps',grid.maps]);
 method('At V or U choose the low or high actor independently, even on repeated visits. At Z choose the original base or its partner. The five probes compare the indicated outputs to original bank profiles. They test one common word across preparations. No observation forces that word to repeat, and the test is conditional on faithful probes. A different word per input can pass every launch. Counts in the six-choice test use forward and backward enumeration at depth five.');
 facts={key,offered:g,feedback,...grid}
}
