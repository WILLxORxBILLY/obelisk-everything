"""Browse the published Obelisk registry without Git history or network access."""

import argparse
import gzip
import re
import sys
from collections import Counter, defaultdict, deque
import json
from pathlib import Path
from urllib.parse import quote


REGISTRY = Path(__file__).resolve().parents[1] / "registry"
UNRESOLVED = {"open", "open-equivalence", "partial"}


def load(name, *, optional=False):
    path = REGISTRY / f"{name}.json"
    if optional and not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


class Registry:
    def __init__(self):
        self.graph = load("graph")
        self.manifest = load("manifest")
        self.coverage = load("current/coverage", optional=True)
        self.current = load("current/manifest", optional=True)
        self.readings = load("lanes")
        self.advances = load("advances", optional=True)
        self.records = self.advances.get("changes", {})
        self.preserved = self.advances.get("preservation", {})
        self.refs = sorted(set(self.manifest["refs"]) | set(self.records) | set(self.preserved))
        self.repository = self.manifest["repository"].rstrip("/")

        self.claims = {row["id"]: row for row in self.graph["claims"]}
        self.by_name = defaultdict(set)
        self.users = defaultdict(list)
        self.selected_by = defaultdict(set)
        self.reading_at = defaultdict(set)
        for key, row in self.claims.items():
            for name in [key, *row["aliases"]]:
                self.by_name[name.casefold()].add(key)
            for prerequisite in row["uses"]:
                self.users[prerequisite].append(key)
        for name, record in self.records.items():
            for key in record.get("reviewed_entries", ()):
                self.selected_by[key].add(name)
        for name, source in self.readings.items():
            self.reading_at[source["commit"], source["path"]].add(name)

    def describe(self, key):
        row = self.claims[key]
        return f"{key}  {', '.join(row['aliases'])}  [{row['status']}]"

    def lookup(self, term):
        matches = sorted(self.by_name.get(term.casefold(), ()))
        if not matches:
            raise ValueError(f"Unknown claim ID or alias {term!r}. Try ‘find {term}’.")
        if len(matches) > 1:
            if term in self.claims:
                return term
            exact = [key for key in matches if term in self.claims[key]["aliases"]]
            if len(exact) == 1:
                return exact[0]
            raise ValueError(f"Ambiguous alias {term!r}. Use one of {', '.join(matches)}.")
        return matches[0]

    def source_url(self, source):
        path = quote(source["path"], safe="/")
        return f"{self.repository}/blob/{source['commit']}/{path}"

    def ref_tip(self, name):
        if name in self.records:
            return self.records[name]["tip"]
        if name in self.preserved:
            return self.preserved[name]
        original = self.manifest["refs"][name]
        return original.get("peeled") or original["oid"]

    def walk(self, key, neighbors):
        """Yield one shortest path per reached entry, in breadth-first order."""
        pending = deque([(key,)])
        seen = {key}
        while pending:
            path = pending.popleft()
            for target in sorted(neighbors(path[-1])):
                if target in seen:
                    continue
                seen.add(target)
                route = (*path, target)
                yield route
                pending.append(route)


def overview(registry):
    statuses = Counter(row["status"] for row in registry.claims.values())
    snapshot = registry.manifest
    print(f"Bulk census  {snapshot['cutoff_utc']}")
    if registry.advances:
        print(f"Supplement   {registry.advances['as_of_utc']}")
    print(f"{len(registry.refs)} published ref pins across both ledgers.")
    print(f"Bulk inventory of {snapshot['commits']:,} commits and "
          f"{snapshot['distinct_tip_blobs']:,} distinct blobs at the pinned tips.")
    if registry.current:
        print(f"Latest inventory of {registry.current['commits']:,} commits and "
              f"{registry.current['distinct_tip_blobs']:,} distinct blobs at the pinned tips.")
    if registry.coverage:
        totals=registry.coverage["counts"]
        print(f"{totals['anchored']:,} blobs have direct claim anchors. "
              f"{totals['no_anchor']:,} have none. An anchor covers a claim, not a file.")
    print(f"{len(registry.claims)} curated entries with "
          f"{sum(len(row['uses']) for row in registry.claims.values())} recorded links.")
    print("\nEvidence status counts")
    for status, count in sorted(statuses.items()):
        print(f"  {count:4}  {status}")
    print("\nTry ‘claim U04’, ‘find cross-return’, ‘impact F09’, ‘lane joint-acquisition’ or ‘gaps’.")
    print("See canonical/EXPLORE.md for the scope of these lookups.")


