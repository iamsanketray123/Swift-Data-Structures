final class LinkedHashSet<Element: Hashable> {
    private final class Node {
        var value: Element?
        weak var prev: Node?
        var next: Node?
        
        init(_ value: Element? = nil) {
            self.value = value
        }
    }
    
    private let head = Node() // Dummy head
    private let tail = Node() // Dummy tail
    private var map = [Element: Node]()
    
    init() {
        head.next = tail
        tail.prev = head
    }
    
    var count: Int { map.count }
    var isEmpty: Bool { map.isEmpty }
    var first: Element? { head.next?.value }
    var last: Element? { tail.prev?.value }
    
    func contains(_ value: Element) -> Bool {
        return map[value] != nil
    }
    
    /// Inserts at the end if not already present. Returns true if inserted. — O(1)
    @discardableResult
    func insert(_ value: Element) -> Bool {
        guard map[value] == nil else { return false }
        let node = Node(value)
        appendNode(node)
        map[value] = node
        return true
    }
    
    /// Removes the element in O(1). Returns true if it existed.
    @discardableResult
    func remove(_ value: Element) -> Bool {
        guard let node = map.removeValue(forKey: value) else { return false }
        unlink(node)
        return true
    }
    
    /// Removes and returns the oldest element (like Python's popitem(last=False)). — O(1)
    @discardableResult
    func removeFirst() -> Element? {
        guard let firstValue = first else { return nil }
        remove(firstValue)
        return firstValue
    }
    
    /// Moves an existing element to the end (like Python's move_to_end). — O(1)
    func moveToEnd(_ value: Element) {
        guard let node = map[value] else { return }
        unlink(node)
        appendNode(node)
    }
    
    // MARK: - Private DLL Helpers
    
    private func appendNode(_ node: Node) {
        let prev = tail.prev
        prev?.next = node
        node.prev = prev
        node.next = tail
        tail.prev = node
    }
    
    private func unlink(_ node: Node) {
        node.prev?.next = node.next
        node.next?.prev = node.prev
        node.prev = nil
        node.next = nil
    }
}
