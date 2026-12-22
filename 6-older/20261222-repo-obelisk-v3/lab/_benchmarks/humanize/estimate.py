"""Estimate uncached API tokens for seven arms without contacting a model."""

from collections import OrderedDict
import hashlib
import json
from math import ceil
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

from benchmark import ROOT, git, manifest, repository, task_prompt
import facts

SEEDS = [1, 2, 3]
BASE = 2200
TOOL_REQUEST = 90
TOOL_ENVELOPE = 55
FINAL_OUTPUT = 1100
VALIDATION = [250, 300]
# Global Claude API USD per MTok, checked 2026-11-21.
RATES = {"Opus 5.5": (4, 20), "Sonnet 5.5": (2, 10)}
PRICING = "https://platform.claude.com/docs/en/about-claude/pricing"
ARMS = {
    "none": "No context file",
    "agents": "AGENTS.md",
    "progress": "Progress file + Git",
    "file_tools": "File tools only",
    "history": "Full history",
    "recency": "Per-place recency",
    "harness": "Harness",
}


def tokens(payload):
    return ceil(len(payload.encode("utf-8") if isinstance(payload, str) else payload) / 4)


def resources(repo, task):
    docs = []
    for path in task["files_needed"]:
        if path not in task["files_created"]:
            blob = git(repo, "show", f"{task['base']}:{path}")
            docs.append(document(path, blob))
    with TemporaryDirectory(prefix="estimate-fixture-", dir=ROOT) as directory:
        root = Path(directory)
        facts.materialize(root, task["session"])
        for path in sorted({fact["path"] for fact in task["facts_needed"]}):
            docs.append(document(path, (root / path).read_bytes()))
    return docs


def document(path, content):
    return {
        "path": path,
        "key": f"{path}@{hashlib.sha256(content).hexdigest()}",
        "bytes": len(content),
        "tokens": tokens(path.encode() + b"\n" + content),
    }


def inputs(work):
    result = []
    with repository() as repo:
        for task in work["tasks"]:
            base = task["base"]
            result.append({
                "id": task["id"], "place": task["place"], "session": task["session"],
                "documents": resources(repo, task),
                "file_list": tokens(git(repo, "ls-tree", "-r", "--name-only", base)),
                "short_git": tokens(git(repo, "log", "-5", "--first-parent", "--format=%h %s", base)),
                "full_git": tokens(git(repo, "log", "--first-parent", "--format=%h %s", base)),
                "prompt": tokens(task_prompt(task)),
                "brief": f"{task['id']} {task['prompt']}\n",
            })
    return result


def grouped_reads(items):
    sizes = [doc["tokens"] for doc in items]
    return [sum(sizes[i:i + 3]) for i in range(0, len(sizes), 3)]


def usage(row, standing, tool_sizes):
    thread = BASE + row["prompt"] + standing
    charged_input = 0
    for response in tool_sizes:
        charged_input += thread
        thread += TOOL_REQUEST + TOOL_ENVELOPE + response
    return {
        "input": charged_input + thread,
        "output": FINAL_OUTPUT + TOOL_REQUEST * len(tool_sizes),
        "standing": standing,
        "tool_calls": len(tool_sizes),
        "peak_input": thread,
    }


def charge(tally, rates):
    return (tally["input"] * rates[0] + tally["output"] * rates[1]) / 1_000_000


def simulate(work, rows, harness):
    agents_size = tokens((ROOT / "AGENTS-template.md").read_bytes())
    allowance = harness[0][0]["allowance"]
    recency = {place: OrderedDict() for place in work["places"]}
    briefs = []
    past_session_tokens = 0
    output = {arm: [] for arm in ARMS}
    for index, row in enumerate(rows):
        docs = row["documents"]
        reads = grouped_reads(docs)
        period = recency[row["place"]]
        cached = []
        cache_size = 0
        for item in reversed(period.values()):
            if cache_size + item["tokens"] <= allowance:
                cache_size += item["tokens"]
                cached.append(item["key"])
        recent_hits = set(cached)
        progress_tokens = tokens("".join(briefs[-6:]))
        full_tokens = row["full_git"] + past_session_tokens
        plans = {
            "none": (0, [350, *reads]),
            "agents": (agents_size, reads),
            "progress": (progress_tokens, [row["short_git"], *reads]),
            "file_tools": (0, [row["file_list"], *reads]),
            "history": (full_tokens, reads),
            "recency": (cache_size, grouped_reads([doc for doc in docs if doc["key"] not in recent_hits])),
        }
        for arm, (standing, planned) in plans.items():
            score = usage(row, standing, [*planned, *VALIDATION])
            output[arm].append({"task": row["id"], "runs": [score] * len(SEEDS)})
        scores = []
        for seed_run in harness:
            load = seed_run[index]
            assert load["allowance"] == allowance
            missing = set(load["missing"])
            needed = grouped_reads([doc for doc in docs if doc["key"] in missing])
            scores.append(usage(row, load["standing"], [*needed, *VALIDATION]))
        output["harness"].append({"task": row["id"], "runs": scores})

        for doc in docs:
            period.pop(doc["path"], None)
            period[doc["path"]] = doc
        briefs.append(row["brief"])
        # A full-history attachment retains the prior prompt, baseline's tool transcript,
        # and a final assistant response. Charge each message once to the attachment.
        past_session_tokens += row["prompt"] + sum(reads) + sum(VALIDATION) + FINAL_OUTPUT
        past_session_tokens += (len(reads) + len(VALIDATION)) * (TOOL_REQUEST + TOOL_ENVELOPE)
    return output, allowance