def find(registry, terms, statuses, limit):
    known = {row["status"] for row in registry.claims.values()}
    unknown = set(statuses) - known
    if unknown:
        raise ValueError(f"Unknown status {', '.join(sorted(unknown))}. "
                         f"Available statuses are {', '.join(sorted(known))}.")
    query = " ".join(terms).casefold().split()
    exact_query = " ".join(query)
    results = []
    for key, row in registry.claims.items():
        if statuses and row["status"] not in statuses:
            continue
        names = [text.casefold() for text in [key, *row["aliases"]]]
        location = " ".join([row["locator"], row["evidence"]["path"]]).casefold()
        fields = [" ".join(names), location, row["hypotheses"].casefold(), row["statement"].casefold()]
        if all(any(term in field for field in fields) for term in query):
            rank = (exact_query in names, sum(any(term in name for name in names) for term in query))
            results.append((rank, key))
    results.sort(key=lambda item: (-item[0][0], -item[0][1], item[1]))
    print(f"{len(results)} matching curated entries")
    for _, key in results[:limit]:
        print(registry.describe(key))
        print(f"  canonical/registry/THEOREMS.md#{key.lower()}")
    if len(results) > limit:
        print(f"Showing {limit}. Increase --limit or refine the query.")


def show_claim(registry, name, transitive):
    key = registry.lookup(name)
    row = registry.claims[key]
    evidence = row["evidence"]
    print(registry.describe(key))
    print(f"Registry  canonical/registry/THEOREMS.md#{key.lower()}")
    print(f"Source    {registry.source_url(evidence)}")
    print(f"Locator   {row['locator']}")
    print(f"Blob      {evidence['blob']}")
    print(f"\nHypotheses\n{row['hypotheses']}")
    print(f"\nRecorded statement\n{row['statement']}")
    print("\nDirect upstream links")
    for prerequisite in row["uses"]:
        print(f"  {registry.describe(prerequisite)}")
    if not row["uses"]:
        print("  None recorded.")
    matches = registry.reading_at.get((evidence["commit"], evidence["path"]), set())
    selections = registry.selected_by.get(key, set())
    if matches or selections:
        print("\nExplicit branch links")
        for branch in sorted(matches | selections):
            reasons = []
            if branch in matches:
                reasons.append("same pinned reading")
            if branch in selections:
                reasons.append("selected in supplement")
            print(f"  {branch}  ({', '.join(reasons)})")
    if transitive:
        print("\nUpstream paths beyond one link")
        paths = [path for path in registry.walk(key, lambda entry: registry.claims[entry]["uses"])
                 if len(path) > 2]
        for path in paths:
            print(f"  {' -> '.join(path)}  [{registry.claims[path[-1]]['status']}]")
        if not paths:
            print("  None recorded.")
    print(f"\nDirect downstream links  {len(registry.users[key])}")
    print("Read status and replay scope in canonical/REPLAY.md#evidence-ledger.")


def impact(registry, name, direct):
    key = registry.lookup(name)
    print(registry.describe(key))
    paths = list(registry.walk(key, registry.users.__getitem__))
    if direct:
        paths = [path for path in paths if len(path) == 2]
    print(f"{len(paths)} downstream entries")
    for path in paths:
        print(f"  {' -> '.join(path)}  {', '.join(registry.claims[path[-1]]['aliases'])}  "
              f"[{registry.claims[path[-1]]['status']}]")
    print("A path shows recorded links, including context or comparisons.")


def blob(registry, prefix):
    """Show every placement and evidence class for one content object."""
    prefix = prefix.lower()
    if not re.fullmatch("[0-9a-f]{7,40}", prefix):
        raise ValueError("Use at least seven hexadecimal Git blob digits")
    if not registry.current or not registry.coverage:
        raise ValueError("Blob lookup requires the current inventory under canonical/registry/current")
    refs = sorted(registry.current["refs"])
    if registry.coverage["as_of"] != registry.current["cutoff_utc"] or refs != registry.refs:
        raise ValueError("Inconsistent inventory. Restore a single published checkout.")
    with gzip.open(REGISTRY / "current/coverage.tsv.gz", "rt", encoding="utf-8") as rows:
        hits = [line.rstrip("\n").split("\t") for line in rows if line.startswith(prefix)]
    if not hits:
        raise ValueError("No matching blob at this source cut")
    if len(hits) != 1:
        raise ValueError("Ambiguous Git blob prefix. Supply more digits.")
    oid, now, history, kinds, ids, native, lean, math = hits[0]
    print(f"{oid}  {kinds}")
    print(f"Native receipts  {native}    Lean baseline  {lean}    Mathlib  {math}")
    if ids == "-":
        print("No direct claim anchor. Review the source before drawing a conclusion.")
    else:
        for key in ids.split(","):
            print(registry.describe(key))
    for i, ref in enumerate(refs):
        if int(history, 16) & (1 << i):
            point = "tip" if int(now, 16) & (1 << i) else "history only"
            print(f"  {point:<13} {ref}")


