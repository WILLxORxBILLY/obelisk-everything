import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { fileURLToPath } from 'node:url';

const root = fileURLToPath(new URL('..',import.meta.url));
const launch = root + '/obelisk';
const invoke = (mode, data) => spawnSync(launch,[mode],{
  input:data,encoding:'utf8',timeout:10000,maxBuffer:4*1024*1024
});
const compile = request => {
  const proc = invoke('run', JSON.stringify(request));
  assert.equal(proc.status,0, proc.stderr);
  return JSON.parse(proc.stdout);
};
const single = (op,input={}) => compile({steps:[{op,input}]}).results[0].value;
const reject = data => assert.equal(invoke('run',typeof data==='string'?data:JSON.stringify(data)).status,2);
const example = name => JSON.parse(readFileSync(root + '/examples/' + name + '.json','utf8'));
const multiply = (l, r) => ({ x:String(+l.x ^ +r.x), z:String(+l.z ^ +r.z),
  p:(l.p + r.p + 2*(+l.z & +r.x)) % 4 });
const words = Array.from({length:16}, (_,i) => ({ x:String(i>>3), z:String(i>>2&1), p:i&3 }));
const products = words.flatMap(l=>words.map(r=>[l,r]));
const table = [];
for (let i=0; i<products.length; i+=64) {
  const cases=products.slice(i,i+64);
  const result=compile({steps:cases.map(words=>({op:'word',input:{words}})),outputs:cases.map((_,j)=>j)});
  for (const [j,[l,r]] of cases.entries()) {
    const w=result.results[j].value.word;
    assert.deepEqual(w,multiply(l,r));
    table.push(words.findIndex(s=>s.x===w.x && s.z===w.z && s.p===w.p));
  }
}
for (let a=0;a<16;a++) for (let b=0;b<16;b++) for (let c=0;c<16;c++) {
  assert.equal(table[16*table[16*a+b]+c],table[16*a+table[16*b+c]]);
}
const p=single('word',{words:['Z','X','Z','X'],positions:['0','1']});
assert.deepEqual(p.word,{p:2,x:'0',z:'0'});
assert.equal(single('word',{words:['Y','Y']}).word.p,0);
assert.equal(single('word',{words:['J','J']}).word.p,2);
assert.deepEqual(single('frame').crossings,[0,0,0,1]);
assert.deepEqual(single('frame').X_on_lines,[1,0,2,3]);

const cases=table.reduce((rows,value,index)=>{
  if(index%16===0)rows.push([]);
  rows.at(-1).push(value);
  return rows;
},[]);
for (const [records, expected] of [
  [words.map(w=>[w.x,w.z]),4],[words.map(w=>w.p>>1),16]
]) {
  const memory=single('finite',{records,targets:words,table:cases}).memory;
  assert.equal(memory.states,expected);
  assert.equal('decoder' in memory.target,expected===16);
  const left=products.map((_,i)=>memory.ids[i>>4]);
  const right=products.map((_,i)=>memory.ids[i&15]);
  const out=single('apply',{program:memory.compose,ids:left,right});
  assert.deepEqual(out.outputs,table.map(i=>memory.ids[i]));
}
const repaired=single('finite',{records:[0,0,1,1],targets:[0,1,0,1],probes:[[0,0,1,1],[0,1,0,1]]});
assert.deepEqual(repaired.current.collision,[0,1]);
assert.deepEqual(repaired.repair.probes,[1]);

const prep=compile(example('quantum-memory'));
assert.deepEqual(prep.results[1].value.outputs,[1,0]);
const receipt=compile(example('compose'));
assert.equal(compile({...example('compose'),expected:receipt.sha256}).sha256,receipt.sha256);
reject({...example('compose'),expected:'0'.repeat(64)});
const gram=single('quantum',{columns:[[2,[1,1]],[1,0],[0,1],[1,0],[0,1],[1,0],[0,1]],share:'1/2'});
assert.equal(gram.input_trace,'12');
assert.equal(gram.removal.region,'boundary');
assert.deepEqual(gram.state,[[['7/12','0'],['1/6','-1/6']],[['1/6','1/6'],['5/12','0']]]);
const y=single('operator',{matrix:[[0,[0,-1]],[[0,1],0]]}).operator;
assert.deepEqual(y,{terms:[{word:{p:0,x:'1',z:'1'},coefficient:['0','1']}],width:1});
assert.deepEqual(single('quantum',{columns:[[1,0]],channels:[[y]],effects:[[[1,0],[0,0]]]}).records,['0']);
const complex=[[['2','1'],[3,4]],[['-1','-2'],'1/7']];
assert.equal(single('operator',{matrix:complex}).operator.terms.length,4);
const phase=single('links',{links:[[[['3/5','4/5'],['-1/5','7/5']],[0,['3/5','4/5']]],
  [[['5/13','-12/13'],0],[['-2/13','-29/13'],['5/13','-12/13']]]]});
