"""The theory track's law, as this folder uses it. Agent-written 2026-11-09 after Billy's ruling of about 14:22 CST:
the theory session is the authority, and this folder is reconciled to it.

The persuadability law is LAW-AS-NETWORK.md section 8 in the order of section 8.6 (his message of 14:13): close on
fatigue and relax toward the baseline first, then open on present excitation. The constants are the theory track's own
two displayed settings (py/test_endogenous_pi.py); they are not fitted, and where they sit is his to rule or for data.
The theory code's default order is the earlier one, kept there only so an earlier check reproduces; every call from this
folder names the order.
"""
THEORY = "/Users/wrm/Developer/billy/notes/model-update-20261109/py"

# From about 16:06 CST the theory code's default excitation is the product form (Billy's order of 15:56). PI_LAWS
# does not name a form, so it is the law as the theory code now has it. RECORD_PI_LAWS is the law as it stood from
# 14:13 to 15:56 (additive excitation), which is what run_part1_canon.py and run_part2_canon.py ran on at about 14:30.
PI_LAWS = {
    "slow": dict(pi0=0.3, alpha=3.0, gamma=0.05, lam=0.05, kappa_pi=0.1, order="close_then_open"),
    "fast": dict(pi0=0.3, alpha=3.0, gamma=0.2, lam=0.2, kappa_pi=0.1, order="close_then_open"),
}

RECORD_PI_LAWS = {name: dict(law, excitation="additive") for name, law in PI_LAWS.items()}
