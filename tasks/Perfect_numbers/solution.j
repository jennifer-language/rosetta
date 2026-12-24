use io;

# n is perfect when its proper divisors sum to n. Divisors come in pairs
# d and n // d, so trial division stops at the square root.
func isPerfect(n as int) as bool {
    if ($n < 2) {
        return false;
    }
    def sum as int init 1;
    def d as int init 2;
    while ($d * $d <= $n) {
        if ($n % $d == 0) {
            $sum = $sum + $d;
            if ($d * $d != $n) {
                $sum = $sum + $n // $d;
            }
        }
        $d = $d + 1;
    }
    return $sum == $n;
}

for (def n in 1..10001) {
    if (isPerfect($n)) {
        io.printf("%d\n", $n);
    }
}
