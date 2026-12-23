use io;
use time;

def now as time.Time init time.now();
io.printf("%s\n", time.format($now, "%Y-%m-%d"));

# %d pads the day to two digits; |pad=0 leaves it bare for the long form.
io.printf("%s\n", time.format($now, "%A, %B %d|pad=0, %Y"));
