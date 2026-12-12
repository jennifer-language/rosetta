#!/usr/bin/env bash
# SPDX-License-Identifier: MIT-0
#
# Print a task's Rosetta Code section, ready to paste into the task page:
#
#   tools/wiki.sh FizzBuzz
#   tools/wiki.sh --full FizzBuzz     # the output as it is, not shortened
#
# The output is expected.txt; a task with expected.grep instead is run (a
# network task needs the network). A task that reads a stdin file shows that
# input above the output. The version is JENNIFER_VERSION, the
# release the solutions were last checked on.
#
# Long output is shortened, as the wiki's other solutions do: more than
# MAX_LINES lines keeps the first HEAD_LINES and the last TAIL_LINES with a
# "..." line between them, and a line longer than MAX_CHARS keeps its first
# HEAD_CHARS and last TAIL_CHARS characters with "..." between them.

set -euo pipefail

MAX_LINES=60 HEAD_LINES=20 TAIL_LINES=5
MAX_CHARS=200 HEAD_CHARS=100 TAIL_CHARS=40

full=0
if [ "${1:-}" = --full ]; then
    full=1
    shift
fi

cd "$(dirname "$0")/.."
t="${1:?usage: tools/wiki.sh [--full] <task directory name>}"
d="tasks/$t"
[ -f "$d/solution.j" ] || { echo "wiki.sh: no $d/solution.j" >&2; exit 1; }

printf '=={{header|Jennifer}}==\n'
printf '{{works with|Jennifer|%s}}\n' "$(cat JENNIFER_VERSION)"
printf '<syntaxhighlight lang="jennifer">\n'
cat "$d/solution.j"
printf '</syntaxhighlight>\n'
# <pre> still decodes entities: escape & and < so text shows as it is.
escape() { sed -e 's/&/\&amp;/g' -e 's/</\&lt;/g'; }
# Characters, not bytes: gawk counts runes in a UTF-8 locale.
shorten() {
    if [ "$full" = 1 ]; then
        cat
        return
    fi
    LC_ALL=C.UTF-8 gawk -v maxl="$MAX_LINES" -v headl="$HEAD_LINES" -v taill="$TAIL_LINES" \
        -v maxc="$MAX_CHARS" -v headc="$HEAD_CHARS" -v tailc="$TAIL_CHARS" '
        {
            if (length($0) > maxc) {
                $0 = substr($0, 1, headc) "..." substr($0, length($0) - tailc + 1)
            }
            line[NR] = $0
        }
        END {
            for (i = 1; i <= NR; i++) {
                if (NR > maxl && i == headl + 1) {
                    print "..."
                    i = NR - taill
                    continue
                }
                print line[i]
            }
        }'
}
if [ -f "$d/stdin" ]; then
    printf 'Input:\n<pre>\n'
    escape <"$d/stdin"
    printf '</pre>\n'
fi
printf '{{out}}\n<pre>\n'
if [ -f "$d/expected.txt" ]; then
    cat "$d/expected.txt"
else
    args=()
    if [ -f "$d/args" ]; then
        mapfile -t args <"$d/args"
    fi
    input=/dev/null
    if [ -f "$d/stdin" ]; then
        input="$d/stdin"
    fi
    (cd "$d" && "${JENNIFER:-jennifer}" run solution.j "${args[@]}") <"$input"
fi | shorten | escape
printf '</pre>\n'
