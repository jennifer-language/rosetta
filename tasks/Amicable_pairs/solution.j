use io;

def const LIMIT as int init 20000;

# Proper divisor sums for every n below LIMIT, by a sieve.
def sums as list of int;
for (def i in 0..LIMIT) {
    $sums[] = 0;
}
for (def d in 1..LIMIT // 2 + 1) {
    def m as int init $d * 2;
    while ($m < LIMIT) {
        $sums[$m] = $sums[$m] + $d;
        $m = $m + $d;
    }
}

for (def n in 1..LIMIT) {
    def m as int init $sums[$n];
    if ($m > $n and $m < LIMIT and $sums[$m] == $n) {
        io.printf("%d|pad=5 %d|pad=5\n", $n, $m);
    }
}
