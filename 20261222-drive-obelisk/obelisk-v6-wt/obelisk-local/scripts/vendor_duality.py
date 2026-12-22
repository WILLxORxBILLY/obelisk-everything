"""Offline generation from specific reviewed sources. Never read any caller-selected program."""

from pathlib import Path
from obelisk_local.snapshot import extensions

dest = Path(__file__).resolve().parents[1] / "src/obelisk_local/_native/duality"
dest.mkdir(exist_ok=True)
with extensions() as z:

    def read(path):
        return z.read(path + ".py").decode()

    def save(name, text):
        (dest / (name + ".py")).write_text(text.rstrip() + "\n")

    save("__init__", '"""Vendored pure kernels. See scripts/vendor_duality.py for original paths."""')
    save("switch", read("gravity-complexity/switch").split("def check_formulas")[0])
    save("fold", read("obelisk-native/solver/fold").split("if __name__")[0])
    save(
        "records",
        read("obelisk-native/records").split("if __name__")[0].replace("from solver.fold", "from .fold"),
    )
    save(
        "repair",
        read("obelisk-native/repair")
        .split("def check()")[0]
        .replace("from records", "from .records")
        .replace("from switch", "from .switch"),
    )
    act = "def act(" + read("gravity-cells/backend").split("def act(")[1].split("def words(")[0]
    emit = (
        read("gravity-cells/emit")
        .split("def write(")[0]
        .replace("import backend", act)
        .replace("backend.act(", "act(")
    )
    save(
        "phase",
        emit
        + "def compare("
        + read("gravity-complexity/compare").split("def compare(")[1].split("def main(")[0],
    )
    save("packets", read("gravity-complexity/records").split("def main(")[0])
    for name in ("witness-frontier/compiler", "witness-observation/observe", "witness-scalar/scalar"):
        save(name.split("/")[1], read(name))
