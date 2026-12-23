use io;
use lists;
use math;

def struct Item {
    name as string,
    weight as int,
    value as int
};

def const LIMIT as int init 400;

def const ITEMS as list of Item init [
    Item{name: "map", weight: 9, value: 150},
    Item{name: "compass", weight: 13, value: 35},
    Item{name: "water", weight: 153, value: 200},
    Item{name: "sandwich", weight: 50, value: 160},
    Item{name: "glucose", weight: 15, value: 60},
    Item{name: "tin", weight: 68, value: 45},
    Item{name: "banana", weight: 27, value: 60},
    Item{name: "apple", weight: 39, value: 40},
    Item{name: "cheese", weight: 23, value: 30},
    Item{name: "beer", weight: 52, value: 10},
    Item{name: "suntan cream", weight: 11, value: 70},
    Item{name: "camera", weight: 32, value: 30},
    Item{name: "T-shirt", weight: 24, value: 15},
    Item{name: "trousers", weight: 48, value: 10},
    Item{name: "umbrella", weight: 73, value: 40},
    Item{name: "waterproof trousers", weight: 42, value: 70},
    Item{name: "waterproof overclothes", weight: 43, value: 75},
    Item{name: "note-case", weight: 22, value: 80},
    Item{name: "sunglasses", weight: 7, value: 20},
    Item{name: "towel", weight: 18, value: 12},
    Item{name: "socks", weight: 4, value: 50},
    Item{name: "book", weight: 30, value: 10}
];

# best[i][w]: the highest value from the first i items within weight w.
func table(items as list of Item, limit as int) {
    def best as list of list of int init [lists.replicate([0], $limit + 1)];
    for (def it in $items) {
        def prev as list of int init $best[len($best) - 1];
        def row as list of int init $prev;
        # An item heavier than the limit fits nowhere: its range is empty
        # (a range whose start is past its end throws).
        for (def w in math.min($it.weight, $limit + 1)..$limit + 1) {
            def with as int init $prev[$w - $it.weight] + $it.value;
            if ($with > $row[$w]) {
                $row[$w] = $with;
            }
        }
        $best[] = $row;
    }
    return $best;
}

# Walk back from the last item: an item is packed where taking it changed
# the best value.
func choose(items as list of Item, limit as int) {
    def best as list of list of int init table($items, $limit);
    def packed as list of Item init [];
    def w as int init $limit;
    for (def i as int init len($items); $i > 0; $i = $i - 1) {
        if ($best[$i][$w] != $best[$i - 1][$w]) {
            def it as Item init $items[$i - 1];
            $packed[] = $it;
            $w = $w - $it.weight;
        }
    }
    return lists.reverse($packed);
}

def bag as list of Item init choose(ITEMS, LIMIT);
def totalWeight as int;
def totalValue as int;
for (def item in $bag) {
    io.printf("%s|pad=22|align=left %d|pad=3 %d|pad=4\n", $item.name, $item.weight, $item.value);
    $totalWeight = $totalWeight + $item.weight;
    $totalValue = $totalValue + $item.value;
}
io.printf("%s|pad=22|align=left %d|pad=3 %d|pad=4\n", "total", $totalWeight, $totalValue);
