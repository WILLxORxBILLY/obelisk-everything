import fs from 'node:fs';
import path from 'node:path';
const root='/Users/founder/.hermes/profiles/experiments/cache/scratch/v-injection-test';
const project=path.join(root,'project'), run=path.join(root,'run');
fs.mkdirSync(project,{recursive:true});fs.mkdirSync(run,{recursive:true});
for(const x of fs.readdirSync(project))fs.rmSync(path.join(project,x),{force:true,recursive:true});
for(const x of fs.readdirSync(run))fs.rmSync(path.join(run,x),{force:true,recursive:true});
const configPath=path.join(root,'config.json');
const cfg={enabled:true,runDir:run,agents:['coder'],headAgent:'main',meridianFile:'/Users/founder/openclaw-measure/MERIDIAN.md',
 vStream:{active:true,projectRoot:project},protectedPatterns:[]};
fs.writeFileSync(configPath,JSON.stringify(cfg));
fs.writeFileSync(path.join(run,'v-state.json'),JSON.stringify({runDir:run,seq:0,k:1,previousG:1,changedAgents:[],latestV:null}));
const source=fs.readFileSync('/Users/founder/openclaw-measure/plugin/index.js','utf8')
 .replace('const CONFIG_PATH = join(homedir(), "openclaw-measure", "config.json");',`const CONFIG_PATH = ${JSON.stringify(configPath)};`)
 .replace('./v-stream.js','file:///Users/founder/openclaw-measure/plugin/v-stream.js');
const plugin=(await import('data:text/javascript;base64,'+Buffer.from(source).toString('base64'))).default;
const hooks={};plugin.register({on(name,fn){hooks[name]=fn;}});
const ctx={agentId:'coder',sessionKey:'agent:coder:offline',runId:'offline-run1',modelProviderId:'openai',modelId:'gpt-6-astra',hookInvocation:{assertActive(){}}};
const initial=await hooks.before_prompt_build({prompt:'Begin.'},ctx);
if(!initial.prependSystemContext.includes('\nV: Unsigned'))throw Error('missing initial V line');
const call={toolName:'exec',params:{command:'write parser'},toolCallId:'call-1',runId:ctx.runId};
hooks.before_tool_call(call,ctx);
fs.copyFileSync('/Users/founder/openclaw-measure/runs/edition3/calibration-solo-120s/project/toml_parser.py',path.join(project,'toml_parser.py'));
hooks.after_tool_call(call,ctx);
await hooks.agent_end({runId:ctx.runId,messages:[],success:true},ctx);
const state=JSON.parse(fs.readFileSync(path.join(run,'v-state.json')));
const ctx2={...ctx,runId:'offline-run2'};
const later=await hooks.before_prompt_build({prompt:'Begin.'},ctx2);
if(!(state.latestV>0) || !later.prependSystemContext.endsWith('V: '+String(state.latestV)))throw Error('later V line mismatch');
const scores=fs.readFileSync(path.join(run,'v-events.jsonl'),'utf8').trim().split('\n').map(JSON.parse);
if(scores.filter(x=>x.kind==='turn-score').length!==1)throw Error('missing turn score');
console.log(JSON.stringify({initial:initial.prependSystemContext.split('\n').at(-1),later:later.prependSystemContext.split('\n').at(-1),
 g:state.previousG,L2:scores.at(-1).L2,L3:scores.at(-1).L3,V:state.latestV,scoreFile:state.latestScoreFile}));
