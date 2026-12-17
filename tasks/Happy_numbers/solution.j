use io;
use maps;

func digitSquareSum(nArg as int) as int {
    def sum as int;
    def rest as int init $nArg;
    while ($rest > 0) {
        def d as int init $rest % 10;
        $sum = $sum + $d * $d;
        $rest = $rest // 10;
    }
    return $sum;
}

# A set is a map of K to bool: stop at 1 or at the first number seen twice.
func isHappy(nArg as int) as bool {
    def seen as map of int to bool;
    def x as int init $nArg;
    while ($x != 1 and not maps.has($seen, $x)) {
        $seen[$x] = true;
        $x = digitSquareSum($x);
    }
    return $x == 1;
}

def happy as list of int;
def n as int init 1;
while (len($happy) < 8) {
    if (isHappy($n)) {
        $happy[] = $n;
    }
    $n = $n + 1;
}
io.printf("%a|sep=\" \"|open=\"\"|close=\"\"\n", $happy);
