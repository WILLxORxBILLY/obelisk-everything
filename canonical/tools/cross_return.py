"""Compose Core LXXIV examples with equation (1) of the G11 source."""
from pathlib import Path
import runpy

import sympy as S


def determinant_ratio(gamma, blocks):
    # GAUSSIAN.md uses the cyclic signs AB, BC, CA, then transposes.
    coupling = S.zeros(6)
    for a, b in zip(blocks, blocks[1:] + blocks[:1]):
        for i in a:
            for j in b:
                coupling[i, j] = coupling[j, i] = gamma[i, j]
    n = S.eye(6) - coupling**2 / 2
    assert n.is_positive_definite
    for k in blocks:
        i, j = [b for b in blocks if b != k]
        defect = -gamma.extract(i, k) * gamma.extract(k, j)
        assert 2 * n.extract(i, j) == defect
    return S.prod(n.extract(b, b).det() for b in blocks) / n.det()


def main():
    data = runpy.run_path(str(Path(__file__).resolve().parents[1] /
                               'concordance' / 'core74-cross-return.py'))
    ratio = determinant_ratio(data['G'], data['blocks'])
    assert ratio == S.Rational(125, 81)**2
    assert determinant_ratio(data['G2'], data['blocks']) == 1
    print('exp(4 GM₂) by equation (1):', ratio, 'paired: 1')


if __name__ == '__main__':
    main()
