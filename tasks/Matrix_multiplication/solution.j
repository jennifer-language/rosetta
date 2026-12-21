use io;
use linalg;

# linalg.matmul takes int or float elements and returns floats; trim=true
# prints 9.0 as 9.
def a as list of list of int init [[1, 2], [3, 4], [5, 6], [7, 8]];
def b as list of list of int init [[1, 2, 3], [4, 5, 6]];
for (def row in linalg.matmul($a, $b)) {
    io.printf("%a|trim=true\n", $row);
}

# A product whose inner dimensions differ is an error, not a guess.
try {
    linalg.matmul($b, $b);
} catch (e) {
    io.printf("%s\n", $e.message);
}
