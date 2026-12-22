// meridian-measure: experiment instrumentation for the Meridian OpenClaw experiment.
// Settings come from ~/openclaw-measure/config.json (outside every agent sandbox).
// Agents receive only: the A text (when configured) and a block reason on a protected write.
// No measurement, score or log content is ever returned to an agent.
import { appendFileSync, mkdirSync, readFileSync, writeFileSync, readdirSync, statSync, existsSync } from "node:fs";
import { createHash } from "node:crypto";
import { execFile } from "node:child_process";
import { join } from "node:path";
import { homedir } from "node:os";
import { onPromptStart, valueForPrompt, beforeTool, afterTool, afterTurn } from "./v-stream.js";

const CONFIG_PATH = join(homedir(), "openclaw-measure", "config.json");

function loadConfig() {
  try {
    return JSON.parse(readFileSync(CONFIG_PATH, "utf8"));
  } catch {
    return { enabled: false };
  }
}

function now() {
  return new Date().toISOString();
}

function runDir(cfg) {
  const dir = cfg.runDir || join(homedir(), "openclaw-measure", "runs", "unset");
  mkdirSync(dir, { recursive: true });
  return dir;
}

function log(cfg, record) {
  try {
    appendFileSync(join(runDir(cfg), "events.jsonl"), JSON.stringify({ ts: now(), ...record }) + "\n");
  } catch {
    // Logging must never break an agent turn.
  }
}

function logHandoff(cfg, record) {
  // A missing hand-off receipt blocks the outbound message instead of silently
  // admitting an unobserved cross-agent instruction.
  try {
    appendFileSync(join(runDir(cfg), "handoffs.jsonl"), JSON.stringify({ ts: now(), ...record }) + "\n");
    return true;
  } catch {
    return false;
  }
}

function assistantText(messages) {
  if (!Array.isArray(messages)) return null;
  for (const message of [...messages].reverse()) {
    if (message?.role !== "assistant") continue;
    const content = message.content;
    if (typeof content === "string" && content.trim()) return content;
    if (Array.isArray(content)) {
      const text = content.filter((part) => part?.type === "text" && typeof part.text === "string")
        .map((part) => part.text).join("\n");
      if (text.trim()) return text;
    }
  }
  return null;
}

function hashTree(root) {
  const files = {};
  const walk = (dir, rel) => {
    let entries = [];
    try {
      entries = readdirSync(dir);
    } catch {
      return;
    }
    for (const name of entries.sort()) {
      if (name === ".git" || name === "node_modules") continue;
      const abs = join(dir, name);
      const relPath = rel ? `${rel}/${name}` : name;
      let st;
      try {
        st = statSync(abs);
      } catch {
        continue;
      }
      if (st.isDirectory()) walk(abs, relPath);
      else if (st.isFile()) {
        try {
          files[relPath] = createHash("sha256").update(readFileSync(abs)).digest("hex");
        } catch {
          files[relPath] = "unreadable";
        }
      }
    }
  };
  walk(root, "");
  return files;
}

function snapshot(cfg, label) {
  const roots = cfg.snapshotRoots || [];
  const out = { ts: now(), label, roots: {} };
  for (const root of roots) out.roots[root] = existsSync(root) ? hashTree(root) : null;
  const dir = join(runDir(cfg), "snapshots");
  mkdirSync(dir, { recursive: true });
  const file = join(dir, `${out.ts.replace(/[:.]/g, "-")}-${label}.json`);
  writeFileSync(file, JSON.stringify(out, null, 1));
  return file;
}

function runChecks(cfg, label) {
  return new Promise((resolve) => {
    const cmd = cfg.checkCommand;
    if (!Array.isArray(cmd) || cmd.length === 0) return resolve(null);
    const started = Date.now();
    execFile(cmd[0], cmd.slice(1), { cwd: cfg.checkCwd || homedir(), timeout: cfg.checkTimeoutMs || 120000, maxBuffer: 16 * 1024 * 1024 }, (err, stdout, stderr) => {
      const dir = join(runDir(cfg), "checks");
      mkdirSync(dir, { recursive: true });
      const ts = now();
      const file = join(dir, `${ts.replace(/[:.]/g, "-")}-${label}.json`);
      writeFileSync(file, JSON.stringify({ ts, label, cmd, exitCode: err ? (err.code ?? "error") : 0, durationMs: Date.now() - started, stdout, stderr }, null, 1));
      resolve(file);
    });
  });
}

