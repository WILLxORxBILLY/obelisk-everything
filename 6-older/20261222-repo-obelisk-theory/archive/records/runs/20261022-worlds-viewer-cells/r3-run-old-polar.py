import sys, importlib.util, unittest
spec = importlib.util.spec_from_file_location("obelisk.polar", sys.argv[1])
old = importlib.util.module_from_spec(spec); import obelisk; sys.modules["obelisk.polar"] = old; spec.loader.exec_module(old); obelisk.polar = old
from obelisk.geometry import Place
for p in (Place(3.0,0.0,0.3), Place(1.4,0.0,0.2), Place(2.0,0.5,0.1)):
    d = old.sector_gap_estimate([p])[0]; f = old.sector_gap_estimate([p], n_sub=400)[0]
    print("old", p, "miss %.3g" % abs(d-f))
sys.path.insert(0, "package/tests"); import test_polar
assert test_polar.polar is old
r = unittest.TextTestRunner(verbosity=1).run(unittest.defaultTestLoader.loadTestsFromName("test_polar.PolarTests.test_sector_beyond_sqrt2_converges") if hasattr(test_polar,"PolarTests") else unittest.defaultTestLoader.loadTestsFromModule(test_polar))
