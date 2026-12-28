# tracker #107 (TC-030, W-071): add the older-encoding fixed-ray hypothesis to the Interior.lean
# theorems whose proofs used Placement.on_ray (directly or through no_migration). Run once on the
# original Interior.lean; prints every change. Signatures gain `(hR : P.OlderEncodingFixedRay)`
# right after `(P : Placement Ct Ex)`; call sites gain `hR` right after `P`.
import re, sys
path = sys.argv[1]
src = open(path, encoding="utf-8").read()
NEED = ["no_migration", "dominated_of_outerLE", "exprInterior_outerLE", "exprInterior_eq_of_outerLE",
        "outermost_place_unique", "exprInterior_outermost", "exprInterior_outermost_iInter",
        "irv_le_of_outerLE", "interior_two_routes", "interior_growth_routes", "erased_place_route",
        "two_routes", "growth_routes", "two_routes_window", "residuals_oppose_needs_mixed",
        "growth_only_no_fall", "shrink_only_no_rise"]
lines = src.split("\n")
out = []
in_sig = None
count_sig = count_call = 0
for i, line in enumerate(lines):
    m = re.match(r"^theorem (\S+)", line)
    if m:
        in_sig = m.group(1) if m.group(1) in NEED else None
    if in_sig and "(P : Placement Ct Ex)" in line:
        line = line.replace("(P : Placement Ct Ex)", "(P : Placement Ct Ex) (hR : P.OlderEncodingFixedRay)", 1)
        count_sig += 1
        print(f"sig  {in_sig}: line {i+1}")
        in_sig = None
    if not line.startswith("theorem "):
        new = re.sub(r"\b(no_migration|dominated_of_outerLE|exprInterior_outerLE|exprInterior_outermost|"
                     r"irv_le_of_outerLE|interior_two_routes|erased_place_route) P (?!hR)", r"\1 P hR ", line)
        new = re.sub(r"\b(two_routes|growth_routes) Dr hD P (?!hR)", r"\1 Dr hD P hR ", new)
        new = new.replace("P.same_content_place_eq_iff e₁", "P.same_content_place_eq_iff hR e₁")
        if new != line:
            count_call += 1
            print(f"call line {i+1}: {new.strip()}")
            line = new
    out.append(line)
open(path, "w", encoding="utf-8").write("\n".join(out))
print("signatures", count_sig, "call lines", count_call)
