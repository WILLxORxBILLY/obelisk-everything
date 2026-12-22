for c in drift editors wars oldrev hidbots waves; do
  python3 harness.py C_$c none -3.0 400 15 500 gen=G comp=$c
done