assert.deepEqual(phase.determinant,['3713/4225','-2016/4225']);
assert.notDeepEqual(phase.product,phase.reverse_product);
assert.equal(phase.same_record,true);

const ports = [null,1,'-2/3',4];
const targets = [7,0,'5/8',null];
const proj=single('interpolate',{table:ports.map((value,i)=>[value,targets[i]]),ports});
assert.deepEqual(proj.outputs,['7','0','5/8',null]);
assert.deepEqual(single('interpolate',{gates:proj.gates,ports}).outputs,proj.outputs);
assert.deepEqual(single('projective',{anchors:[[null,0],[null,1]],ports:[0,1,null]}).outputs,['2','3',null]);
const dynamics=single('dynamics',{
  transition:[[0,0,1],[0,1,0],[1,0,0]],read:[[1,1,0],[0,0,1]],
  lift:[['1/2',0],['1/2',0],[0,1]],times:[0,1,2],sandwich:[[1,1]], initial:[1,0,0]});
assert.equal(dynamics.closed_for_all_times,false);
assert.equal(dynamics.sandwich[0].recovers,false);
assert.deepEqual(dynamics.records[1],[[['0','0']],[['1','0']]]);
const orth=single('orthogonality',{both:[0,1],test_only:[1,1],stage_only:[1,1],different:[1,0],target_cycle:[1]});
assert.equal(orth.in_annihilator,true);
assert.equal(orth.uniform_threshold,null);
assert.equal(orth.separates,true);
const separated=single('orthogonality',{both:[0],test_only:[0],stage_only:[0],different:[1],target_cycle:[1]});
assert.equal(separated.in_annihilator,false);

const catalog=[[1],[-1],[2],[-2],[1,2],[1,-2],[-1,2],[-1,-2]];
let seed=31;
function next(n) { seed=(Math.imul(seed,1664525)+1013904223)>>>0; return seed % n; }
const formulas=Array.from({length:256},(_,mask)=>({variables:2,clauses:catalog.filter((_,i)=>mask>>i&1)}));
for (let i=0;i<256;i++) formulas.push({variables:6,clauses:Array.from({length:17},()=> {
  const used=new Set();
  while (used.size<3) used.add(1+(next(509)%6));
  return [...used].map(l=>next(47)%2 ? l : -l);
})});
for (let i=0;i<formulas.length;i+=64) {
  const batch=formulas.slice(i,i+64);
  const rs=compile({steps:batch.map(input=>({op:'sat',input})),outputs:batch.map((_,j)=>j)});
  for (const [j,{variables,clauses}] of batch.entries()) {
    let count=0;
    for (let mask=0;mask<(1<<variables);mask++) {
      if (clauses.every(row=>row.some(l=>Boolean(mask>>(Math.abs(l)-1)&1)===(l>0)))) count++;
    }
    assert.equal(rs.results[j].value.count,String(count));
  }
}

