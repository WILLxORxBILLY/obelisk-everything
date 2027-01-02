"""Rebuild the December V6 transport and optional higher boundary proofs."""
import argparse
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile

BASE = Path(__file__).resolve().parents[1]
PORTS = {
    'PortTransport': 'transport_bracket transport_trans star_flat triangle_sq square_trace',
    'CycleHolonomy': 'odd_cycle even_cycle',
    'TransportScale': 'triangle_sq_mu square_scale_moves',
}
HIGHER = {
    'FormBoundary': 'interface_iff rank_one_psd',
    'ExcitationJoin': 'bracket_agree cross_agree resultant_crossRatio commutator_trichotomy',
    'ConeBoundaryGroup': 'toQ_hom q8_factor cone_q8_hom reflections_are_words',
    'QuaternionFourClass': 'om_cocycle not_coboundary abelian_blind',
    'QuaternionBoundaries': 'slant_om slant_pairings',
    'BoundaryTwoCategory': ('simples_invertible fusion_assoc nonabelian associator '
                            'boundary_two_category beta_from_field swap_extends theories_differ'),
    'ComparisonTheorem': 'comparisonH4 spanned_by_three only_blind forced_twist forced_zero boundary_two_category',
    'PortNotions': 'class_is_bracket shared_is_bracket class_iff_shared complex_is_bracket complex_iff_shared',
    'ConeField': 'weyl_integrable flat_gauge joins_integrable',
    'ConeFieldTranspose': 'graded_joins_integrable transpose_swaps_halves',
    'ConeSign': 'quaternion_lift w2_tangent w2_irreducible central_fermion doubled_boson',
    'OneFormSandwich': 'chi_lagrangians quadratic_lagrangians cycle_preserves_chi_not_q s3_relations',
    'QuaternionDomainWall': 'slant_unique sp_cob sp_om',
    'QuaternionFieldAnomaly': 'w2_dies beta_symbols sym_pairing symbol_class_nonzero',
    'NappeSpinLift': 'omega_sq omega_conjugates_tangent liftMap_hom liftMap_injective conjugation_matches_nappe',
    'YetterDrinfeldR4': 'braiding_is_B C_braid C_equivariant double_braiding double_braiding_trivial_iff',
    'SwapConeBoundaries': 'free_partition_total swap_cone_boundaries_witness',
}


def git(*args):
    return subprocess.check_output(['git', *args], cwd=BASE)


def check(out, higher, mathlib):
    pin = json.loads((BASE/'registry/sources.json').read_bytes())['anchors']['B20']
    prefix = pin['commit'] + ':' + pin['path'].split('ObeliskV6/Bridges/')[0]
    paths = [out]
    if mathlib:
        if git('-C', str(mathlib), 'rev-parse', 'HEAD').strip() != b'fc4f59e577feb1a4956671bc04ac18aaaf8cd842':
            raise ValueError('Unexpected Mathlib revision')
        paths += [mathlib/'.lake/build/lib/lean', *sorted((mathlib/'.lake/packages').glob('*/.lake/build/lib/lean'))]
    env = dict(os.environ, LEAN_PATH=os.pathsep.join(map(str, paths)))
    if '4.36.0' not in subprocess.check_output(['lean', '--version'], cwd=out, text=True):
        raise ValueError('Use Lean 4.36.0')

    def lean(*args):
        result = subprocess.run(['lean', '-j1', '-s65536', '--trust=0', *args], env=env, cwd=out,
                                stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if result.returncode or 'sorryAx' in result.stdout or 'declaration uses' in result.stdout:
            raise ValueError(result.stdout)
        return result.stdout

    built = set()

    def visit(module):
        if module in built:
            return
        if not re.fullmatch(r'Obelisk(?:V6)?(?:\.\w+)+', module):
            raise ValueError('Unexpected local import ' + module)
        path = Path(module.replace('.', '/') + '.lean')
        data = git('cat-file', 'blob', prefix + path.as_posix())
        for dep in re.findall(r'^import ([\w.]+)', data.decode(), re.M):
            if dep.split('.')[0] not in {'Lean', 'Std', 'Init'}:
                visit(dep)
        (out/path).parent.mkdir(exist_ok=True, parents=True)
        (out/path).write_bytes(data)
        lean('-o', path.with_suffix('.olean'), path)
        built.add(module)

    targets = PORTS | (HIGHER if higher else {})
    for name, names in targets.items():
        module = 'ObeliskV6.Bridges.' + name
        visit(module)
        queries = [module+'.'+n for n in names.split()]
        text = f'import {module}\n' + ''.join(f'#print axioms {q}\n' for q in queries)
        (out/'Report.lean').write_text(text)
        log = lean('-DwarningAsError=true', 'Report.lean')
        for q in queries:
            match = re.search(re.escape("'" + q + "' ") +
                              r'(?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)', log)
            if not match or (match[1] and set(match[1].split(', ')) - {'propext', 'Quot.sound', 'Classical.choice'}):
                raise ValueError(log)
        print(log, end='', flush=True)
    if higher:
        anchors = json.loads((BASE/'registry/sources.json').read_bytes())['anchors']
        program = git('cat-file', 'blob', anchors['G76']['blob'])
        for module in re.findall(r'^import ([\w.]+)', program.decode(), re.M):
            visit(module)
        (out/'Geometry.lean').write_bytes(program)
        log = lean('-DwarningAsError=true', 'Geometry.lean')
        if len(re.findall(r"^'.*?' (?:depends on axioms|does not depend on any axioms)", log, re.M)) != 35:
            raise ValueError(log)
        print(log, end='')
    for name in ['MarkedTriangle'] + (['RealPort'] if mathlib else []):
        path = name + '.lean'
        (out/path).write_bytes((BASE/'fixture'/path).read_bytes())
        print(lean('-DwarningAsError=true', path), end='')
    print('PASS', len(built), 'V6 modules and', sum(len(x.split()) for x in targets.values()) + (35 if higher else 0), 'reports')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--higher', action='store_true')
    parser.add_argument('--mathlib', type=Path, help='built mathlib4 checkout for the explicit real specialization')
    args = parser.parse_args()
    with tempfile.TemporaryDirectory() as tmp:
        check(Path(tmp), args.higher, args.mathlib.resolve() if args.mathlib else None)
