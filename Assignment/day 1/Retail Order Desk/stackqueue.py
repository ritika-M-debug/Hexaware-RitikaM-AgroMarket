class stackqueue:

        # Stack
    def __init__(self):
        self.stack=[]
        self.queue=[]

    def stpush(self, item):
        self.stack.append(item)

    def stpop(self):
        if not self.stack:
            return None

        return self.stack.pop()

    def stpeek(self):
        if not self.stack:
            return None

        return self.stack[-1]


    # Queue

    def enqueue(self,item):
        self.queue.append(item)

    def dequeue(self):
        return self.queue.pop(0)

    def qepeek(self):
        if not self.queue:
            return None

        return self.queue[0]


stack=stackqueue()
stack.stpush("Edit 1")
stack.stpush("Edit 2")
stack.stpush("Edit 3")

print(stack.stpop())

queue = stackqueue()

queue.enqueue("Order A")
queue.enqueue("Order B")
queue.enqueue("Order C")

print(queue.dequeue())


# built-in 

from collections import deque

# Stack
stack = []

stack.append("Edit 1")
stack.append("Edit 2")
stack.pop()

# Queue
queue = deque()

queue.append("Order A")
queue.append("Order B")
queue.popleft()