const phaseCases = [];
for (let n = 3; n <= 5; n++) {
  const allRows = [];
  for (let a = 0; a < n; a++) for (let b = a + 1; b < n; b++) for (let c = b + 1; c < n; c++) {
    allRows.push([a, b, c]);
  }
  const colorings = Array.from({length: 3 ** n}, (_, code) =>
    Array.from({length: n}, (_, i) => 1 + Math.floor(code / 3 ** i) % 3));
  for (let mask = 1; mask < 1 << allRows.length; mask++) {
    const triples = allRows.filter((_, i) => mask >> i & 1);
    if (new Set(triples.flat()).size !== n) continue;
    const actual = colorings.filter(colors => triples.every(row => new Set(row.map(i => colors[i])).size === 3));
    phaseCases.push({input: {n, triples, pair: [0, n - 1]}, actual});
  }
}
for (let start = 0; start < phaseCases.length; start += 64) {
  const batch = phaseCases.slice(start, start + 64);
  const {results} = compile({
    steps: batch.map(({input}) => ({op: 'phase_fold', input})),
    outputs: batch.map((_, i) => i)
  });
  for (const [i, {input: {n}, actual}] of batch.entries()) {
    const {value} = results[i];
    assert.equal(value.count, String(actual.length));
    assert.ok(value.max_states <= 3 ** value.width);
    if (actual.length === 0) {
      assert.equal(value.example, undefined);
      continue;
    }
    assert.ok(actual.some(colors => colors.every((color, port) => value.example[port] === color)));
    for (let a = 0; a < n; a++) for (let b = 0; b < n; b++) {
      assert.equal(value.classes.some(group => group.includes(a) && group.includes(b)),
        actual.every(colors => colors[a] === colors[b]));
    }
    assert.equal(value.forced, actual.every(colors => colors[0] === colors[n - 1]));
    if (value.forced) assert.equal(value.separating_witness, null);
    else assert.ok(actual.some(colors => colors[0] !== colors[n - 1] &&
      colors.every((color, port) => value.separating_witness[port] === color)));
  }
}
assert.equal(phaseCases.length, 970);
const chain = Array.from({length: 128}, (_, i) => [2 * i, 2 * i + 1, 2 * i + 2]);
assert.equal(single('phase_fold', {n: 257, triples: chain}).count, String(3n * 2n ** 128n));
for (const sign of [1, -1]) {
  const clauses = [[1, 1, 1], [sign, sign, sign]];
  const {results: [{value: source}, {value: folded}, {value: propagated}]} = compile({
    steps: [
      {op: 'force_compile', input: {clauses}},
      {op: 'phase_fold', input: {ref: 0, path: ['fold']}},
      {op: 'force_graph', input: {ref: 0, path: ['graph']}}
    ],
    outputs: [0, 1, 2]
  });
  for (const found of [folded, propagated]) {
    assert.equal(found.forced, sign < 0);
    if (sign < 0) assert.equal(found.separating_witness, null);
    else {
      const witness = found.separating_witness;
      const truth = new Map(source.variable_ports.map(([name, port]) =>
        [name, witness[port] === witness[source.true_port]]));
      assert.ok(clauses.every(clause =>
        clause.some(literal => truth.get(Math.abs(literal)) === (literal > 0))));
    }
  }
}
assert.equal(single('force_graph', {n: 1, edges: [], pair: [0, 0]}).forced, true);
assert.equal(single('force_graph', {n: 2, edges: [[0, 1]], pair: [0, 1]}).forced, false);

const four = [0,1,2,3];
const permutations = function* (xs) {
  if (xs.length === 0) yield [];
  else for (const [i, x] of xs.entries()) {
    for (const tail of permutations(xs.filter((_, j) => j !== i))) yield [x, ...tail];
  }
};
const bruteTransversal = table => [...permutations(table.map((_, i) => i))].some(columns =>
  new Set(columns.map((column, row) => table[row][column])).size === table.length);
for (const table of [
  [[0]],
  [[0,1],[1,0]],
  [[0,1,2],[1,2,0],[2,0,1]],
  four.map(a => four.map(b => (a + b) % 4)),
  four.map(a => four.map(b => a ^ b)),
  four.map(a => four.map(b => [1,3,0,2][[3,2,0,1][a] ^ [0,3,2,1][b]]))
]) {
  const n = table.length;
  for (const origin of [[0,0],[n-1,0],[0,n-1]]) {
    const result = single('group_curvature', {table, origin});
    assert.equal(result.applicable, true);
    assert.equal(result.flat_possible, bruteTransversal(table));
    assert.equal(result.entropy_bits, result.flat_possible ? 1 : 0);
    assert.equal(result.support_hessian, result.flat_possible ? '1/4' : '0');
  }
}
const nonGroupLatin = [[0,1,2,3,4],[1,0,3,4,2],[2,3,4,0,1],[3,4,1,2,0],[4,2,0,1,3]];
assert.equal(bruteTransversal(nonGroupLatin), true);
assert.equal(single('group_curvature', {table: nonGroupLatin}).reason, 'not_group_isotope');
assert.equal(single('group_curvature', {table: [[0,1],[0,1]]}).reason, 'not_latin');
const binaryTable = four.map(a => four.map(b => a ^ b));
for (const row of four) for (const column of four) {
  const partial = binaryTable.map(values => [...values]);
  partial[row][column] = null;
  const result = single('group_curvature', {table: partial});
  assert.equal(result.inferred_parent, true);
  assert.equal(result.flat_possible, true);
}
const withManyBlanks = binaryTable.map(values => [...values]);
withManyBlanks[0][0] = withManyBlanks[1][1] = null;
assert.equal(single('group_curvature', {table: withManyBlanks}).reason, 'parent_recovery_bound');
assert.equal(single('group_curvature', {
  table: binaryTable, removed: [[0,0],[1,1],[2,2]]
}).flat_possible, true);
assert.equal(single('group_curvature', {
  table: binaryTable, removed: four.map(c => [0,c])
}).flat_possible, false);
assert.equal(single('group_curvature', {
  table: binaryTable, removed: [[0,0],[0,1],[1,2],[1,3]]
}).reason, 'deletion_bound');

