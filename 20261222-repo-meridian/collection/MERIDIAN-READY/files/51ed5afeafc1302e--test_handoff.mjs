import fs from 'node:fs';
import path from 'node:path';
import os from 'node:os';
import { pathToFileURL } from 'node:url';
const scratch = '/Users/founder/.hermes/profiles/experiments/cache/scratch/openclaw-handoff-test';
fs.mkdirSync(scratch, { recursive: true });
for (const file of ['events.jsonl','handoffs.jsonl']) fs.rmSync(path.join(scratch,file), { force: true });
const config = path.join(scratch, 'config.json');
fs.writeFileSync(config, JSON.stringify({ enabled: true, runDir: scratch, agents: ['main', 'coder'], headAgent: 'main', logHandoffs: true }));
const source = fs.readFileSync('/Users/founder/openclaw-measure/plugin/index.js', 'utf8').replace(
  'const CONFIG_PATH = join(homedir(), "openclaw-measure", "config.json");',
  `const CONFIG_PATH = ${JSON.stringify(config)};`
).replace('./v-stream.js', 'file:///Users/founder/openclaw-measure/plugin/v-stream.js');
const module = await import('data:text/javascript;base64,' + Buffer.from(source).toString('base64'));
const hooks = {};
module.default.register({ on(name, handler) { hooks[name] = handler; } });
const event = { toolName: 'sessions_spawn', toolCallId: 'call-1', params: { agentId: 'coder', task: 'Build the parser module.' } };
const ctx = { agentId: 'main', sessionKey: 'agent:main:offline-test' };
const allowed = hooks.before_tool_call(event, ctx);
if (allowed?.block) throw new Error('unexpected blocked hand-off');
const handoffs = path.join(scratch, 'handoffs.jsonl');
let rows = fs.readFileSync(handoffs, 'utf8').trim().split('\n').map(JSON.parse);
if (rows.length !== 1 || rows[0].text !== event.params.task || rows[0].targetAgentId !== 'coder') throw new Error('outbound text not preserved');
await hooks.agent_end({ messages: [{ role: 'assistant', content: [{ type: 'text', text: 'I finished the parser.' }] }], success: true }, { agentId: 'coder', sessionKey: 'agent:coder:offline-test' });
rows = fs.readFileSync(handoffs, 'utf8').trim().split('\n').map(JSON.parse);
if (rows.length !== 2 || rows[1].text !== 'I finished the parser.') throw new Error('final child text not preserved');
const missing = hooks.before_tool_call({ toolName: 'sessions_send', params: { sessionKey: 'agent:coder:offline-test' } }, ctx);
if (!missing?.block) throw new Error('missing outbound text not blocked');
console.log(JSON.stringify({ outbound: rows[0].text, inbound: rows[1].text, missingTextBlocked: true }));
