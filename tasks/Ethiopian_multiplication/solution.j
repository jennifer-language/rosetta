use io;

func halve(n as int) as int {
    return $n // 2;
}

func double(n as int) as int {
    return $n * 2;
}

func isEven(n as int) as bool {
    return $n % 2 == 0;
}

# Halve the left column and double the right one until the left is 1; the
# rows with an odd left number add up to the product.
func ethiopian(a as int, b as int) as int {
    def sum as int init 0;
    def left as int init $a;
    def right as int init $b;
    while ($left >= 1) {
        def mark as string init "KEPT";
        if (isEven($left)) {
            $mark = "STRUCK";
        } else {
            $sum = $sum + $right;
        }
        io.printf("%d|pad=5 %d|pad=6 %s\n", $left, $right, $mark);
        $left = halve($left);
        $right = double($right);
    }
    return $sum;
}

io.printf("17 x 34 = %d\n", ethiopian(17, 34));
