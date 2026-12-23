use io;
use lists;
use strings;

# Descending length, then case-insensitive ascending; lists.sortWith puts a
# first where the comparator returns a negative number.
func compare(a as string, b as string) {
    if (len($a) != len($b)) {
        return len($b) - len($a);
    }
    def la as string init strings.lower($a);
    def lb as string init strings.lower($b);
    if ($la < $lb) {
        return -1;
    }
    if ($la > $lb) {
        return 1;
    }
    return 0;
}

def words as list of string init strings.split("here are Some sample strings to be sorted", " ");
io.printf("%a\n", lists.sortWith($words, compare));
