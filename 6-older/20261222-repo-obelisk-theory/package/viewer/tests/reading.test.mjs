import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {execFileSync} from 'node:child_process';
const base={fixed:true,l1:1,l2:.5,start:1,end:.25,scale:.1};
test('missing L2 never coerces to measured zero; Python parity on declared cases', async()=>{
 assert.ok(fs.existsSync('src/reading.js'),'reading adapter must exist');
 const {assessReading}=await import('../src/reading.js');
 const cases=[base,{...base,l2:null},{...base,l2:0},{...base,l1:0,l2:0},{...base,l1:0,l2:.5},{...base,start:null},{...base,start:.25},{...base,fixed:false,l1:null,l2:null}];
 const py=`import sys,json,copy\nsys.path.insert(0,'../src')\nfrom obelisk.window import assess\nb=json.load(open('../src/obelisk/examples/synthetic-window.json'))\nout=[]\nfor c in json.load(sys.stdin):\n p=copy.deepcopy(b);p['invocation']['axiom']={'fixed':c['fixed'],'name':'synthetic-local-axiom' if c['fixed'] else None};p['l1']=c['l1'];p['l2']=c['l2'];p['endpoints']={'start':{'gap':c['start']},'end':{'gap':c['end']}};p['normalization']['name']='signed_tanh';p['normalization']['scale']=c['scale'];r=assess(p);out.append({k:r[k] for k in ['status','l3','v']})\nprint(json.dumps(out))`;
 const expected=JSON.parse(execFileSync(process.env.PYTHON||'python',['-c',py],{input:JSON.stringify(cases),encoding:'utf8'}));
 cases.forEach((c,i)=>{const got=assessReading(c);assert.equal(got.status,expected[i].status);for(const k of ['l3','v']){if(expected[i][k]===null)assert.equal(got[k],null);else assert.ok(Math.abs(got[k]-expected[i][k])<1e-12);}});
 for(const l2 of [NaN,Infinity,-.1,1.1,'0.5',undefined])assert.throws(()=>assessReading({...base,l2}));
});
