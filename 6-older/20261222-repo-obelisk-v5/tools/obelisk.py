#!/usr/bin/env python3
"""One entry point for the repo. Standard library only.

  python3 tools/obelisk.py check            build, audit axioms, re-run the arena, compare WALL.md and locks
  python3 tools/obelisk.py check --deep     also replay the archived numerical grids (requires NumPy and SciPy)
  python3 tools/obelisk.py compass <Decl>   what a statement means: the definitions it rests on, and its axioms
  python3 tools/obelisk.py arena [n]        run the law on every host at n bins a side (default 4)
  python3 tools/obelisk.py wall             regenerate WALL.md from the compiled library and the arena certificate
  python3 tools/obelisk.py status           short snapshot for a new session
  python3 tools/obelisk.py seal-primitives  record the current hash of Obelisk/Primitives.lean (Will's sign-off only)
"""
import hashlib, json, math, os, re, subprocess, sys, tempfile
from pathlib import Path

import statements

ROOT = Path(__file__).resolve().parent.parent
ENV = dict(os.environ, PATH=str(Path.home() / ".elan" / "bin") + os.pathsep + os.environ.get("PATH", ""))
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
LOCK = ROOT / "tools" / "primitives.sha256"
LAYERS = [("Obelisk.RingWeighted", "ring weight"), ("Obelisk.UniformWeighted", "uniform weight"),
          ("Obelisk.WeightedHost", "a weighted host"), ("Obelisk.Meridional2D", "a mirror"),
          ("Obelisk.PairSpace", "a table of pairs")]
