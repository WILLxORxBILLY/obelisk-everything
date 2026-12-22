// Host-only operational V stream. No g/L2/L3 data enters agent prompts.
import { appendFileSync, existsSync, lstatSync, mkdirSync, readFileSync, readdirSync, renameSync, writeFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import { execFile } from 'node:child_process';
import { join, dirname } from 'node:path';

const starts = new Map();
const toolStarts = new Map();
const changedRuns = new Set();
let scoreQueue = Promise.resolve();

const sha = (data) => createHash('sha256').update(data).digest('hex');
const runKey = (runId, agentId) => `${agentId || 'unknown'}:${runId || 'unknown'}`;
const toolKey = (event, ctx) => `${runKey(ctx?.runId ?? event.runId, ctx?.agentId)}:${event.toolCallId ?? 'unknown'}`;
const statePath = (cfg) => join(cfg.runDir, 'v-state.json');

function projectFiles(root) {
  const out = {};
  function walk(dir, rel) {
    let names;
    try { names = readdirSync(dir).sort(); }
    catch { out[rel || '.'] = 'unreadable-directory'; return; }
    for (const name of names) {
      const abs = join(dir, name), key = rel ? `${rel}/${name}` : name;
      try {
        const st = lstatSync(abs);
        if (st.isSymbolicLink()) { out[key] = 'symlink'; continue; }
        if (st.isDirectory()) walk(abs, key);
        else if (st.isFile()) out[key] = sha(readFileSync(abs));
      } catch { out[key] = 'unreadable-file'; }
    }
  }
  if (existsSync(root)) walk(root, '');
  return out;
}
function treeHash(files) { return sha(JSON.stringify(files)); }
function readState(cfg) {
  try { return JSON.parse(readFileSync(statePath(cfg), 'utf8')); }
  catch { return null; }
}
function writeState(cfg, state) {
  const target = statePath(cfg), tmp = `${target}.next`;
  mkdirSync(cfg.runDir, { recursive: true });
  writeFileSync(tmp, JSON.stringify(state, null, 2));
  renameSync(tmp, target);
}
function record(cfg, row) {
  mkdirSync(cfg.runDir, { recursive: true });
  appendFileSync(join(cfg.runDir, 'v-events.jsonl'), JSON.stringify({ ts: new Date().toISOString(), ...row }) + '\n');
}
function capture(cfg, agentId, runId) {
  const root = cfg.vStream.projectRoot;
  const tag = `${Date.now()}-${agentId}-${String(runId || 'unknown').replace(/[^a-zA-Z0-9-]/g, '').slice(0, 32)}`;
  const dest = join(cfg.runDir, 'v-snapshots', tag);
  mkdirSync(dest, { recursive: true });
  const files = projectFiles(root);
  let stable = true;
  for (const [relative, expected] of Object.entries(files)) {
    if (expected === 'symlink' || expected.startsWith('unreadable-')) { stable = false; continue; }
    try {
      const source = join(root, relative), target = join(dest, relative);
      if (!lstatSync(source).isFile()) { stable = false; continue; }
      const bytes = readFileSync(source);
      if (sha(bytes) !== expected) { stable = false; continue; }
      mkdirSync(dirname(target), { recursive: true });
      writeFileSync(target, bytes);
    } catch { stable = false; }
  }
  return { dest, files, hash: treeHash(files), stable };
}
function scoreSnapshot(snapshot, output) {
  return new Promise((resolve, reject) => {
    execFile('/usr/bin/python3', ['/Users/founder/openclaw-measure/host/operational_score.py',
      '--snapshot', snapshot, '--output', output],
      { timeout: 150000, maxBuffer: 256 * 1024 }, (error, stdout, stderr) => {
        if (error) return reject(new Error(`host scorer failed: ${String(stderr).slice(0, 600)}`));
        try { resolve(JSON.parse(stdout)); }
        catch { reject(new Error('host scorer returned invalid JSON')); }
      });
  });
}

export function onPromptStart(cfg, ctx) {
  if (!cfg.vStream?.active) return;
  const key = runKey(ctx?.runId, ctx?.agentId);
  if (!starts.has(key)) {
    const files = projectFiles(cfg.vStream.projectRoot);
    starts.set(key, { files, hash: treeHash(files), sessionKey: ctx?.sessionKey });
  }
}
export async function valueForPrompt(cfg) {
  if (!cfg.vStream?.active) return 'Unsigned';
  await scoreQueue;
  const state = readState(cfg);
  if (!state || state.runDir !== cfg.runDir) return 'Unsigned';
  return state.latestV === null ? 'Unsigned' : String(state.latestV);
}
export function beforeTool(cfg, event, ctx) {
  if (!cfg.vStream?.active || !['exec','write','edit','apply_patch','process'].includes(event.toolName)) return;
  toolStarts.set(toolKey(event, ctx), { hash: treeHash(projectFiles(cfg.vStream.projectRoot)), runId: ctx?.runId ?? event.runId,
    agentId: ctx?.agentId, concurrent: toolStarts.size > 0 });
}
export function afterTool(cfg, event, ctx) {
  if (!cfg.vStream?.active) return;
  const key = toolKey(event, ctx), start = toolStarts.get(key);
  if (!start) return;
  toolStarts.delete(key);
  const after = treeHash(projectFiles(cfg.vStream.projectRoot));
  if (start.hash !== after) {
    changedRuns.add(runKey(start.runId, start.agentId));
    record(cfg, { kind: 'tool-project-delta', runId: start.runId, agentId: start.agentId,
      toolCallId: event.toolCallId, overlappingTool: start.concurrent || toolStarts.size > 0,
      beforeHash: start.hash, afterHash: after });
  }
}
export async function afterTurn(cfg, event, ctx) {
  if (!cfg.vStream?.active) return;
  const agentId = ctx?.agentId, runId = event.runId ?? ctx?.runId;
  const key = runKey(runId, agentId), start = starts.get(key);
  let snap;
  try { snap = capture(cfg, agentId, runId); }
  catch (error) {
    record(cfg, { kind: 'capture-error', agentId, runId, error: String(error) });
    return;
  }
  starts.delete(key);
  const ownToolChanged = changedRuns.delete(key);
  const observedTurnDelta = start ? start.hash !== snap.hash : null;
  const entry = { agentId, runId, sessionKey: ctx?.sessionKey, snapshot: snap.dest,
    snapshotHash: snap.hash, stable: snap.stable, ownToolChanged, observedTurnDelta };
  // Turn snapshots are captured immediately; scoring is serialized so each
  // delta is computed against the preceding scored checkpoint, not a race.
  scoreQueue = scoreQueue.then(async () => {
    const state = readState(cfg);
    if (!state || state.runDir !== cfg.runDir) throw new Error('missing or wrong operational V baseline');
    const seq = state.seq + 1;
    if (!snap.stable) throw new Error('parser changed during endpoint capture');
    const scored = await scoreSnapshot(snap.dest, join(cfg.runDir, 'v-scores', `turn-${seq}.json`));
    const changedAgents = new Set(state.changedAgents || []);
    if (ownToolChanged && agentId) changedAgents.add(agentId);
    const l2 = changedAgents.size / 4;
    const delta = state.previousG - scored.g;
    const k = state.k;
    const l3 = k > 0 ? Math.tanh(delta / k) : null;
    const v = l3 === null ? null : l2 * l3;
    const next = { ...state, seq, previousG: scored.g, changedAgents: [...changedAgents].sort(),
      latestV: v, latestAgent: agentId, latestScoreFile: scored.score_file };
    writeState(cfg, next);
    record(cfg, { kind: 'turn-score', seq, ...entry, previousG: state.previousG, currentG: scored.g,
      k, deltaG: delta, L2: l2, L3: l3, V: v, changedAgents: next.changedAgents,
      scoreFile: scored.score_file, passed: scored.passed, total: scored.total,
      missingDeliverable: scored.missing_deliverable,
      note: 'Observed tool-bracket file deltas are not causal writer proof when turns overlap.' });
  }).catch((error) => {
    const state = readState(cfg);
    if (state) writeState(cfg, { ...state, latestV: null });
    record(cfg, { kind: 'turn-score-error', ...entry, error: String(error) });
  });
  await scoreQueue;
}
export function pendingScores() { return scoreQueue; }
