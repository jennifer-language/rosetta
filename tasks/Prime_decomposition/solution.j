use io;
use strings;

# Trial division: take out 2, then every odd divisor up to the square root
# of what is left; a remainder above 1 is the last prime factor.
func factors(n as int) as list of int {
    def out as list of int init [];
    def rest as int init $n;
    while ($rest % 2 == 0) {
        $out[] = 2;
        $rest = $rest // 2;
    }
    def d as int init 3;
    while ($d * $d <= $rest) {
        while ($rest % $d == 0) {
            $out[] = $d;
            $rest = $rest // $d;
        }
        $d = $d + 2;
    }
    if ($rest > 1) {
        $out[] = $rest;
    }
    return $out;
}

for (def n in [12, 360, 1001, 2147483647, 600851475143, 9007199254740993]) {
    def parts as list of string init [];
    for (def f in factors($n)) {
        $parts[] = io.sprintf("%d", $f);
    }
    io.printf("%d = %s\n", $n, strings.join($parts, " x "));
}
