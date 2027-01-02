use io;
use time;

# time.weekday is ISO 8601: Monday = 1, Sunday = 7. time.parse refuses an
# impossible date rather than rolling it over.
def const SUNDAY as int init 7;

for (def year in 2008..2122) {
    def christmas as time.Time init time.parse("{$year}-12-25", "%Y-%m-%d");
    if (time.weekday($christmas) == SUNDAY) {
        io.printf("%d\n", $year);
    }
}
