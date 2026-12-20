
def highest_average(parcels, k):

    if k <= 0 or len(parcels) < k:
        return None

    window_sum = sum(parcels[:k])

    max_sum = window_sum

    start = 0

    for i in range(k, len(parcels)):

        window_sum = (
            window_sum
            - parcels[i - k]
            + parcels[i]
        )

        if window_sum > max_sum:

            max_sum = window_sum

            start = i - k + 1

    average = max_sum / k

    return average, parcels[start:start + k]


parcels = [20, 30, 40, 50, 60, 70, 80, 90]

result = highest_average(parcels, 4)

print("Highest average:", result[0])

print("Four-hour window:", result[1])