NO_LAYER = "plain definitions"
sys.path.insert(0, str(ROOT / "arena"))
REPLAYS = [
    ("the held-out pairing bands are the registered anchor midpoints and exclude the fixed and constant bands", ["arena/apex_pairing/heldout/check.py"]),
    ("the rank-two mixed return agrees with exact loaded solves on every arena host", ["arena/apex_pairing/check.py"]),
    ("pairing arrays and the finite multiport block-chain identity", ["reviews/research-frontiers/pairing_theorem_check.py"]),
    ("isolated four-pad sweeps agree while joint currents differ", ["arena/generated_setpoint/four_pad_rival.py"]),
    ("the chord identity and the registered slope controls reproduce", ["arena/generated_setpoint/chord_read.py"]),
    ("the sector-one stiffness on the two cone area conventions matches the polynomial rows", ["arena/sealed_apex/check.py"]),
    ("two-site transfer zeros: the per-cell non-real counts on every host and none on positive trees", ["arena/two_site/zeros.py", "--check"]),
    ("sector hosts: exact centre-radius stencil, both diagonal volumes, and the frozen exponent and fold verdicts including the expected failures", ["arena/sectors/check.py"]),
    ("the Bloch half-ball reading: unit Jacobian, Ginibre-sampled Hilbert-Schmidt states give the uniform-cell radial law while a uniform-r control fails, and the matrix ledger matches the cell", ["reviews/research-frontiers/bloch_half_ball.py"]),
    ("the rational passive arity threshold witness and fixed-condition weak mask reproduce", ["reviews/research-frontiers/passive_arity.py"]),
    ("equal-half native rows and signed square-face energy at n=2 through 12", ["arena/fold_memory/face_check.py"]),
    ("fixed smooth fold drives reproduce through 64 bins and match the continuum forecast", ["arena/fold_memory/smooth.py"]),
    ("exact mirror leakage ranks and corner ratios on every sealed host", ["arena/fold_memory/ranks.py"]),
    ("Bessel residue and convexity certificates reproduce", ["arena/fold_memory/residues.py", "--convex"]),
    ("exact at a stated size: the four-cell flat joint reading reproduces", ["arena/write_reset/baseline.py"]),
    ("exact at a stated size: write/reset/return reproduces across all eight hosts", ["arena/write_reset/propagation.py"]),
    ("pad coincidence is host-independent by construction and contact interruption reproduces across hosts", ["arena/write_reset/pad_intervention.py"]),
    ("blind pairing quartets reproduce on every host", ["arena/write_reset/blind.py"]),
    ("whole-band inverse tests reproduce on every host", ["arena/write_reset/band.py"]),
    ("a single receiver recovers the frozen four- and five-depth port ranks and facets", ["reviews/research-frontiers/ports.py"]),
    ("fourteen writes forecast the six-depth missing return", ["reviews/research-frontiers/missing_port.py"]),
    ("a single interference reference gives the held-out forecast in 27 preparations", ["reviews/research-frontiers/reference.py"]),
    ("the native density cap differs while all eight instantaneous reset states tie", ["reviews/research-frontiers/native_cap.py"]),
    ("the two route volumes and pairing switch reproduce", ["reviews/2026-12-04/route_check.py"]),
    ("the calibrated surface masks distinguish the fixed profiles", ["reviews/2026-12-04/aperture.py"]),
    ("a homogeneous flat profile fits the calibrated mask ratio", ["reviews/2026-12-04/aperture_rival.py"]),
    ("the calibrated flat rival matches both absolute two-mode surface rows", ["arena/shared_setpoint/absolute_pads.py"]),
    ("generated fields separate the free hosts and a backed flat host recovers both returns", ["arena/generated_setpoint/check.py"]),
    ("the ordered-table joint read recovers the pairing and the shared address triangle sets the endpoint rank", ["arena/interval_read.py"]),
    ("surface-contact balances and archived four-bin readings reproduce", ["arena/contact_balance/replay.py"]),
    ("mirror transport and the locked weighted-table witness reproduce", ["arena/mirror_controls/replay.py"]),
    ("the static four-bin energy table and its calibrated rival reproduce", ["arena/profile_energy/replay.py"]),
    ("the two surface terminals separate the fixtures under reciprocal value coupling", ["arena/shared_setpoint/terminal_ports.py"]),
    ("the shared-setpoint flat match and independent spatial detector verify", ["arena/shared_setpoint/check.py"]),
    ("two-setpoint return orders reproduce on every host", ["arena/fold_memory/setpoint_order/order.py"]),
    ("two-setpoint clock enclosures reproduce on every host", ["arena/fold_memory/setpoint_order/clock.py"]),
    ("the fitted ten-state rival reproduces the eight pooled readings", ["arena/fold_memory/setpoint_order/fitted.py"]),
]
DEEP_REPLAYS = [
    ("the two pooled graph fits are bounded at every time", ["arena/fold_memory/setpoint_order/all_time.py"]),
    ("four reads rule out two decays and a three-decay graph meets the noise floor", ["arena/fold_memory/setpoint_order/uniform_fit.py"]),
    ("connected ten-address tables pass all-time switched-contact bounds", ["arena/fold_memory/setpoint_order/switched.py"]),
    ("the frozen fold forecasts, signed heat holdouts and thermal pad controls reproduce", ["reviews/research-frontiers/fold-closeout/check.py"]),
    ("four sealed arity forecasts and the source placement controls reproduce", ["reviews/research-frontiers/arity_replay.py"]),
    ("the exterior cap certificates and both blind solver verdicts reproduce", ["reviews/research-frontiers/exterior-closeout/check.py"]),
    ("fixed aperture B transient returns and matched diagonal cuts reproduce", ["arena/fold_memory/aperture/replay.py"]),
    ("certified fixed-aperture cross-ratios at 4, 8, 16 and 32 bins", ["arena/write_reset/refinement.py"]),
    ("signed and power return ranks meet the finite Hankel bounds", ["reviews/research-frontiers/physics_hankel.py"]),
    ("unit-gain flat profiles reproduce the time-domain returns", ["arena/shared_setpoint/absolute_pads.py", "--deep"]),
    ("two wall configurations fit the dipole readings and check the monopole control", ["arena/generated_setpoint/backing.py", "--deep"]),
    ("integrals of the generated fields reproduce the three-host comparison", ["arena/generated_setpoint/replay.py"]),
    ("sealed transport reproduces the archived refinement through 256 bins", ["arena/contact_balance/refine.py", "--archive"]),
    ("the stored heat, wave and shell comparisons reproduce", ["arena/mirror_controls/replay.py", "--deep"]),
    ("two nonoverlapping pulse windows reproduce the four boundary returns", ["arena/shared_setpoint/terminal_pulses.py"]),
    ("independent quadrature reproduces the two-cell drive and readout", ["arena/shared_setpoint/replay.py"]),
    ("the sector-host exponents on both diagonal conventions and the fold residual reproduce their frozen outputs", ["arena/sectors/replay.py"]),
    ("apex exponents under contrast, contact resistance, delta contact and a fixed-value top reproduce", ["arena/sealed_apex/couplings.py", "--check"]),
]


def sh(*cmd):
    return subprocess.run(cmd, cwd=ROOT, env=ENV, capture_output=True, text=True)


