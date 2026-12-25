use io;

# Sweep the list, swapping neighbours out of order; after each sweep the
# largest remaining element is in place, so the next sweep stops before it.
# A sweep without a swap means the list is sorted. The $end > 0 test keeps
# 0..$end from running backwards (an error) on an empty list.
func bubbleSort(a as list of int) as list of int { # lint-disable: L205
    def end as int init len($a) - 1;
    def swapped as bool init true;
    while ($swapped and $end > 0) {
        $swapped = false;
        for (def i in 0..$end) {
            if ($a[$i] > $a[$i + 1]) {
                def t as int init $a[$i];
                $a[$i] = $a[$i + 1];
                $a[$i + 1] = $t;
                $swapped = true;
            }
        }
        $end = $end - 1;
    }
    return $a;
}

def xs as list of int init [65, 2, -31, 0, 99, 2, 83, 782, 1];
io.printf("%a\n", $xs);
$xs = bubbleSort($xs);
io.printf("%a\n", $xs);
