
class Node:

    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


class BST:

    def __init__(self):
        self.root = None

    def insert(self, value):

        if self.root is None:
            self.root = Node(value)
            return

        current = self.root

        while True:

            if value < current.value:

                if current.left is None:
                    current.left = Node(value)
                    return

                current = current.left

            elif value > current.value:

                if current.right is None:
                    current.right = Node(value)
                    return

                current = current.right

            else:
                return

    def search(self, value):

        current = self.root

        while current:

            if current.value == value:
                return True

            elif value < current.value:
                current = current.left

            else:
                current = current.right

        return False

    def height(self, node):

        if node is None:
            return -1

        left_height = self.height(node.left)

        right_height = self.height(node.right)

        return 1 + max(left_height, right_height)


hubs = [50, 30, 70, 20, 40, 60, 80]

tree = BST()

for hub in hubs:
    tree.insert(hub)

print("Search 40:", tree.search(40))

print("Search 100:", tree.search(100))

print("Tree height:", tree.height(tree.root))
