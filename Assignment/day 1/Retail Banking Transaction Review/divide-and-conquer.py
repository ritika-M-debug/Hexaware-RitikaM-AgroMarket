# divide-and-conquer 

def find_min_max(arr):

    if len(arr) == 1:
        return arr[0], arr[0]

    if len(arr) == 2:

        return min(arr), max(arr)

    mid = len(arr) // 2

    left_min, left_max = find_min_max(arr[:mid])

    right_min, right_max = find_min_max(arr[mid:])

    minimum = min(left_min, right_min)

    maximum = max(left_max, right_max)

    return minimum, maximum


amounts = [500, 200, 900, 100, 700, 300]

minimum, maximum = find_min_max(amounts)

print("Minimum:", minimum)
print("Maximum:", maximum)



# brute_force
def brute_force(arr):

    minimum = arr[0]
    maximum = arr[0]

    for num in arr:

        if num < minimum:
            minimum = num

        if num > maximum:
            maximum = num

    return minimum, maximum


amounts = [500, 200, 900, 100, 700, 300]

print(brute_force(amounts))
