# binary search

def binary_search(arr, target):

    low = 0
    high = len(arr) - 1

    comparisons = 0

    while low <= high:

        mid = (low + high) // 2

        comparisons += 1

        if arr[mid] == target:
            return mid, comparisons

        elif arr[mid] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1, comparisons


arr = list(range(1, 100001))

index, count = binary_search(arr, 50000)

print("Index:", index)
print("Comparisons:", count)
