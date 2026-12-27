use io;
use lists;

# The hash-table approach is the built-in lists.unique: O(n) for scalars,
# and the first occurrence of each value stays where it was.
io.printf("%a\n", lists.unique([1, 2, 3, 2, 3, 4, 1, 5]));
io.printf("%a\n", lists.unique(["b", "a", "c", "a", "b", "d"]));

# The sorting approach: sort, then keep a value only when it differs from
# the one before. The result comes out sorted.
func uniqueSorted(xs as list of int) as list of int {
    def out as list of int;
    for (def x in lists.sort($xs)) {
        if (len($out) == 0 or $x != lists.last($out)) {
            $out[] = $x;
        }
    }
    return $out;
}

io.printf("%a\n", uniqueSorted([1, 2, 3, 2, 3, 4, 1, 5]));