ROUTE = ROOT / "reviews" / "2026-12-04" / "RouteChallenge.lean"
AXIOM_PROBE = """
open Lean Elab Command in
#eval show CommandElabM Unit from do
  for (n, _) in (← getEnv).constants.map₂.toList do
    IO.println s!"AXIOMS {n} {(← liftCoreM (Lean.collectAxioms n)).toList}"
"""


def route_challenge_axioms():
    """Audit the route challenge, which sits outside the library and its compass audit.

    A copy is compiled with each `example` given a name, so that it enters the
    environment, and every declaration of the file reports its axioms. The
    reviewed file itself is not changed. Lean only warns on `sorry`, so the exit
    code alone would accept it; the audit does not."""
    named = ROUTE.read_text(encoding="utf-8")
    count = iter(range(1, 1 << 30))
    named = re.sub(r"(?m)^example\b", lambda m: f"theorem routeChallengeExample{next(count)}", named)
    with tempfile.TemporaryDirectory() as d:
        probe = Path(d) / "RouteChallengeAxioms.lean"
        probe.write_text("import Lean\n" + named + AXIOM_PROBE, encoding="utf-8")
        r = sh("lake", "env", "lean", str(probe))
    rows = {n: set(a.split(", ")) - {""} for n, a in re.findall(r"(?m)^AXIOMS (\S+) \[(.*)\]$", r.stdout)}
    wanted = re.findall(r"(?m)^theorem\s+(\S+)", named)
    missing = [w for w in wanted if not any(k == w or k.endswith("." + w) for k in rows)]
    bad = sorted(f"{n}: {', '.join(sorted(a - ALLOWED))}" for n, a in rows.items() if a - ALLOWED)
    ok = r.returncode == 0 and bool(wanted) and not missing and not bad
    detail = "; ".join(bad + [f"no axiom report for {w}" for w in missing]) or (r.stdout + r.stderr)[-800:]
    return ok, len(wanted), detail


def compass_data(strict=True):
    """Build, then read the compiled library. With `strict`, stop if the build or the audit fails,
    so that nothing is generated from a library that did not compile."""
    r = sh("lake", "exe", "compass")
    rows = [json.loads(line) for line in r.stdout.splitlines() if line.startswith("{")]
    if strict and (r.returncode != 0 or not rows):
        sys.exit("compass failed; nothing written.\n" + (r.stdout + r.stderr)[-800:])
    return r.returncode, {d["name"]: d for d in rows}, r.stderr.strip()


def library_coverage():
    """Follow local imports from the public library, including nested law and bridge modules."""
    files = {p.relative_to(ROOT).with_suffix("").as_posix().replace("/", "."): p
             for p in (ROOT / "Obelisk").rglob("*.lean")}
    seen = set()
    pending = [ROOT / "Obelisk.lean"]
    while pending:
        for name in re.findall(r"^(?:public )?import (Obelisk\.[\w.]+)", pending.pop().read_text(), re.M):
            if name in files and name not in seen:
                seen.add(name)
                pending.append(files[name])
    # Compass is the executable that inspects the library, not part of the theory it inspects.
    return sorted(set(files) - seen - {"Obelisk.Meta.Compass"})


def certificate_matches(actual, expected):
    if isinstance(actual, float) and isinstance(expected, float):
        return math.isclose(actual, expected, abs_tol=1e-12, rel_tol=1e-12)
    if type(actual) is not type(expected):
        return False
    if isinstance(actual, dict):
        return actual.keys() == expected.keys() and all(
            certificate_matches(actual[k], expected[k]) for k in actual)
    if isinstance(actual, list):
        return len(actual) == len(expected) and all(
            certificate_matches(a, b) for a, b in zip(actual, expected))
    return actual == expected


def layer(d):
    return next((label for cls, label in LAYERS if cls in d["cone"]), NO_LAYER)


