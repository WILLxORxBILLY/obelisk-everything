"""Check the two positive returns in Spectrum.obl and their signed projections."""
import importlib.util
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("common", HERE / "../../six/native/replay.py")
common = importlib.util.module_from_spec(spec)
spec.loader.exec_module(common)
common.HERE = HERE


def main():
    args = common.parser().parse_args()
    with TemporaryDirectory() as tmp:
        run = common.Replay(args, tmp)
        v = run.native("Spectrum")
        common.check(v["signed"] == [0, 1]*3, "signed rows")
        common.check(v["endX"] == v["endY"] == [1]*6, "third meaning")
        common.check(v["qA"] == v["qP"] == v["qS"], "XY returns")
        common.check(v["qB"] == v["qQ"] == v["qT"], "YX returns")
        print("Both words at depth one return at depths three and four.")
        data = (HERE/"SpectrumRows.lean").read_bytes()
        print(f"{common.sha(data)}  SpectrumRows.lean")
        run.lean("SpectrumRows", data, "SpectrumRows")
    print("PASS")


if __name__ == "__main__":
    main()
