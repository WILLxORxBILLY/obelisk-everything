set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
python3 -c 'import flint,numpy,sys; print(sys.version.split()[0],flint.__version__,numpy.__version__)'
lean --version
python3 -B Certificates.py > "$tmp/certificates.log"
cmp "$tmp/certificates.log" certificates.log
for pair in 'proof.sh proof.log' 'predictive/replay.sh predictive/replay.log' 'prime/replay.sh prime/replay.log' 'native.sh native.log'; do
    set -- $pair
    sh "$1" > "$tmp/current"
    cmp "$tmp/current" "$2"
    printf '%s passed\n' "$1"
done
