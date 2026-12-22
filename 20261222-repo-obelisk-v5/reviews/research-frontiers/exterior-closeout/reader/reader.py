import argparse
from pathlib import Path

import numpy as np
from gram import PAIRS, overlap

ROOT = Path(__file__).resolve().parent
GAIN = 1e-4
ERROR = 1e-6
SELECT = np.eye(6)[2]
def chip_integrals(name):
    samples = np.loadtxt(ROOT / (name + '.csv'), delimiter=',')
    selected = samples[samples[:, 0] >= 1/512]
    assert len(selected) == 17 and selected[-1,0] == .25
    return np.diff(selected[:,0]), np.diff(selected[:,1:], axis=0)

def gram_matrix():
    masses=np.array([float(overlap(p,p)) for p in PAIRS])
    return np.array([[float(overlap(p,q)) for q in PAIRS] for p in PAIRS]) / np.sqrt(np.outer(masses,masses))

def fit():
    durations, integrals = chip_integrals('calibration')
    length=durations.sum()
    design=integrals.T / np.sqrt(durations)
    weighted,_,rank,singular=np.linalg.lstsq(design,GAIN*length*SELECT,rcond=None)
    assert rank == 6
    levels=weighted/np.sqrt(durations)
    times=np.r_[1/512,1/512+np.cumsum(durations)]
    np.savetxt(ROOT/'reference.csv',np.c_[times[:-1],times[1:],levels],delimiter=',',
               header='start,end,reference_amplitude',comments='',fmt='%.17g')
    energy=np.dot(durations,levels**2)
    print('energy:',energy,'mean offset per power:',energy/(2*length),'peak amplitude:',max(abs(levels)))
    print('singular values:',singular)
    return levels

def score(levels, name, gram):
    durations,integrals=chip_integrals(name)
    effective=levels@integrals/(durations.sum()*GAIN)
    inv=np.linalg.inv(gram)
    max_coeff=np.sqrt(inv[2,2])
    mismatch=effective-SELECT
    model_error=np.sqrt(mismatch@inv@mismatch)
    # Clipping to the physically possible interval is nonexpansive.
    total_coefficient_error = model_error + ERROR/GAIN
    mass_error=2*max_coeff*total_coefficient_error/972
    # Exact maximum noiseless quadratic-form discrepancy over the native sphere.
    chol=np.linalg.cholesky(gram)
    target=np.linalg.solve(chol,SELECT)
    predicted=np.linalg.solve(chol,effective)
    discrepancy=np.outer(predicted,predicted)-np.outer(target,target)
    noiseless=max(abs(np.linalg.eigvalsh(discrepancy)))/972
    # The held-out same-endpoint pair: pure 13 and its reflection.
    d=np.array([0,-1,1,1,-1,0]); p=np.eye(6)[1]; q=p-2*(p@gram@d)/(d@gram@d)*d
    gap=abs((effective@q)**2-(effective@p)**2)/972
    print(name,'effective coefficients',np.array2string(effective, precision=6))
    print('max coeff',max_coeff,'model-error',model_error,'noiseless cap supremum',noiseless,
          'noise-inclusive cap error bound',mass_error,'reflected-pair predicted gap',gap)

if __name__=='__main__':
    parser=argparse.ArgumentParser()
    parser.add_argument('--fit',action='store_true')
    parser.add_argument('grids',nargs='*')
    args=parser.parse_args()
    levels = fit() if args.fit else np.loadtxt(ROOT/'reference.csv',delimiter=',',skiprows=1)[:,2]
    gram=gram_matrix()
    for name in args.grids: score(levels,name,gram)
