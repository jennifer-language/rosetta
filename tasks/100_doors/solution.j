use io;
use lists;

def open as list of bool init lists.replicate([false], 101);
for (def pass in 1..101) {
    for (def door as int init $pass; $door <= 100; $door = $door + $pass) {
        $open[$door] = not $open[$door];
    }
}
def result as list of int;
for (def door in 1..101) {
    if ($open[$door]) {
        $result[] = $door;
    }
}
io.printf("open: %a\n", $result);