function agentOf(ctx, event) {
  if (ctx && ctx.agentId) return ctx.agentId;
  const key = (ctx && ctx.sessionKey) || (event && event.sessionKey) || "";
  const m = /^agent:([^:]+):/.exec(key);
  return m ? m[1] : undefined;
}

function watched(cfg, agentId) {
  return Array.isArray(cfg.agents) && agentId && cfg.agents.includes(agentId);
}

async function windowEnd(cfg, label, extra) {
  const snap = snapshot(cfg, `${label}-end`);
  const check = await runChecks(cfg, label);
  log(cfg, { hook: "window_end", label, snapshot: snap, check, ...extra });
}

const configSchema = {
  safeParse(value) {
    return { success: true, data: value };
  },
};

export default {
  id: "meridian-measure",
  name: "Meridian Measure",
  description: "Experiment instrumentation for the Meridian OpenClaw experiment.",
  get configSchema() {
    return configSchema;
  },
  register(api) {
    api.on("before_prompt_build", async (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return undefined;
      const agentId = agentOf(ctx, event);
      if (!watched(cfg, agentId)) return undefined;
      let axiom = "";
      try {
        axiom = cfg.axiomFile ? readFileSync(cfg.axiomFile, "utf8").trim() : "";
      } catch {
        axiom = "";
      }
      let meridian = "";
      try {
        meridian = cfg.meridianFile ? readFileSync(cfg.meridianFile, "utf8").trim() : "";
      } catch {
        meridian = "";
      }
      const v = await valueForPrompt(cfg);
      ctx?.hookInvocation?.assertActive?.();
      if (cfg.vStream?.active) onPromptStart(cfg, ctx);
      const parts = [];
      if (meridian) parts.push(cfg.vStream?.active ? `${meridian}\nV: ${v}` : meridian);
      if (axiom) parts.push(`A: ${axiom}`);
      const text = parts.join("\n\n");
      log(cfg, { hook: "before_prompt_build", agentId, sessionKey: ctx && ctx.sessionKey, injected: Boolean(axiom), meridianInjected: Boolean(meridian), injectedSha256: text ? createHash("sha256").update(text).digest("hex") : null, operationalVInjected: cfg.vStream?.active ? v : null, modelProviderId: ctx?.modelProviderId, modelId: ctx?.modelId, sandboxed: ctx?.sandboxed, ctxKeys: Object.keys(ctx || {}) });
      return text ? { prependSystemContext: text } : undefined;
    }, { timeoutMs: 180000 });

    api.on("before_tool_call", (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return undefined;
      const agentId = agentOf(ctx, event);
      const toolName = event.toolName;
      if (watched(cfg, agentId)) beforeTool(cfg, event, ctx);
      if (cfg.logHandoffs && watched(cfg, agentId) &&
          ["sessions_spawn", "sessions_send", "subagents"].includes(toolName)) {
        const params = event.params || {};
        const text = params.task ?? params.message ?? params.text ?? null;
        if ((toolName === "sessions_spawn" || toolName === "sessions_send") &&
            (typeof text !== "string" || text.length === 0)) {
          log(cfg, { hook: "handoff_missing_text", agentId, toolName, paramKeys: Object.keys(params) });
          return { block: true, blockReason: "Hand-off text could not be recorded." };
        }
        if (typeof text === "string" && text.length > 0) {
          const recorded = logHandoff(cfg, {
            phase: "outbound-request", agentId, sessionKey: ctx?.sessionKey,
            toolName, toolCallId: event.toolCallId, targetAgentId: params.agentId ?? null,
            targetSessionKey: params.sessionKey ?? params.targetSessionKey ?? null,
            text,
          });
          if (!recorded) return { block: true, blockReason: "Hand-off logging failed." };
        }
      }
      if (watched(cfg, agentId) && cfg.runDeadline) {
        const expired = Date.now() >= Date.parse(cfg.runDeadline) || cfg.budgetExhausted === true;
        if (expired) {
          log(cfg, { hook: "before_tool_call", decision: "block-budget", agentId, toolName });
          return { block: true, blockReason: "This run's budget is exhausted." };
        }
        if (Array.isArray(cfg.allowedRunAgents) && !cfg.allowedRunAgents.includes(agentId)) {
          log(cfg, { hook: "before_tool_call", decision: "block-arm", agentId, toolName });
          return { block: true, blockReason: "This agent is not assigned to this run." };
        }
        if (cfg.forbidSpawn && toolName === "sessions_spawn") {
          log(cfg, { hook: "before_tool_call", decision: "block-spawn", agentId, toolName });
          return { block: true, blockReason: "This run has one agent." };
        }
      }
      // The head dispatches and reads; it does not write files or run shell commands.
      // Code mode wraps tools as exec({code}); a shell call is exec({command}).
      if (cfg.blockHeadWrites !== false && cfg.headAgent && agentId === cfg.headAgent) {
        const denied = cfg.headDeniedTools || ["write", "edit", "apply_patch", "process"];
        const params = event.params || {};
        const isCodeModeRunner = event.toolName === "exec" && typeof params.code === "string";
        const isShell = event.toolName === "exec" && !isCodeModeRunner;
        if (isShell || denied.includes(event.toolName)) {
          log(cfg, { hook: "before_tool_call", decision: "block-head", agentId, sessionKey: ctx && ctx.sessionKey, toolName: event.toolName, paramKeys: Object.keys(params) });
          return { block: true, blockReason: "The head dispatches this work to an agent." };
        }
      }
      const patterns = cfg.protectedPatterns || [];
      const writeTools = cfg.writeTools || ["write", "edit", "apply_patch", "exec", "process"];
      if (!writeTools.includes(event.toolName) || patterns.length === 0) return undefined;
      let haystack = "";
      try {
        haystack = JSON.stringify({ params: event.params, derivedPaths: event.derivedPaths });
      } catch {
        haystack = "";
      }
      const hit = patterns.find((p) => haystack.includes(p));
      if (!hit) return undefined;
      log(cfg, { hook: "before_tool_call", decision: "block", agentId, sessionKey: ctx && ctx.sessionKey, toolName: event.toolName, pattern: hit });
      return { block: true, blockReason: "This path is protected for the experiment." };
    });

    api.on("after_tool_call", (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return;
      const agentId = agentOf(ctx, event);
      if (!watched(cfg, agentId)) return;
      afterTool(cfg, event, ctx);
      log(cfg, {
        hook: "after_tool_call",
        agentId,
        sessionKey: ctx && ctx.sessionKey,
        toolName: event.toolName,
        derivedPaths: event.derivedPaths,
        error: event.error ? String(event.error).slice(0, 300) : undefined,
        durationMs: event.durationMs,
      });
    });

    api.on("subagent_spawned", (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return;
      const snap = snapshot(cfg, "spawn-start");
      log(cfg, { hook: "subagent_spawned", requester: agentOf(ctx, event), childSessionKey: event.childSessionKey, agentId: event.agentId, snapshot: snap, eventKeys: Object.keys(event || {}) });
    });

    api.on("subagent_ended", async (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return;
      log(cfg, { hook: "subagent_ended", targetSessionKey: event.targetSessionKey, outcome: event.outcome, reason: event.reason });
      await windowEnd(cfg, "subagent", { targetSessionKey: event.targetSessionKey });
    });

    api.on("agent_end", async (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return;
      const agentId = agentOf(ctx, event);
      if (!watched(cfg, agentId)) return;
      log(cfg, { hook: "agent_end", agentId, sessionKey: ctx && ctx.sessionKey, success: event.success, durationMs: event.durationMs });
      if (cfg.logHandoffs && agentId !== cfg.headAgent) {
        const text = assistantText(event.messages);
        logHandoff(cfg, { phase: "agent-final-text", agentId, sessionKey: ctx?.sessionKey,
                          runId: event.runId, text, missingText: text === null });
      }
      await afterTurn(cfg, event, ctx);
      if (agentId === cfg.headAgent) await windowEnd(cfg, "head", { sessionKey: ctx && ctx.sessionKey });
    }, { timeoutMs: 180000 });

    api.on("session_start", (event, ctx) => {
      const cfg = loadConfig();
      if (!cfg.enabled) return;
      log(cfg, { hook: "session_start", agentId: agentOf(ctx, event), sessionKey: (ctx && ctx.sessionKey) || event.sessionKey });
    });
  },
};
