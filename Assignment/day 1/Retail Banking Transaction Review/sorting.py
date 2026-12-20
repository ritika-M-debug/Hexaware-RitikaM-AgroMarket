# insertion_sort
def insertion_sort(transactions):

    for i in range(1, len(transactions)):

        key = transactions[i]
        j = i - 1

        while j >= 0 and transactions[j]["date"] > key["date"]:

            transactions[j + 1] = transactions[j]
            j -= 1

        transactions[j + 1] = key

    return transactions


transactions = [
    {"id": 1, "date": 3},
    {"id": 2, "date": 1},
    {"id": 3, "date": 2}
]

print(insertion_sort(transactions))


# merge sort
def merge_sort_transactions(arr):

    if len(arr) <= 1:
        return arr

    mid = len(arr) // 2

    left = merge_sort_transactions(arr[:mid])
    right = merge_sort_transactions(arr[mid:])

    result = []

    i = j = 0

    while i < len(left) and j < len(right):

        if left[i]["date"] <= right[j]["date"]:
            result.append(left[i])
            i += 1

        else:
            result.append(right[j])
            j += 1

    result.extend(left[i:])
    result.extend(right[j:])

    return result


transactions = [
    {"id": 1, "date": 3},
    {"id": 2, "date": 1},
    {"id": 3, "date": 2}
]

print(merge_sort_transactions(transactions))
