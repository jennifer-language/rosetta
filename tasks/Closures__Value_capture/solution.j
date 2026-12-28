use io;

# A func literal captures a copy of the variables it reads, taken when the
# literal is evaluated, so each function keeps the $i of its own turn.
def squares as list of func() as int init [];
for (def i in 0..10) {
    $squares[] = func() as int {
        return $i * $i;
    };
}

for (def k in 0..len($squares) - 1) {
    io.printf("%d: %d\n", $k, $squares[$k]());
}
