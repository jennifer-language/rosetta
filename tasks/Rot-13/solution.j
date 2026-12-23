use convert;
use io;
use strings;

# Rotate each ASCII letter 13 places within its case; anything else passes
# through unchanged.
func rot13(s as string) as string {
    def out as string init "";
    for (def ch in strings.chars($s)) {
        def c as int init convert.toCodepoint($ch);
        if ($c >= 65 and $c <= 90) {
            $c = 65 + ($c - 65 + 13) % 26;
        } elseif ($c >= 97 and $c <= 122) {
            $c = 97 + ($c - 97 + 13) % 26;
        }
        $out = $out + convert.fromCodepoint($c);
    }
    return $out;
}

def text as string init "Why did the chicken cross the road? Gb trg gb gur bgure fvqr!";
io.printf("%s\n", rot13($text));
io.printf("%s\n", rot13(rot13($text)));
