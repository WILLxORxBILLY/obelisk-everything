exec(open('beal_symplectic.py').read().split("# ---- G00503")[0].replace('report("B02: the rank-2 maps', 'None and report("B02: the rank-2 maps').split("report(\"B02: the rank-2 maps")[0])
pos_hyp = [g for g in Sp if any(B4(x, apply(g, x)) == 1 for x in range(16))]
print("maps with some x, B(x, g x) = 1:", len(pos_hyp))
nonatt2 = {g for g in Sp if disp[g] == 2 and dist[g] != 2}
excl = [g for g in Sp if g not in set(pos_hyp)]
print("excluded:", len(excl), "identity in excluded:", ident in excl, "excluded rank-2 == non-attaining rank-2:", {g for g in excl if disp[g] == 2} == nonatt2)
