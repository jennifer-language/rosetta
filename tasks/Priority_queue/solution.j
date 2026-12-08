use io;
use heap;

# heap is a persistent min-heap value: push and pop return a new heap in
# O(log n); equal keys leave in the order they were pushed.
def struct Task {
    priority as int,
    name as string
};

func priorityOf(t as Task) as int {
    return $t.priority;
}

def q as heap.Heap init heap.new(priorityOf);
$q = heap.push($q, Task{priority: 3, name: "Clear drains"});
$q = heap.push($q, Task{priority: 4, name: "Feed cat"});
$q = heap.push($q, Task{priority: 5, name: "Make tea"});
$q = heap.push($q, Task{priority: 1, name: "Solve RC tasks"});
$q = heap.push($q, Task{priority: 2, name: "Tax return"});
while (heap.size($q) > 0) {
    def t as Task init heap.peek($q);
    io.printf("%d %s\n", $t.priority, $t.name);
    $q = heap.pop($q);
}
