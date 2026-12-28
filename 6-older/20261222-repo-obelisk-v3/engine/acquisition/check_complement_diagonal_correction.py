"""Outcome-motivated, predeclared correction using only saved transcripts."""
import argparse
import hashlib
import json
from pathlib import Path

import numpy as np

import mechanical_learning_bench as core


def corrected_matrix(upper, observed):
    matrix = np.array(upper, dtype=float, copy=True)
    for i in range(len(matrix)):
        matrix[i, i] = observed[i, i]
    return matrix


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('run', type=Path)
    args = parser.parse_args()
    out = args.run/'diagonal-correction-v1'
    out.mkdir(exist_ok=False)
    here = Path(__file__).parent
    sources = [Path(__file__), here/'specs/complement-diagonal-correction-v1.md', here/'mechanical_learning_bench.py']
    intent = json.loads((args.run/'intent.json').read_text())
    (out/'intent.json').write_text(json.dumps(dict(scope='post-v1 development follow-up; no new queries',
        source_run=str(args.run), ids=intent['ids'],
        hashes={str(p):hashlib.sha256(p.read_bytes()).hexdigest() for p in sources}),indent=2)+'\n')
    records = []
    for packing in intent['ids']:
        row = json.loads((args.run/(str(packing)+'.json')).read_text())
        if row['status'] != 'eligible':
            continue
        evaluator = json.loads((args.run/(str(packing)+'-truth-evaluator-only.json')).read_text())
        truth, groups = np.array(evaluator['matrix']), evaluator['groups']
        result = row['methods']['complement-maxdiag']
        points = {}
        for budget, snapshot in result['snapshots'].items():
            observed = {(r['i'],r['j']):r['y'] for r in result['transcript'][:snapshot['reads']]}
            point = corrected_matrix(snapshot['matrix'], observed)
            eig = np.linalg.eigvalsh(point)
            valid = bool(eig[0] >= -1e-9 and eig[-1] <= .9+1e-9)
            interpolation = max(abs(point[i,j]-y) for (i,j),y in observed.items())
            if interpolation > 1e-9:
                raise AssertionError('acquired entries no longer interpolate')
            score = core.score(point if valid else None, truth, groups, observed)
            off = np.triu_indices(len(truth),1)
            points[budget] = dict(matrix=point.tolist(), reads=snapshot['reads'],
                spectral_valid=valid, eigen_min=float(eig[0]), eigen_max=float(eig[-1]),
                max_measured_entry_error=float(interpolation),
                mean_h_error_bits=float(np.mean([g['h_error_bits'] for g in score['groups']])) if valid else None,
                signed_rmse=float(np.sqrt(np.mean((point[off]-truth[off])**2))),
                summary=score['summary'])
        (out/(str(packing)+'.json')).write_text(json.dumps(dict(packing=packing,snapshots=points),indent=2)+'\n')
        records.append(points)
    summary = {}
    for budget in ('48','96','192','300'):
        points = [r[budget] for r in records]
        valid = [p for p in points if p['spectral_valid']]
        summary[budget] = dict(packings=len(points), invalid=len(points)-len(valid),
            all_loss=float(np.mean([p['summary']['all']['loss'] for p in points])),
            unmeasured_loss=float(np.mean([p['summary']['unmeasured']['loss'] for p in points])),
            mean_h_error_bits=float(np.mean([p['mean_h_error_bits'] for p in valid])) if valid else None,
            max_measured_entry_error=max(p['max_measured_entry_error'] for p in points),
            min_eigenvalue=min(p['eigen_min'] for p in points),
            mean_actual_reads=float(np.mean([p['reads'] for p in points])))
    (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n')
    print(json.dumps(summary,indent=2))


if __name__ == '__main__':
    main()
