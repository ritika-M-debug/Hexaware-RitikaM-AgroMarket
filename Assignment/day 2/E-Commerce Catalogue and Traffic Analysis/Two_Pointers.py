
def find_pairs(orders, target):

    left = 0

    right = len(orders) - 1

    result = []

    while left < right:

        total = orders[left] + orders[right]

        if total == target:

            result.append(
                (orders[left], orders[right])
            )

            left += 1
            right -= 1

        elif total < target:

            left += 1

        else:

            right -= 1

    return result


orders = [10, 20, 30, 40, 50, 60]

target = 70

print(find_pairs(orders, target))
