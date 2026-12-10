use io;
use strings;

# Walk the anti-diagonals d = row + col: an even d runs up (row falls), an
# odd d runs down (row rises), numbering the cells 0, 1, 2, ...
func zigzag(n as int) {
    def m as list of list of int init [];
    for (def r in 0..$n) {
        def row as list of int init [];
        for (def c in 0..$n) {
            $row[] = 0;
        }
        $m[] = $row;
    }
    def k as int init 0;
    for (def d in 0..2 * $n - 1) {
        for (def i in 0..$d + 1) {
            def row as int init $i;
            if ($d % 2 == 0) {
                $row = $d - $i;
            }
            def col as int init $d - $row;
            if ($row < $n and $col < $n) {
                $m[$row][$col] = $k;
                $k = $k + 1;
            }
        }
    }
    return $m;
}

for (def row in zigzag(5)) {
    def cells as list of string init [];
    for (def v in $row) {
        $cells[] = io.sprintf("%d|pad=2", $v);
    }
    io.printf("%s\n", strings.join($cells, " "));
}
