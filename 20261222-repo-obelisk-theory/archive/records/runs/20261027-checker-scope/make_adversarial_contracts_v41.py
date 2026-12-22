# tracker #41: the #37 adversarial contracts rebased onto the current contract. Each #37 file is the pre-#41
# contract with one adversarial edit; the current contract adds only the checkedDocuments block. This writes, next to
# this file, each #37 file plus that block, after checking that the #37 file and the current contract agree on every
# other key except the ones the adversarial edit touched (so the edit, and only it, is carried over).
# Usage: python3 -I make_adversarial_contracts_v41.py <repo root> [suffix, default -v41]
# (2026-10-27 follow-up: run again with suffix -head after the TC-022 refresh and the 109 re-pin; the -v41 files are kept.)
import json, sys
from pathlib import Path
root = Path(sys.argv[1]); suffix = sys.argv[2] if len(sys.argv) > 2 else '-v41'; here = Path(__file__).resolve().parent
prev = root / "records/runs/20261026-research-contract"
current = json.loads((root / ".github/scripts/research_contract.current-edition.json").read_text(encoding="utf-8"))
for name in ["adversarial-empty-replacement.json", "adversarial-heading-alias.json", "adversarial-unpinned-alias.json"]:
    adv = json.loads((prev / name).read_text(encoding="utf-8"))
    assert "checkedDocuments" not in adv
    differing = [k for k in adv if adv[k] != current.get(k)]
    assert differing == ["tc020CarrierRefresh"], (name, differing)   # the edit lives in this block only
    out = dict(adv, **{k: current[k] for k in current if k not in adv})
    target = here / name.replace(".json", suffix + ".json")
    target.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print("wrote", target.name, "| keys differing from the current contract:", [k for k in out if out[k] != current[k]])