def lane(registry, term):
    query = term.casefold()
    exact = [name for name in registry.refs if query in
             (name.casefold(), name.removeprefix("heads/").casefold())]
    matches = exact or [name for name in registry.refs if query in name.casefold()]
    print(f"{len(matches)} matching published ref pins")
    for name in matches:
        tip = registry.ref_tip(name)
        record = registry.records.get(name)
        print(f"\n{name}")
        print(f"  Tree at pinned commit  {registry.repository}/tree/{tip}")
        scope=registry.coverage.get("refs",{}).get(name)
        if scope:
            print(f"  Historical blobs {scope['historical_blobs']:,}, at tip {scope['current_blobs']:,}, "
                  f"with anchors anywhere in history {scope.get('anchor_blobs',0):,}.")
        earlier = registry.manifest["refs"].get(name)
        if record:
            print(f"  Supplement  {record['commits']} commits since {record['base']}")
            if record.get("disposition"):
                print(f"  {record['disposition']}")
            for key in record.get("reviewed_entries", ()):
                print(f"  {registry.describe(key)}")
        elif name in registry.preserved:
            print("  Preservation pin in the supplement.")
        elif earlier:
            print(f"  Bulk census pin  {registry.manifest['cutoff_utc']}")
        reading = registry.readings.get(name)
        if reading:
            print(f"  Selected reading  {registry.source_url(reading)}")
            if reading["commit"] != tip:
                print("  Reading and pinned tip have different commits.")


def proof_queue(show, limit):
    """Join receipts by the original blob, without overwriting earlier failures."""
    sys.path.insert(0, str(Path(__file__).resolve().parent))
    from repair_status import receipts, read
    repairs, _ = receipts()
    sources = read('sources')
    seen = set()
    retention = json.loads((REGISTRY.parent / "proofs/retention/receipt.json").read_bytes())
    sections = defaultdict(list)
    for name, receipt in retention["replays"].items():
        if receipt["exit_code"] == 0:
            for fragment in receipt["fragments"]:
                sections[fragment].append(name)
    outside = {}
    attempts = defaultdict(list)
    parents = defaultdict(set)
    for table in sorted(REGISTRY.glob("recovery-*.tsv.gz")):
        tag = table.name[len("recovery-"):-len(".tsv.gz")]
        with gzip.open(table, "rt", encoding="utf-8") as rows:
            for line in rows:
                r = line.rstrip("\n").split("\t")
                if tag == "coverage":
                    if r[2] == "outside-recovery":
                        outside[r[0]] = r[-1]
                elif tag == "context":
                    parents[r[0]].add(r[1])
                else:
                    attempts[r[0]].append((tag, r[2]))
    summary = Counter()
    printed = 0
    with gzip.open(REGISTRY / "batch.tsv.gz", "rt", encoding="utf-8") as rows:
        for line in rows:
            oid, _, _, status, _ = line.split("\t", 4)
            if status not in ("error", "pending"):
                continue
            results = attempts[oid]
            passes = {tag for tag, result in results if result == "elaborated"}
            if passes - {"ports"}:
                group = "declared-imports"
            elif passes:
                group = "compatibility"
            elif oid in sections:
                group = "section-replay"
            elif any(v == "resource-limit" for _, v in results):
                group = "resource-limit"
            elif status == "pending" or any(v == "pending" for _, v in results):
                group = "pending"
            elif parents[oid]:
                group = "fragment"
            elif results:
                group = "retry-error"
            else:
                group = "no-retry"
            if oid in repairs:
                if group in ('declared-imports', 'compatibility', 'section-replay') or oid in seen:
                    raise ValueError('Duplicate recovery for '+oid)
                seen.add(oid)
                receipt = repairs[oid]
                if receipt['status'] != 'unresolved':
                    group = receipt['status']

            summary[group] += 1
            if printed < limit and (group == show or
                    (show == 'remaining' and oid in repairs and receipt['status'] == 'unresolved')):
                print(oid, " ".join(k+"="+v for k, v in results))
                if oid in repairs:
                    print('  ', repairs[oid], sources[oid])
                if oid in outside:
                    print("  reason", outside[oid])
                for section in sorted(sections[oid]):
                    print("  replayed in", section)
                for parent in sorted(parents[oid]):
                    print("  included in", parent)
                printed += 1
    if seen != repairs.keys():
        raise ValueError('Missing recovery input')
    print('Remaining unresolved', sum(r['status']=='unresolved' for r in repairs.values()))
    print("Originally failed or pending Lean sources, one disposition per Git blob")
    for group, n in sorted(summary.items()):
        print(f"{n:5}  {group}")
    print("Section replays use the compatibility contexts in canonical/proofs/retention/README.md.")
    print("Fragment containment is not a proof. See canonical/RECOVERY.md and canonical/MODULES.md.")


