use convert;
use io;
use strings;

# Luhn: from the right, double every second digit (a two-digit result counts
# as its digit sum, i.e. minus 9); the total must be a multiple of 10.
func luhn(digits as string) as bool {
    def sum as int;
    def chars as list of string init strings.chars($digits);
    def n as int init len($chars);
    for (def i in 0..$n) {
        def d as int init convert.toInt($chars[$n - 1 - $i]);
        if ($i % 2 == 1) {
            $d = $d * 2;
            if ($d > 9) {
                $d = $d - 9;
            }
        }
        $sum = $sum + $d;
    }
    return $sum % 10 == 0;
}

for (def number in ["49927398716", "49927398717", "1234567812345678", "1234567812345670"]) {
    io.printf("%s|pad=16|align=left %v\n", $number, luhn($number));
}
