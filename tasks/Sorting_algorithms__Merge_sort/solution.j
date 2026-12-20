use io;

# Split in halves, sort each, then merge by always taking the smaller head;
# taking from the left on a tie keeps the sort stable.
func mergeSort(xsArg as list of int) as list of int {
    if (len($xsArg) <= 1) {
        return $xsArg;
    }
    def mid as int init len($xsArg) // 2;
    def left as list of int init mergeSort($xsArg[..$mid]);
    def right as list of int init mergeSort($xsArg[$mid..]);
    def out as list of int init [];
    def i as int init 0;
    def j as int init 0;
    while ($i < len($left) and $j < len($right)) {
        if ($left[$i] <= $right[$j]) {
            $out[] = $left[$i];
            $i = $i + 1;
        } else {
            $out[] = $right[$j];
            $j = $j + 1;
        }
    }
    while ($i < len($left)) {
        $out[] = $left[$i];
        $i = $i + 1;
    }
    while ($j < len($right)) {
        $out[] = $right[$j];
        $j = $j + 1;
    }
    return $out;
}

def xs as list of int init [8, 3, -2, 9, 0, 3, 15, -7, 1, 4];
io.printf("before: %v\n", $xs);
io.printf("after:  %v\n", mergeSort($xs));
