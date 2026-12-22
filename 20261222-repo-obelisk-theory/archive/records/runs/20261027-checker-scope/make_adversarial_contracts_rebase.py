# tracker #41 (recheck R1): rebases the three #37 adversarial contracts onto the current contract by carrying over
# only the #37 edit. The edit is found as the tc020CarrierRefresh keys where the #37 file differs from the contract the
# #37 files were made from (the current-edition contract at 0ddb202, unchanged since #37), and the check below asserts
# that no other block differs there. Each output is the current contract with just those tc020 keys replaced.
# Usage: python3 -I make_adversarial_contracts_rebase.py <repo root> <suffix>   (writes next to this file)
import copy, json, subprocess, sys
from pathlib import Path
root = Path(sys.argv[1]); suffix = sys.argv[2]; here = Path(__file__).resolve().parent
prev = root / "records/runs/20261026-research-contract"
base = json.loads(subprocess.run(["git", "show", "0ddb202:.github/scripts/research_contract.current-edition.json"],
                                 cwd=root, capture_output=True, text=True, check=True).stdout)
current = json.loads((root / ".github/scripts/research_contract.current-edition.json").read_text(encoding="utf-8"))
for name in ["adversarial-empty-replacement.json", "adversarial-heading-alias.json", "adversarial-unpinned-alias.json"]:
    adv = json.loads((prev / name).read_text(encoding="utf-8"))
    assert [k for k in adv if adv[k] != base.get(k)] == ["tc020CarrierRefresh"], name
    keys = [k for k in adv["tc020CarrierRefresh"] if adv["tc020CarrierRefresh"][k] != base["tc020CarrierRefresh"].get(k)]
    out = copy.deepcopy(current)
    for k in keys:
        out["tc020CarrierRefresh"][k] = adv["tc020CarrierRefresh"][k]
    target = here / name.replace(".json", suffix + ".json")
    target.write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print("wrote", target.name, "| tc020 keys carried over:", keys,
          "| blocks differing from the current contract:", [k for k in out if out[k] != current[k]])