def wall_text(data, src):
    import evaluate
    cert = json.loads((ROOT / "arena" / "certs" / "transport_n4.json").read_text())["full"]
    L = ["# Wall", "", "Generated by `python3 tools/obelisk.py wall` from the compiled Lean library and "
         "`arena/certs/transport_n4.json`. Do not edit by hand; `check` fails if it is stale.", ""]
    thms = {n: d for n, d in data.items() if d["kind"] == "theorem" and n in src}
    L += [f"## Proved in Lean ({len(thms)} theorems)", "",
          "The axiom audit permits only `propext`, `Classical.choice` and `Quot.sound`. "
          "The layer column names the highest layer found in the statement's dependencies. "
          "A layer can occur in the conclusion, in an instance or in a hypothesis. "
          "Open Compass to see which role it plays.", ""]
    for mod in sorted({d["module"] for d in thms.values()}):
        L += [f"### {mod}", "", "| Theorem | Layer mentioned | Source declarations | Compiled statement SHA-256 (prefix) |", "|---|---|---:|---|"]
        for n in sorted((n for n in thms if thms[n]["module"] == mod), key=lambda n: src[n][2]):
            cone = [c for c in thms[n]["cone"] if c in src]
            L.append(f"| [`{n[8:]}`]({src[n][1]}#L{src[n][2]}) | {layer(thms[n])} | {len(cone)} | `{statements.fingerprint(thms[n])[:16]}` |")
        L.append("")
    used = {c for d in thms.values() for c in d["cone"] + d["uses"]}
    idle = sorted(n[8:] for n, s in src.items() if s[0] != "theorem" and n not in used)
    L += ["## Declarations outside the collected statement and direct proof references", "",
          ", ".join(f"`{n}`" for n in idle) or "None.", ""]
    L += ["## Arena: does the pooled reading tell the two preparations apart?", "",
          "Law: transport between linked sites, plus exchange with the mirror partner at strength g. "
          "Two preparations with equal endpoint totals; reading pools both endpoints on four bins. "
          "`tie (exact)` is checked in fractions and holds at every time for that strength; the last column "
          "is a separate exact identity covering every strength. A number is the float64 gap at time 1. "
          "Four bins a side.", "", evaluate.table(cert), ""]
    lump = cert["cone_and_the_weighted_table"]
    null = cert["two_setpoint_against_monotone_null"]
    exact_ok = lump["pair_averaged_generator_is_table"] and lump["reading_agrees"] and lump["preparations_agree"]
    L += ["**What changes when the slice is revolved?** On the matched two-sided lattice with equal "
          "half-cells, the flat slice ties and the ring-weighted cone separates the two preparations. "
          "These are exact verdicts at four and eight bins. Changing the diagonal weight alone on an ordered "
          "table also changes a tie into a separation. The control with the same half-cell convention is "
          "`OrderedTableHalfDiagonal`. See [the refinements and alternative surface volumes](OPEN.md).", "",
          "**What needs a second field?** Separation already occurs with the interface sealed. The single "
          "weighted table reproduces the generator obtained by keeping each mirror pair at equal density "
          f"({'exact' if exact_ok else 'FAILED'}). At four bins its gap is {lump['float_gap_table']:.10f}. "
          f"The finite-strength gaps are {lump['float_gap_cone_g64']:.10f} at 64 and "
          f"{lump['float_gap_cone_g4096']:.10f} at 4096. Free transport "
          f"{'preserves' if lump['equal_density_is_preserved'] else 'can break'} equal partner densities. The [sealed heat fold](arena/fold_memory/README.md) counts the independent hidden directions and tests a two-rate flat rival.", "",
          "**Shelved apex comparison.** " + null["verdict"] +
          f" The published return change was {null['difference_port_change_published']}. The formula "
          f"evaluated on the copied overlaps gives {null['difference_port_change_from_overlaps']}. "
          "The point-field example tests the ordering of the two distances. The original calculation "
          "integrates a field over two finite patches. [Original operator and procedure](candidates/two-setpoint/results.md)", "",
          "## Other readings and controls", "",
          "The [research results and replay commands](OPEN.md) give the finite-contact law, mirror and shell "
          "controls, joint table reading, static profile energies and spatial detector with their rivals. "
          "The [two surface terminals](arena/shared_setpoint/surface-terminals.md) distinguish the "
          "previously matched fixtures under reciprocal value coupling. Changing an inward profile in a "
          "homogeneous flat fixture matches both gain-independent readings using the same contact. "
          "A [homogeneous flat construction](arena/shared_setpoint/absolute-pads.md) also matches every "
          "absolute two-mode return at unit gain. With [fields generated by a surface jump]"
          "(arena/generated_setpoint/README.md), the cone returns a signal and the free plane is silent. "
          "A plane with a tilted grounded backing matches both directional readings.", "",
          "**Exact at a stated size.** The [write/reset/return comparison](arena/write_reset/README.md) "
          "reports all eight hosts at four depths and four azimuths. The two homogeneous controls match "
          "the cone’s first discrimination times but differ on the two held-out cells’ pairing preferences.", "",
          "Two synchronized pad powers recover the middle-bin pairing. The contact decides which pads are active, "
          "so the coincidence is host-independent by construction. "
          "Switching off reciprocal contact after launch lets a pad intervention measure propagation "
          "through the remaining graph. [Intervention and controls](arena/write_reset/pad-intervention.md)", "",
          "At one unwritten cell, [four blind measurements](arena/write_reset/blind.md) separate the "
          "equal-half cone from seven fixed rivals. At a second receiver, [six single-cell powers and "
          "one coherent comparison](arena/write_reset/emittance.md) test a distributed band source.", "",
          "In the [anonymous port experiment](reviews/research-frontiers/latent-ports.md), seven connected "
          "hosts identify the pair memberships at five depths and forecast an omitted equal-arm write at six. "
          "Four depths allow a complementary assignment. The null has no return.", "",
          "The [November native profile](reviews/research-frontiers/native-cap.md) assigns positive mass "
          "to a depth interval for just one coherent pairing; the instantaneous endpoint port erases the "
          "difference at reset on every host.", ""]
    L.extend(["The [three-lane closeout](reviews/research-frontiers/three-lane-closeout.md) links the "
              "finite folding theorem, the arity bounds and the exterior cap experiment to their proofs, "
              "matched controls, numerical replays and physical calibration limits.", ""])
    return "\n".join(L)