def gaps(registry):
    print("Curated entries explicitly marked open, open-equivalence or partial")
    for key, row in registry.claims.items():
        if row["status"] in UNRESOLVED:
            print(f"  {registry.describe(key)}")
            print(f"    canonical/registry/THEOREMS.md#{key.lower()}")
    unselected = [name for name, record in registry.records.items()
                  if not record.get("reviewed_entries")]
    print(f"\n{len(unselected)} supplemental branch advances without selected entries.")
    for name in unselected:
        print(f"  {name}  {registry.records[name]['disposition']}")
    print("\nCorpus coverage  canonical/AUDIT.md")
    print("Custody and historical access  canonical/ORIGINS.md#recovery-limits")
    print("Evidence and interpreter limits  canonical/REPLAY.md#evidence-ledger")
    print("Counts refer to published dispositions. Additional source claims may await review.")


def trace(registry, index):
    base = REGISTRY.parent
    receipt = json.loads((base / "composition/receipt.json").read_bytes())
    routes = json.loads((base / "composition/routes.json").read_bytes())
    if index not in range(32):
        raise ValueError("case must be in 0 through 31")
    rows = receipt["cases"]
    if [r["case"] for r in rows] != list(range(32)):
        raise ValueError("unexpected case bank")
    row = rows[index]
    print(f"Case {index} from the saved receipt. Run boot.py to regenerate.")
    seen = set()
    for item in routes:
        step, path = item["step"], item["check"]
        if step in seen or not set(item["after"]) <= seen or not (base / path).is_file():
            raise ValueError("invalid composition step " + step)
        seen.add(step)
        values = ", ".join(f"{key}={row[key]}" for key in item["fields"])
        print(f"\n{step} ({item['kind']})  {values}".rstrip())
        print("  " + item["premise"])
        print("  canonical/" + path)
        print("  " + "  ".join(key + " " + registry.claims[key]["status"] for key in item["sources"]))
    twins = [r["case"] for r in rows if r["sector"] == row["sector"] and r["decoded"] != row["decoded"]]
    if not twins:
        raise ValueError("missing hidden-sign control")
    print(f"\nSame sector, different answer in case {twins[0]}.")
    print("Open any source with python3 -I canonical/tools/explore.py claim ID")


def positive_int(text):
    value = int(text)
    if value < 1:
        raise argparse.ArgumentTypeError("limit must be at least one")
    return value


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command")
    commands.add_parser("overview", help="published scope and counts by evidence status")
    search = commands.add_parser("find", help="search curated entries by text or evidence status")
    search.add_argument("terms", nargs="*")
    search.add_argument("--status", action="append", default=[])
    search.add_argument("--limit", type=positive_int, default=15)
    claim = commands.add_parser("claim", help="show one claim by ID or exact alias")
    claim.add_argument("name")
    claim.add_argument("--transitive", action="store_true")
    downstream = commands.add_parser("impact", help="follow recorded links to downstream claims")
    downstream.add_argument("name")
    downstream.add_argument("--direct", action="store_true")
    content = commands.add_parser("blob", help="find a source in the current coverage table")
    content.add_argument("prefix")
    refs = commands.add_parser("lane", help="show a pinned branch or filter names by substring")
    refs.add_argument("term", nargs="?", default="")
    commands.add_parser("gaps", help="list open entries and published review limits")
    proofs = commands.add_parser("proofs", help="compare standalone Lean failures and retries")
    proofs.add_argument("--show", choices=["declared-imports", "compatibility", "pending",
                                            "fragment", "section-replay", "retry-error", "resource-limit", "no-retry",
                                            "remaining", "original", "direct-port", "kernel-replayed",
                                            "definitions-only-replayed", "context-replay", "replay",
                                            "proof-repair", "import-replay", "native-replay", "expected-rejection"])
    proofs.add_argument("--limit", type=positive_int, default=10)
    case = commands.add_parser("trace", help="follow a saved case through the composed program")
    case.add_argument("index", type=int)
    args = parser.parse_args()

    try:
        registry = Registry()
        if args.command == "trace":
            trace(registry, args.index)
        elif args.command == "find":
            find(registry, args.terms, args.status, args.limit)
        elif args.command == "claim":
            show_claim(registry, args.name, args.transitive)
        elif args.command == "impact":
            impact(registry, args.name, args.direct)
        elif args.command == "blob":
            blob(registry, args.prefix)
        elif args.command == "lane":
            lane(registry, args.term)
        elif args.command == "proofs":
            proof_queue(args.show, args.limit)
        elif args.command == "gaps":
            gaps(registry)
        else:
            overview(registry)
    except (OSError, ValueError, KeyError) as error:
        parser.error(str(error))


if __name__ == "__main__":
    main()
