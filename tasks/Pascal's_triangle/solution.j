use io;
use strings;

# Each row starts and ends with 1; every other entry is the sum of the two
# entries above it. Zero or fewer rows print nothing.
func pascal(n as int) as list of list of int {
    def rows as list of list of int init [];
    def row as list of int init [1];
    for (def i in 0..$n) {
        $rows[] = $row;
        def next as list of int init [1];
        for (def j in 1..len($row)) {
            $next[] = $row[$j - 1] + $row[$j];
        }
        $next[] = 1;
        $row = $next;
    }
    return $rows;
}

for (def row in pascal(10)) {
    def cells as list of string init [];
    for (def v in $row) {
        $cells[] = io.sprintf("%d", $v);
    }
    io.printf("%s\n", strings.join($cells, " "));
}