def cmd_compass(name):
    code, data, _ = compass_data(); src = statements.source_index(data)
    full = name if name.startswith("Obelisk.") else "Obelisk." + name
    if full not in data:
        choices = [n for n in src if n.endswith("." + name)]
        if len(choices) != 1:
            sys.exit("Use a qualified name: " + ", ".join(choices) if choices else f"No such declaration: {name}")
        full = choices[0]
    d = data[full]
    print(f"{full}  ({d['kind']}, {d['module']}, layer mentioned: {layer(d)})\naxioms: {', '.join(d['axioms']) or 'none'}\n")
    print(d.get("signature", full), "\n")
    if full in src and d["kind"] != "theorem":
        print(src[full][3], "\n")
    cone = [c for c in d["cone"] if c in src]
    print(f"--- {len(cone)} source declarations in the statement's dependencies ---")
    for c in sorted(cone, key=lambda c: (src[c][1], src[c][2])):
        print(f"\n# {src[c][1]}:{src[c][2]}")
        if data[c]["kind"] != "theorem" and "signature" in data[c]:
            print(data[c]["signature"])
        print(src[c][3])


def cmd_arena(n):
    import evaluate
    res = evaluate.arena(n)
    print(evaluate.table(res))
    print("\ncone and the weighted table:", res["cone_and_the_weighted_table"])
    print("two-setpoint against the null:", res["two_setpoint_against_monotone_null"]["verdict"])


