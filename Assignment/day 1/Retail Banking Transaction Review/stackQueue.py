# queue
class Queue:

    def __init__(self):
        self.items = []

    def enqueue(self, transaction):
        self.items.append(transaction)

    def dequeue(self):

        if len(self.items) == 0:
            return None

        return self.items.pop(0)


queue = Queue()

queue.enqueue("Transaction 101")
queue.enqueue("Transaction 102")
queue.enqueue("Transaction 103")

print(queue.dequeue())
print(queue.dequeue())


# stack


class Stack:

    def __init__(self):
        self.items = []

    def push(self, adjustment):
        self.items.append(adjustment)

    def pop(self):

        if len(self.items) == 0:
            return None

        return self.items.pop()


stack = Stack()

stack.push("Adjustment 100")
stack.push("Adjustment 200")
stack.push("Adjustment 300")

print("Reverse:", stack.pop())