def report(work, output, allowance, source_rows):
    rows = []
    grand = {model: 0.0 for model in RATES}
    for arm, tasks in output.items():
        scores = [score for task in tasks for score in task["runs"]]
        n = len(scores)
        tally = {key: sum(score[key] for score in scores) for key in ("input", "output", "standing")}
        spend = {model: charge(tally, rate) for model, rate in RATES.items()}
        for model, cost in spend.items():
            grand[model] += cost
        rows.append(
            f"| {ARMS[arm]} | {tally['standing']/n:,.0f} | {tally['input']/n:,.0f} | {tally['output']/n:,.0f} | "
            f"{tally['input']:,} | {tally['output']:,} | ${spend['Opus 5.5']:,.2f} | ${spend['Sonnet 5.5']:,.2f} |"
        )
    task_count = len(work["tasks"])
    task_runs = len(SEEDS) * task_count
    document_bytes = sum(doc["bytes"] for row in source_rows for doc in row["documents"])
    measured = sum(len(row["documents"]) for row in source_rows)
    largest_request = max(run["peak_input"] for tasks in output.values() for task in tasks for run in task["runs"])
    lines = [
        "# Three-run cost estimate",
        "",
        f"Each arm runs {task_count} tasks in each of three independent passes, or {task_runs} task runs per arm. Across seven arms that is {7 * task_runs} task runs per model.",
        "",
        f"Anthropic's standard global Claude API pricing, checked November 21, 2026, is **$4 input / $20 output for Opus 5.5** and **$2 input / $10 output for Sonnet 5.5**, per million tokens. These estimates use standard uncached rates, excluding cache discounts, batch discounts, taxes, and fast-mode or regional surcharges. [Anthropic pricing]({PRICING})",
        "",
        "| Arm | Avg standing tokens / task | Avg billable input / task | Avg billable output / task | Input, three runs | Output, three runs | Opus 5.5 | Sonnet 5.5 |",
        "| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        *rows,
        "",
        f"Estimated total for all seven arms is **${grand['Opus 5.5']:,.2f} on Opus 5.5** or **${grand['Sonnet 5.5']:,.2f} on Sonnet 5.5**. Running both suites would cost **${sum(grand.values()):,.2f}** under these assumptions.",
        f"The largest estimated single request is {largest_request:,} input tokens. Per-task input sums successive calls.",
        "",
        "## What is counted",
        "",
        f"The estimator read {measured} task-document instances ({document_bytes:,} content bytes) from the exact parent snapshots and the live handoff fixtures. File and Git payloads use ceiling(UTF-8 bytes / 4) plus the file path for read results. The counts and byte sizes are observed locally. Token conversions, tool plans, output lengths, and all dollar totals are estimates. Actual model runtimes, effectiveness, and prices paid were unmeasured.",
        "",
        f"Each simulated task starts with {BASE:,} tokens of common system and tool instructions plus the measured prompt size. A scripted tool turn groups up to three needed reads. Each turn adds {TOOL_REQUEST} estimated model output tokens and {TOOL_ENVELOPE} input tokens of tool-message overhead. Two more tool turns model patch application and validation with {VALIDATION[0]}- and {VALIDATION[1]}-token responses. Budget {FINAL_OUTPUT:,} additional output tokens per task for implementation, reasoning and the final answer. The uncached model resends the growing task context at each turn. The cost is (input × input rate + output × output rate) / 1,000,000, using unrounded totals.",
        "",
        "## Arm assumptions",
        "",
        "- **No context file.** Standard file and Git tools. One 350-token discovery result before targeted reads.",
        "- **AGENTS.md.** The fixed template is injected at each task. It describes repository layout and the handoff source without providing change values.",
        "- **Progress file + Git.** Injects the six most recent completed task briefs. One Git tool result loads five prior commit subjects.",
        "- **File tools only.** Starts with the current tree listing from the file tool and reads files by path. Git history is absent from its inputs.",
        "- **Full history.** Injects all preceding task transcripts at modeled size and all first-parent commit subjects visible at the current base. It still opens current versions of the files.",
        f"- **Per-place recency.** Starts empty and loads recent whole files for that place up to {allowance:,} standing tokens. Reads missing or changed versions. After the task, observed current versions replace that place's older copies.",
        f"- **Harness.** The existing formation code is replayed in its empty-record work mode, with default fixed places, the {allowance:,}-token allowance, and seeds 1–3. Five of its eight slots are used. Each document version is a distinct key for this estimate. A missing current version triggers a costed read. Standing selections and misses are measured in the scripted replay, and their token sizes use the same byte proxy.",
        "",
        "All arms use the recorded needed files as the estimator's tool plan. Real agents would need to discover what to read, could retry, and could emit very different amounts of code or reasoning. Deterministic arms repeat the same token estimate three times. No model was called.",
    ]
    (ROOT / "COST.md").write_text("\n".join(lines) + "\n", encoding="utf-8")
    (ROOT / "cost-estimates.json").write_text(json.dumps({
        "rates_usd_per_million": RATES, "seeds": SEEDS, "allowance": allowance,
        "sources": source_rows, "arms": output, "total_usd": grand,
    }, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")


def main():
    work = manifest()
    rows = inputs(work)
    harness = json.loads(subprocess.check_output(
        ["node", str(ROOT / "harness-estimate.mjs")],
        input=json.dumps({"places": work["places"], "tasks": rows, "seeds": SEEDS}).encode(),
    ))
    output, allowance = simulate(work, rows, harness)
    report(work, output, allowance, rows)
    print(f"Estimated seven arms over {len(rows)} tasks × {len(SEEDS)} runs per arm.")


if __name__ == "__main__":
    main()