for (const payload of [
  '{"steps":[],"steps":[{"op":"frame"}]}',
  '{"steps":[{"op":"word","input":{"words":["X"],"positions":["00"]}}]}',
  {steps:[{op:'run_shell',input:{command:'true'}}]},
  {steps:[{op:'finite',input:{records:{ref:0},targets:[0]}}]},
  {steps:[{op:'apply',input:{program:{domain:2,roots:[2],nodes:[[0,2,0]]},ids:[0]}}]},
  {steps:[{op:'quantum',input:{columns:[[1,0]],channels:[[[[1,0],[0,0]]]]}}]},
  {steps:[{op:'quantum',input:{state:[[0,1],[1,0]]}}]},
  {steps:[{op:'operator',input:{matrix:[['170141183460469231731687303715884105728']]}}]},
  {steps:[{op:'phase_fold',input:{n:3,triples:[[0,1,2]],tree:[0,[0,2]]}}]},
  {steps:[{op:'phase_fold',input:{n:4,triples:[[0,1,2]]}}]},
  {steps:[{op:'force_compile',input:{clauses:[[0,1,2]]}}]},
  {steps:[{op:'force_graph',input:{n:3,edges:[[0,1],[1,0]]}}]},
  {steps:[{op:'force_graph',input:{n:3,edges:[[0,1]],palette:[0,1,2]}}]},
  {steps:[{op:'group_curvature',input:{table:[[0,1],[1,2]]}}]},
  ' '.repeat(1_048_577)
]) reject(payload);
assert.equal(single('finite',{records:[{literal:{ref:0}}],targets:[17]}).record_ids[0],0);

const frames=[
  {jsonrpc:'2.0',id:1,method:'initialize',params:{protocolVersion:'2025-11-25'}},
  {jsonrpc:'2.0',method:'notifications/initialized'},
  {jsonrpc:'2.0',id:2,method:'tools/list'},
  {jsonrpc:'2.0',id:3,method:'tools/call',params:{name:'obelisk_compile',arguments:example('compose')}},
  {jsonrpc:'2.0',id:4,method:'tools/call',params:{name:'obelisk_schema',arguments:{operation:'phase_fold'}}},
  {jsonrpc:'2.0',id:5,method:'resources/read',params:{uri:'file:///etc/hosts'}},
  {jsonrpc:'2.0',id:6,method:'tools/call',params:{name:'obelisk_compile',arguments:{steps:[{op:'exec'}]}}}
];
const mac=invoke('serve',frames.map(item=>JSON.stringify(item)).join('\n')+'\n');
assert.equal(mac.status,0,mac.stderr);
const messages=mac.stdout.trim().split('\n').map(JSON.parse);
assert.equal(messages.length,6);
assert.deepEqual(messages[1].result.tools.map(t=>t.name),['obelisk_compile','obelisk_schema']);
assert.deepEqual(messages[2].result.structuredContent,receipt);
assert.match(messages[3].result.structuredContent.input,/triples/);
assert.equal(messages[4].error.code,-32601);
assert.equal(messages[5].result.isError,true);
console.log('Verified 256 signed products, 4,096 associativity cases, 512 exact CNFs, 970 phase folds, force-switch composition, replay, malformed inputs and the MCP handshake.');
