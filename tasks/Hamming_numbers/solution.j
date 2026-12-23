use decimal;
use io;
use lists;
use math;
use stats;

# Dijkstra's merge of the three multiples; exact while the values fit in an
# int (below 2^63).
func hamming(n as int) as list of int {
    def h as list of int init [1];
    def i2 as int;
    def i3 as int;
    def i5 as int;
    while (len($h) < $n) {
        def x2 as int init $h[$i2] * 2;
        def x3 as int init $h[$i3] * 3;
        def x5 as int init $h[$i5] * 5;
        def next as int init stats.min([$x2, $x3, $x5]);
        $h[] = $next;
        if ($next == $x2) {
            $i2 = $i2 + 1;
        }
        if ($next == $x3) {
            $i3 = $i3 + 1;
        }
        if ($next == $x5) {
            $i5 = $i5 + 1;
        }
    }
    return $h;
}

# The n-th one without the n-1 before it: 2^i 3^j 5^k in log2 space. Count
# the exponent triples up to a bound, bracket the n-th between two bounds, sort
# the few in between and build the exact value from its exponents.
def struct Triple {
    i as int,
    j as int,
    k as int,
    lg as float
};

def const LB3 as float init math.log2(3.0);
def const LB5 as float init math.log2(5.0);

func countUpTo(bound as float) as int {
    def count as int;
    def k as int;
    while ($k * LB5 <= $bound) {
        def j as int;
        while ($k * LB5 + $j * LB3 <= $bound) {
            $count = $count + math.floor($bound - $k * LB5 - $j * LB3) + 1;
            $j = $j + 1;
        }
        $k = $k + 1;
    }
    return $count;
}

func lgOf(t as Triple) as float {
    return $t.lg;
}

func nthHamming(n as int) as decimal.Decimal {
    # n is about (log2 h)^3 / (6 log2 3 log2 5)
    def hi as float init math.cbrt(6.0 * LB3 * LB5 * $n) + 1.0;
    while (countUpTo($hi) < $n) {
        $hi = $hi + 1.0;
    }
    def lo as float init $hi - 1.0;
    while (countUpTo($lo) >= $n) {
        $lo = $lo - 1.0;
    }

    def band as list of Triple;
    def k as int;
    while ($k * LB5 <= $hi) {
        def j as int;
        while ($k * LB5 + $j * LB3 <= $hi) {
            def rest as float init $k * LB5 + $j * LB3;
            def i as int init math.floor($hi - $rest);
            while ($i >= 0 and $i + $rest > $lo) {
                $band[] = Triple{i: $i, j: $j, k: $k, lg: $i + $rest};
                $i = $i - 1;
            }
            $j = $j + 1;
        }
        $k = $k + 1;
    }
    def t as Triple init lists.sortBy($band, lgOf)[$n - countUpTo($lo) - 1];
    def twosThrees as decimal.Decimal init decimal.mul(decimal.pow(2, $t.i), decimal.pow(3, $t.j));
    return decimal.mul($twosThrees, decimal.pow(5, $t.k));
}

def first as list of int init hamming(1691);
io.printf("%a|sep=\" \"|open=\"\"|close=\"\"\n", $first[0..20]);
io.printf("%d\n", $first[1690]);
io.printf("%v\n", nthHamming(1000000));
