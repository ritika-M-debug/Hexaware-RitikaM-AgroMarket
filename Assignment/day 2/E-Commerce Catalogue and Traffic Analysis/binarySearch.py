
class Node:
    def __init__(self, value):
        self.value = value
        self.left = None
        self.right = None


class BST:

    def __init__(self):
        self.root = None

    # Insert a value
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

    # Search a value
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

    # Inorder: Left, Root, Right
    def inorder(self, node):

        if node:
            self.inorder(node.left)
            print(node.value, end=" ")
            self.inorder(node.right)

    # Preorder: Root, Left, Right
    def preorder(self, node):

        if node:
            print(node.value, end=" ")
            self.preorder(node.left)
            self.preorder(node.right)

    # Postorder: Left, Right, Root
    def postorder(self, node):

        if node:
            self.postorder(node.left)
            self.postorder(node.right)
            print(node.value, end=" ")


# Main program

categories = [
    50, 30, 70, 20, 40,
    60, 80, 10, 25, 35,
    45, 55, 65, 75, 90
]

tree = BST()

for category in categories:
    tree.insert(category)

print("Inorder:")
tree.inorder(tree.root)

print("\nPreorder:")
tree.preorder(tree.root)

print("\nPostorder:")
tree.postorder(tree.root)

print("\nSearch 40:", tree.search(40))
print("Search 100:", tree.search(100))
