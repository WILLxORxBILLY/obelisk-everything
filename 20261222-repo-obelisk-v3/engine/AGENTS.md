# Engine Rules

- `engine/` holds reusable, tested reference implementations shared across all `lab/` experiments.
- Pure-stdlib modules (`canon_geom/`, `quantum/`) MUST run on system `python3` (Python 3.9+) with zero external packages.
- Numerical modules (`constraint_field/`, `learned_map/`, `acquisition/`) use NumPy/SciPy and run under the local lab venv when available.
- `hilbert_viewer/` holds the 3D Hilbert-space replay template (`[R-028]`) and ES modules tested via `node --test`.
- Never place raw experiment data, scratch dumps, or files > 2 MB inside `engine/`.
- Lab code builds Obelisk arms only through `coherent_bridge/obelisk_system.ObeliskSystem`. If an experiment needs something the class lacks, add it to the class (with tests), not to the lab folder.
