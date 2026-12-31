
const lines=n=>require('fs').readFileSync('../evidence/'+n+'.jsonl','utf8').trim().split('\n').map(s=>JSON.parse(s))
const digest=x=>require('crypto').createHash('sha256').update(JSON.stringify(x)+'\n').digest('hex')
let a=0,b=0,c=0,d=0
for(let m of Object.values(programs)){
 test(rank(m.defect)===(m.r===6?4:0))
 for(let x=0;x<=m.R;x++){
   test((m.fwd(x)&m.R)===m.D(x))
   if(m.r===6)test((m.fwd(x)>>6)===apply([1,1,2,4,8,8],x))
   for(let y=0;y<=m.R;y++){
      a++
      test(m.pair(x,y)===m.pair(m.fwd(x),m.fwd(y)))
      test(m.pair(x,y)===(m.pair(m.D(x),m.D(y))^dot(x,apply(m.defect,y))))
   }
 }
}
for(let {variant,base,trace,outputs} of lines('exhaust')){
 let m=programs[variant]
 let path=outputs.map((v,i)=>{
    let x=base+i
    test(m.fwd(x)===v&&m.rev(v)===x)
    if(m.r===6&&(variant!=='five'||x<64))test(v===apply(lifted,x))
    b++
    return m.track(x).path.map(z=>z.v)
 })
 test(digest(path)===trace,'intermediate sequence')
}
for(let {variant,schedule,frame,records,flips} of lines('pipeline')){
 const m=programs[variant]
 test(sum(records.map(r=>r[4]^r[5]))===flips)
 for(let [sha,x,y,z,truth,wire,i,j,k] of records){
    let p=echo(m,frame,x,y,z,schedule==='serial')
    const order=schedule==='parallel'?[x,z,y]:[x,y,z]
    test(p.out===truth&&order.map(m.aux).join()===[i,j,k].join(),'packet')
    test(echo(m,frame,x,y,z).first.q===p.first.q)
    c++;d+=wire^truth
 }
}
for(let rec of costs){
 test(rec.produce===0&&rec.turns===(rec.ops.turn||0)+(rec.ops.braid||0))
 if(rec.variant!=='old'&&rec.kind==='data'){
    let m=programs[rec.variant]
    test(rec.aux===(m.n-m.r)*({parallel:3,stagger:2,serial:1}[rec.schedule]))
 }
}
console.log(a+' pairing identities, '+b+' complete forward and reverse paths, '+c+' scalar calls, '+d+' flips and '+costs.length+' cost rows verified')

