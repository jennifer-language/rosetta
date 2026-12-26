use io;

# The task's pseudocode: grow a sorted prefix, moving each new element left
# past the larger ones before it.
func insertionSort(a as list of int) as list of int { # lint-disable: L205
    # A range whose start is past its end throws: an empty list is sorted.
    if (len($a) < 2) {
        return $a;
    }
    for (def i in 1..len($a)) {
        def value as int init $a[$i];
        def j as int init $i - 1;
        while ($j >= 0 and $a[$j] > $value) {
            $a[$j + 1] = $a[$j];
            $j = $j - 1;
        }
        $a[$j + 1] = $value;
    }
    return $a;
}

def xs as list of int init [65, 2, -31, 0, 99, 2, 83, 782, 1];
io.printf("%a\n", $xs);
$xs = insertionSort($xs);
io.printf("%a\n", $xs);
