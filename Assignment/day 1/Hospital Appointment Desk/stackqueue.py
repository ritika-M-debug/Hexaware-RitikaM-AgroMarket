# queue
class Queue:

    def __init__(self):
        self.items = []

    def enqueue(self, token):
        self.items.append(token)

    def dequeue(self):

        if len(self.items) == 0:
            return None

        return self.items.pop(0)

    def display(self):
        print(self.items)


queue = Queue()

queue.enqueue("Token 101")
queue.enqueue("Token 102")
queue.enqueue("Token 103")

queue.display()

print("Serving:", queue.dequeue())

queue.display()


# stack

class PatientHistory:

    def __init__(self):
        self.items = []

    def push(self, patient):
        self.items.append(patient)

    def pop(self):

        if len(self.items) == 0:
            return None

        return self.items.pop()

    def peek(self):

        if len(self.items) == 0:
            return None

        return self.items[-1]


history = PatientHistory()

history.push("Ravi")
history.push("Priya")
history.push("Arun")

print("Recently Viewed:", history.peek())

print("Back to:", history.pop())

