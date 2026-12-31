use io;
use strings;

def const ALPHABET as string init "abcdefghijklmnopqrstuvwxyz";

# A pangram has every letter of the English alphabet, in either case.
func isPangram(sentence as string) as bool {
    def lower as string init strings.lower($sentence);
    for (def letter in strings.chars(ALPHABET)) {
        if (not strings.contains($lower, $letter)) {
            return false;
        }
    }
    return true;
}

def sentences as list of string init [
    "The quick brown fox jumps over the lazy dog",
    "The quick brown fox jumped over the lazy dog",
    "Pack my box with five dozen liquor jugs.",
    ""
];
for (def s in $sentences) {
    io.printf("%v: \"%s\"\n", isPangram($s), $s);
}
