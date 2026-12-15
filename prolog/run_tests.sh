#!/bin/sh
# Runs every Prolog file with SWI-Prolog and saves what swipl prints in
# test_output/.
# Usage:  ./run_tests.sh
# Another swipl can be given with:  SWIPL=/path/to/swipl ./run_tests.sh

cd "$(dirname "$0")" || exit 1
SWIPL=${SWIPL:-swipl}
OUT=test_output

if ! command -v "$SWIPL" > /dev/null; then
    echo "swipl not found, install SWI-Prolog first"
    exit 1
fi

mkdir -p "$OUT"
rm -f "$OUT"/*.txt
status=0

# say prints a line and also keeps it in test_output/summary.txt
say() {
    echo "$1"
    echo "$1" >> "$OUT/summary.txt"
}

say "$("$SWIPL" --version)"

say "Loading the source files"
for f in 0*.pl; do
    messages=$("$SWIPL" -q -g halt "$f" < /dev/null 2>&1)
    if [ -z "$messages" ]; then
        say "  $f loaded, no error and no warning"
    else
        say "  $f DID NOT LOAD CLEANLY"
        say "$messages"
        status=1
    fi
done

say "Running the tests"
total_pass=0
total_fail=0
for f in tests/test_*.pl; do
    name=$(basename "$f" .pl)
    "$SWIPL" -q -g halt "$f" < /dev/null > "$OUT/$name.txt" 2>&1
    pass=$(grep -c '^PASS' "$OUT/$name.txt")
    fail=$(grep -c '^FAIL' "$OUT/$name.txt")
    say "  $name: $pass passed, $fail failed"
    if grep -q -e 'Warning:' -e 'ERROR:' "$OUT/$name.txt"; then
        say "  $name PRINTED A WARNING OR AN ERROR"
        status=1
    fi
    total_pass=$((total_pass + pass))
    total_fail=$((total_fail + fail))
done
if [ "$total_fail" -ne 0 ]; then
    status=1
fi

say "Running the traces of slides 35 and 42"
for f in tests/trace_*.pl; do
    name=$(basename "$f" .pl)
    "$SWIPL" -q -g halt "$f" < /dev/null > "$OUT/$name.txt" 2>&1
    say "  $name: $(grep -c 'Call:' "$OUT/$name.txt") Call lines, $(grep -c 'Exit:' "$OUT/$name.txt") Exit lines"
done

# the folder name is cut from the error messages, to keep the file names short
say "Running the slide code that does not work as written"
for f in errors/*.pl; do
    name=$(basename "$f" .pl)
    "$SWIPL" -q -g halt "$f" < /dev/null 2>&1 | sed "s|$(pwd -P)/||" > "$OUT/error_$name.txt"
    say "  $f: output saved"
done

say "Total: $total_pass passed, $total_fail failed"
exit $status
