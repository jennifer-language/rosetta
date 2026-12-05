use io;

# A binary min-heap: insert and pop are O(log n). An argument is a copy, so
# both return the changed queue; pop also returns the task it took.
def struct Task {
    priority as int,
    name as string
};

def struct Queue {
    heap as list of Task
};

def struct Popped {
    task as Task,
    rest as Queue
};

func before(a as Task, b as Task) {
    return $a.priority < $b.priority;
}

func insert(q as Queue, t as Task) { # lint-disable: L205
    $q.heap[] = $t;
    def i as int init len($q.heap) - 1;
    while ($i > 0) {
        def parent as int init ($i - 1) // 2;
        if (not before($q.heap[$i], $q.heap[$parent])) {
            break;
        }
        def up as Task init $q.heap[$i];
        $q.heap[$i] = $q.heap[$parent];
        $q.heap[$parent] = $up;
        $i = $parent;
    }
    return $q;
}

func pop(q as Queue) {
    def n as int init len($q.heap);
    if ($n == 0) {
        throw Error{kind: "value", message: "pop from an empty queue"};
    }
    def top as Task init $q.heap[0];
    $q.heap[0] = $q.heap[$n - 1];
    $q.heap = $q.heap[..$n - 1];
    $n = $n - 1;
    def i as int init 0;
    while (true) {
        def least as int init $i;
        for (def c in [2 * $i + 1, 2 * $i + 2]) {
            if ($c < $n and before($q.heap[$c], $q.heap[$least])) {
                $least = $c;
            }
        }
        if ($least == $i) {
            break;
        }
        def down as Task init $q.heap[$i];
        $q.heap[$i] = $q.heap[$least];
        $q.heap[$least] = $down;
        $i = $least;
    }
    return Popped{task: $top, rest: $q};
}

def q as Queue;
$q = insert($q, Task{priority: 3, name: "Clear drains"});
$q = insert($q, Task{priority: 4, name: "Feed cat"});
$q = insert($q, Task{priority: 5, name: "Make tea"});
$q = insert($q, Task{priority: 1, name: "Solve RC tasks"});
$q = insert($q, Task{priority: 2, name: "Tax return"});
while (len($q.heap) > 0) {
    def p as Popped init pop($q);
    io.printf("%d %s\n", $p.task.priority, $p.task.name);
    $q = $p.rest;
}
