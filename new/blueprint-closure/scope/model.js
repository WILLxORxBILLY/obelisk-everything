const six=[36,37,31,29], eight=[63,173,73,221]
const range=n=>Array.from({length:n},(_,i)=>i)
function parity(x){let b=0;while(x){b^=x&1;x>>=1}return b}
const f=(i,m,r=1)=>parity(samples[i&511][r]&m), h=i=>f(i,51)
const xor=(a,slots)=>slots.reduce((s,k)=>s^a[k],0)
const bank=samples.map(([a,b])=>[six.map(m=>parity(m&a)),eight.map(m=>parity(m&b))])
const read=(r,i)=>bank[i&511][r]
const u=(i,...k)=>xor(read(0,i),k),v=(i,...k)=>xor(read(1,i),k)
function answer(i,j){
  return {a:[u(i,3),u(i+2,3)], b:[v(j,0,2,3),v(j+1,0,1,2,3),v(j+2,0,1)],
    joint:[u(i,1,2),v(j,2),u(i+1,0,1)]}
}
const toBit=a=>a.reduce((s,k)=>s^k,0)
const wrap=i=>(i+512)&511
const common=(r,i)=>r?v(i,1,2,3):u(i,0,3)
function history(r,i,n){
  return range(n).map(d=>read(r,i+d).join(''))
}
function group(keys,mask=51){
  const groups=new Map()
  keys.forEach((x,i)=>{
    if(!groups.has(x))groups.set(x,[])
    groups.get(x).push(i)
  })
  let errors=0
  for(const g of groups.values()){
    const ones=g.filter(i=>f(i,mask)).length;errors+=Math.min(ones,g.length-ones)
  }
  return {count:groups.size,errors,get:i=>groups.get(keys[i])}
}
const all=range(512)
function table(n){
  const a=all.map(i=>history(0,i,n).join('')),b=all.map(i=>history(1,i,n).join(''))
  return [group(a),group(b),group(all.map(i=>a[i]+b[i]))]
}
const windows=range(4).map(i=>table(i+1))
function commonTable(n){
  const keys=all.map(i=>range(n).map(t=>common(0,i+t)).join(''))
  return {...group(keys),loss:group(keys,73).errors,keys}
}
const sync=range(39).map(i=>commonTable(i+1))
function candidates(i,j,n){
  const [a,b]=windows[n-1],left=a.get(i),right=b.get(j),both=left.filter(k=>right.includes(k));
  return {left,right,both}
}
function torn(){
  const [a,b,ab]=windows[1]
  let plausible=0,bad=0
  for(const k of all){
    const left=a.get(k),right=b.get(k)
    plausible+=left.length*right.length
    bad+=left.filter(i=>h(i)!==h(k)).length*right.length
  }
  const ones=all.filter(i=>v(i,2)).length
  return {plausible,bad,flips:2*ones*(512-ones)}
}
const census=torn()
function classify(indices){
 if(!indices.length)return 'no match'
 const vals=new Set(indices.map(h))
 return vals.size===1?'h = '+h(indices[0]):'both h bits'
}
function absoluteMinimum(prop,value){
 return sync.findIndex(g=>g[prop]===value)+1
}
const phaseKeys=all.map(i=>range(9).map(t=>samples[(i+t)&511][1]&1).join(''))
