"""Check the five historical fixtures against their recovered declarations."""
import pathlib
import shutil
import subprocess
import tempfile


def main():
    here = pathlib.Path(__file__).resolve().parent
    root = here.parents[3]
    with tempfile.TemporaryDirectory() as tmp:
        # Extract only the tracked project files needed for this Lean library.
        target = pathlib.Path(tmp)
        common = ['lean-toolchain', 'lakefile.toml', 'Obelisk.lean',
                  'Obelisk/Geometry.lean', 'Obelisk/Primitives.lean']
        for name in common:
            source = subprocess.check_output(
                ['git', 'show', '66b2204:'+name], cwd=root)
            dest = target/name
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(source)
        for path in (here/'fixture').glob('*.lean'):
            shutil.copyfile(path, target/'Obelisk'/path.name)
        subprocess.run(['lake', 'build', 'Obelisk'], cwd=target, check=True)
        cases = sorted(here.glob('T[1-5]_*.lean'))
        if len(cases) != 5:
            raise ValueError('Expected all five historical review fixtures')
        for path in cases:
            shutil.copyfile(path, target/path.name)
            subprocess.run(['lake', 'env', 'lean', path.name], cwd=target, check=True)
            print('Compiled', path.name)


if __name__ == '__main__':
    main()
