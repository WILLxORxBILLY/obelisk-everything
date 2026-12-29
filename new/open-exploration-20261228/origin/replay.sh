set -eu
: "${B:?Set B to the evaluator in ../REPLAY.md}"
lean --version
lean -DwarningAsError=true Switch.lean
lean -DwarningAsError=true Triple.lean
lean -DwarningAsError=true Frontier.lean
python3 --version
python3 -B Establish.py
python3 -B Costs.py
python3 -B Algebras.py
python3 -B ../occurrence/cases.py "$(mktemp -d)"
