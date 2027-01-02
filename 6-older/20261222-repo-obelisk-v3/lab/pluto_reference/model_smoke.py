"""One genuine sparse observation through the frozen real construction (no history-wide claim)."""
import json
from . import simulate as sim


def main():
    fit, _, rows, _ = sim.load_inputs(sim.BASE)
    row = next(r for r in rows if r['route'] and r['route']['write'])
    s = sim.make_system(fit, 0.)
    grid = sim.make_probe_grid(); Q = grid.basis(s)
    sim.prepare(s)
    if sim.np.linalg.norm(s.mean) != 0 or not sim.probe_density(Q, s.R).max() > 0:
        raise AssertionError('phase-free mixed initial field not resolved')
    ops = sim.step(s,row,'source',set())
    frame, _, _, err = sim.read_frame(s,grid,Q,sim.header(row),ops)
    audit=s.construction_audit(require_learned_placement=True,require_apex=True)
    if not audit['valid_obelisk_run'] or ops[-1]['delta_R_fro'] <= sim.EFFECT_FLOOR:
        raise AssertionError('first real update did not pass')
    print(json.dumps(dict(source_key=row['id'],cells=s.n_cells,interior=s.n_interior,dim=s.dim,
                          delta_R=ops[-1]['delta_R_fro'],readings=frame['reading'],
                          native_density_oracle_max_error=err,valid=audit['valid_obelisk_run'])))


if __name__=='__main__': main()