def cmd_check(deep=False):
    import evaluate
    results = []
    def step(label, ok, detail=""):
        results.append(ok); print(("ok    " if ok else "FAIL  ") + label + (f"\n      {detail}" if detail and not ok else ""))
    b = sh("lake", "build")
    step("Lean builds with warnings as errors", b.returncode == 0, (b.stdout + b.stderr)[-600:])
    replay = sh("lake", "env", "leanchecker", "Obelisk")
    step("Lean's kernel rechecks compiled project declarations", replay.returncode == 0,
         (replay.stdout + replay.stderr)[-800:])
    code, data, err = compass_data(strict=False)
    bad = [n for n, d in data.items() if set(d["axioms"]) - ALLOWED]
    step(f"every one of {len(data)} constants rests only on the three standard axioms", code == 0 and not bad and data, err or str(bad[:5]))
    src = statements.source_index(data)
    missing_modules = library_coverage()
    step("the public library imports every theory module", not missing_modules, str(missing_modules))
    pin_errors = statements.check_pins(data, src)
    step("the compiled theorem statements match their independent pins", not pin_errors,
         ", ".join(pin_errors[:8]))
    auto = re.compile(r"(\._|\.eq_\d|\.injEq|\.inj$|\.sizeOf_spec|\.match_|\.proof_|\.congr_simp|\.noConfusion|\.ctorIdx|instDecidableEq|instRepr|\.rec|\.casesOn|\.recOn|\.ext(_iff)?$|\.induct|\.fun_cases|\.mk\.|\.ctorElim|\.ofNat|\.toCtorIdx)")
    field = lambda n: src.get(n.rsplit(".", 1)[0], ("",))[0] in ("class", "structure")
    unseen = sorted(n for n, d in data.items() if d["kind"] == "theorem" and n not in src
                    and not auto.search(n) and not n.endswith(".eq_def") and not field(n))
    step("every theorem in the compiled library is one the wall lists", not unseen, str(unseen[:8]))
    for n in (4, 8):
        cert = json.loads((ROOT / "arena" / "certs" / f"transport_n{n}.json").read_text())
        fresh = evaluate.arena(n)
        step(f"at {n} bins the exact host geometry, verdicts and quotient reproduce",
             evaluate.verdicts(fresh) == cert["exact"])
        step(f"at {n} bins the full transport certificate reproduces",
             certificate_matches(fresh, cert["full"]))
        errors = evaluate.float_gap_errors(fresh)
        step(f"at {n} bins the sampled gaps agree with the recorded ties and separations",
             not errors, ", ".join(errors))
        lump = fresh["cone_and_the_weighted_table"]
        step(f"at {n} bins folding preserves the generator under equal density, the read and the starts",
             all(lump[k] for k in ("pair_averaged_generator_is_table", "reading_agrees", "preparations_agree")))
        null = fresh["two_setpoint_against_monotone_null"]
        step(f"at {n} bins the pointwise distance example and the rounded-input arithmetic reproduce",
             all(null[k] for k in ("formula_reproduces_published", "null_positive_on_every_off_surface_cell",
                                    "null_zero_on_every_surface_cell")))
    route = sh("lake", "env", "lean", "reviews/2026-12-04/RouteChallenge.lean")
    step("the rational route identities hold on the ordered-table preparation", route.returncode == 0,
         (route.stdout + route.stderr)[-800:])
    route_ok, route_count, route_detail = route_challenge_axioms()
    step(f"the route challenge's {route_count} theorems and examples rest only on the three standard axioms",
         route_ok, route_detail)
    band_names = ("coherent_strip_swap", "strip_power_switch", "switch_middle", "remixed_bracket")
    step("all four band identities belong to the audited Lean bridge",
         all(data.get("Obelisk." + name, {}).get("module") == "Obelisk.Bridges.BandIdentity"
             for name in band_names))
    for label, args in REPLAYS + (DEEP_REPLAYS if deep else []):
        result = sh(sys.executable, *args)
        step(label, result.returncode == 0, (result.stdout + result.stderr)[-800:])
    wall = ROOT / "WALL.md"
    step("WALL.md matches the compiled library and certificate", bool(data) and wall.exists() and wall.read_text() == wall_text(data, src) + "\n")
    h = hashlib.sha256((ROOT / "Obelisk" / "Primitives.lean").read_bytes()).hexdigest()
    step("Obelisk/Primitives.lean matches its recorded hash", LOCK.exists() and LOCK.read_text().strip() == h, f"now {h}")
    sys.exit(0 if all(results) else 1)


def cmd_status():
    code, data, _ = compass_data(); src = statements.source_index(data)
    thms = [n for n, d in data.items() if d["kind"] == "theorem" and n in src]
    print(f"Lean: {len(thms)} theorems in {len({data[n]['module'] for n in thms})} modules; axiom audit {'clean' if code == 0 else 'FAILING'}")
    for cls, label in LAYERS + [(None, NO_LAYER)]:
        print(f"  {label}: {sum(layer(data[n]) == label for n in thms)}")
    print("Ruled out:", ", ".join(n[8:] for n in thms if data[n]["module"] == "Obelisk.Obstructions"))
    cmd_arena(4)
    open_md = ROOT / "OPEN.md"
    if open_md.exists(): print("\n" + open_md.read_text().split("\n## ")[0].strip())


if __name__ == "__main__":
    a = sys.argv[1:]
    if not a or a[0] in ("-h", "--help"): print(__doc__)
    elif a == ["check"] or a == ["check", "--deep"]: cmd_check("--deep" in a)
    elif a[0] == "compass" and len(a) == 2: cmd_compass(a[1])
    elif a[0] == "arena": cmd_arena(int(a[1]) if len(a) > 1 else 4)
    elif a[0] == "status": cmd_status()
    elif a[0] == "wall":
        code, data, err = compass_data()
        (ROOT / "WALL.md").write_text(wall_text(data, statements.source_index(data)) + "\n"); print("wrote WALL.md")
    elif a[0] == "seal-primitives":
        LOCK.write_text(hashlib.sha256((ROOT / "Obelisk" / "Primitives.lean").read_bytes()).hexdigest() + "\n"); print("sealed")
    else: sys.exit(__doc__)
