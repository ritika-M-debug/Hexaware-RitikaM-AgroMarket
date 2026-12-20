from bisect import bisect_right

def max_appointment_value(appointments):

    appointments.sort(key=lambda x: x[1])

    n = len(appointments)

    ends = [a[1] for a in appointments]

    dp = [0] * (n + 1)

    for i in range(1, n + 1):

        start, end, value = appointments[i - 1]

        previous = bisect_right(
            ends,
            start,
            0,
            i - 1
        )

        include = value + dp[previous]

        exclude = dp[i - 1]

        dp[i] = max(include, exclude)

    return dp[n]


appointments = [
    (9, 11, 100),
    (9, 10, 50),
    (10, 11, 50),
    (11, 12, 50)
]

print(max_appointment_value(appointments))