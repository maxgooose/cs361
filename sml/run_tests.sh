#!/bin/sh
# Runs every SML file with SML/NJ and saves what the REPL prints in
# test_output/.
# Usage:  ./run_tests.sh
# Another sml can be given with:  SML=/path/to/sml ./run_tests.sh

cd "$(dirname "$0")" || exit 1
SML=${SML:-sml}
OUT=test_output

if ! command -v "$SML" > /dev/null; then
    echo "sml not found, install SML/NJ first"
    exit 1
fi

mkdir -p "$OUT"
rm -f "$OUT"/*.txt
status=0

echo "Loading the source files (inferred types)"
for f in 0*.sml; do
    name=$(basename "$f" .sml)
    if "$SML" "$f" < /dev/null > "$OUT/load_$name.txt" 2>&1; then
        echo "  $f loaded"
    else
        echo "  $f DID NOT LOAD"
        status=1
    fi
done

echo "Running the tests"
total_pass=0
total_fail=0
for f in tests/test_*.sml; do
    name=$(basename "$f" .sml)
    if ! "$SML" "$f" < /dev/null > "$OUT/$name.txt" 2>&1; then
        echo "  $f STOPPED WITH AN ERROR"
        status=1
    fi
    pass=$(grep -c '^PASS' "$OUT/$name.txt")
    fail=$(grep -c '^FAIL' "$OUT/$name.txt")
    echo "  $name: $pass passed, $fail failed"
    total_pass=$((total_pass + pass))
    total_fail=$((total_fail + fail))
done
if [ "$total_fail" -ne 0 ]; then
    status=1
fi

echo "Running the slide lines that SML must reject"
for f in errors/*.sml; do
    name=$(basename "$f" .sml)
    "$SML" "$f" < /dev/null > "$OUT/error_$name.txt" 2>&1
    if grep -q 'Error:' "$OUT/error_$name.txt"; then
        echo "  $f rejected"
    else
        echo "  $f WAS NOT REJECTED"
        status=1
    fi
done

echo "Total: $total_pass passed, $total_fail failed"
exit $status
