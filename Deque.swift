final class Deque<T> {
    private final class Node {
        var value: T
        var next: Node?
        weak var prev: Node?

        init(_ value: T) {
            self.value = value
        }
    }

    private(set) var count: Int = 0
    private var head: Node?
    private var tail: Node?

    var isEmpty: Bool { count == 0 }

    func pushFront(_ value: T) {
        let newNode = Node(value)
        if let head = head {
            newNode.next = head
            head.prev = newNode
        } else {
            tail = newNode
        }
        head = newNode
        count += 1
    }

    func pushBack(_ value: T) {
        let newNode = Node(value)
        if let tail = tail {
            newNode.prev = tail
            tail.next = newNode
        } else {
            head = newNode
        }
        tail = newNode
        count += 1
    }

    func popFront() -> T? {
        guard let head = head else { return nil }
        self.head = head.next
        head.next?.prev = nil
        if self.head == nil {
            tail = nil
        }
        count -= 1
        return head.value
    }

    func popBack() -> T? {
        guard let tail = tail else { return nil }
        self.tail = tail.prev
        tail.prev?.next = nil
        if self.tail == nil {
            head = nil
        }
        count -= 1
        return tail.value
    }

    func peekFront() -> T? { head?.value }
    func peekBack() -> T? { tail?.value }
}
