# tracker #104, W-073: extract, read-only, from the agreed copy (main) the exact Lean statement, source blob and
# last commit of each named declaration of the nine 22 October results, plus the claim-map entry and axiom reports.
# Usage: python3 -I extract.py <repo root> <ref>
import json, re, subprocess, sys
root, ref = sys.argv[1], sys.argv[2]
def git(*a): return subprocess.run(["git", "-C", root, *a], capture_output=True, text=True, check=True).stdout
ITEMS = [
 (1, "circle-segment", "CircleSegment", ["interior_share_single"]),
 (2, "lipschitz", "Lipschitz", ["interior_share_lipschitz", "interior_share_lipschitz_optimal", "interior_share_zero"]),
 (3, "rel-departure", "RelDeparture", ["interior_share_relDep"]),
 (4, "rel-departure-recovery", "RelDepartureRecovery", ["strictMonoOn_F", "injOn_F", "relDeparture_eq_of_interior_share_eq", "departure_eq_of_height_eq_of_interior_share_eq"]),
 (5, "boundary", "Boundary", ["interior_share_top", "F_tendsto_half", "interior_share_boundary"]),
 (6, "arrangement", "Arrangement", ["interior_share_pair_same_dir", "interior_share_pair_antipodal", "no_joint_share_from_singleton_shares"]),
 (7, "aperture", "Aperture", ["aperture_selfDual_iff", "selfDual_cone_rescaled", "interior_share_aperture"]),
 (8, "diminishing-returns", "DiminishingReturns", ["iotaE_mono", "iotaE_submodular", "iotaE_marginal_antitone", "iotaE_marginal_le_single", "iotaE_marginal_le_half", "iotaE_marginal_le_relDep"]),
 (9, "finite-sandwich", "FiniteSandwich", ["iotaE_finset_le_sum", "iotaE_finset_sandwich", "iotaE_finset_sandwich_nonempty"]),
]
cmap = json.loads(git("show", f"{ref}:theory/proofs/claim-map.json"))
claims = cmap.get("claims", cmap)
checks = git("ls-tree", "--name-only", f"{ref}:theory/proofs/lean/check").split()
out = {"ref": git("rev-parse", ref).strip(), "items": []}
for n, cid, mod, names in ITEMS:
    path = f"theory/proofs/lean/Obelisk/{mod}.lean"
    src = git("show", f"{ref}:{path}")
    blob = git("rev-parse", f"{ref}:{path}").strip()
    last = git("log", "-1", "--format=%h %ad %s", "--date=short", ref, "--", path).strip()
    first = git("log", "--diff-filter=A", "--format=%h %ad", "--date=short", ref, "--", path).strip().splitlines()[-1]
    decls = []
    for name in names:
        m = re.search(r"(?ms)^((?:/--.*?-/\s*)?(?:@\[[^\]]*\]\s*)?(?:theorem|lemma)\s+" + re.escape(name) + r"\b.*?):=", src)
        decls.append({"name": name, "statement": m.group(1).strip() if m else None})
    entry = [c for c in (claims if isinstance(claims, list) else []) if isinstance(c, dict) and c.get("id") == cid]
    if not entry and isinstance(claims, dict): entry = [claims.get(cid)] if claims.get(cid) else []
    reports = [c for c in checks if mod.lower() in c.lower()]
    out["items"].append({"n": n, "id": cid, "file": path, "blob": blob, "added": first, "last_change": last,
                         "decls": decls, "claim_map": entry[0] if entry else None, "axiom_reports": reports})
print(json.dumps(out, indent=1, ensure_ascii=False))
