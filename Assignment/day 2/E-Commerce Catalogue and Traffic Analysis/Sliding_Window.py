
def busiest_window(requests, k):

    if len(requests) < k or k <= 0:
        return None

    # Calculate first window
    window_sum = sum(requests[:k])

    max_sum = window_sum

    start_index = 0

    # Slide the window
    for i in range(k, len(requests)):

        window_sum = (
            window_sum
            - requests[i - k]
            + requests[i]
        )

        if window_sum > max_sum:

            max_sum = window_sum

            start_index = i - k + 1

    return (
        max_sum,
        requests[start_index:start_index + k],
        start_index
    )


requests = [
    100, 120, 150, 200,
    180, 160, 140, 130
]

result = busiest_window(requests, 3)

print("Maximum requests:", result[0])
print("Busiest window:", result[1])
print("Starting hour:", result[2])
