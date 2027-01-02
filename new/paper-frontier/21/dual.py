"""Pass each learned geometric clause to a second SAT implementation."""
from pathlib import Path
import sys,runpy
sys.path.insert(0,str(Path(__file__).resolve().parent))
import planes
from pysat.solvers import Solver
class Compare:
    def __init__(self,name):
        self.main=Solver(name=name)
        self.check=Solver(name='minisat22')
        self.calls=0
    def add_clause(self,row):
        self.calls+=1
        self.check.add_clause(list(row))
        return self.main.add_clause(row)
    def solve(self):
        ok=self.main.solve()
        if not ok:
            assert not self.check.solve()
            print("MiniSat confirmed UNSAT on",self.calls,"submitted clauses.")
        return ok
    def __getattr__(self,key):
        return getattr(self.main,key)
planes.Solver=Compare
runpy.run_path("axis40.py",run_name="__main__")
