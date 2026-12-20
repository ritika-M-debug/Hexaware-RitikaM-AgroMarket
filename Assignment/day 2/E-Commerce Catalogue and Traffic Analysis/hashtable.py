# Custom hash table

class HashTable:

    def __init__(self, size):
        self.size = size
        self.table = [[] for _ in range(size)]

    def insert(self, sku):

        index = sku % self.size

        self.table[index].append(sku)

    def search(self, sku):

        index = sku % self.size

        for value in self.table[index]:

            if value == sku:
                return True

        return False


# Create hash table
ht = HashTable(5)

# Insert SKUs
skus = [101, 102, 103, 104, 106]

for sku in skus:
    ht.insert(sku)

print("Hash Table:")
print(ht.table)

print("Search 106:", ht.search(106))
print("Search 110:", ht.search(110))


# built-in HashMap


sku_map = {}

skus = [101, 102, 103, 104, 106]

for sku in skus:
    sku_map[sku] = "Product " + str(sku)

print(sku_map)

print("Search 106:", 106 in sku_map)
print("Search 110:", 110 in sku_map)


# Compare lookup time for 100,000 SKUs


import time

skus = list(range(100000))

# Custom hash table
ht = HashTable(100003)

for sku in skus:
    ht.insert(sku)

start = time.perf_counter()

for _ in range(1000):
    ht.search(99999)

custom_time = time.perf_counter() - start


# Built-in dictionary
sku_map = {}

for sku in skus:
    sku_map[sku] = "Product"

start = time.perf_counter()

for _ in range(1000):
    99999 in sku_map

builtin_time = time.perf_counter() - start


print("Custom hash table:", custom_time)
print("Built-in dictionary:", builtin_time)
