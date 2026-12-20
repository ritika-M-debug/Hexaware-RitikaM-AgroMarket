# selection_sort
def selection_sort(appointments):

    n = len(appointments)

    for i in range(n):

        min_index = i

        for j in range(i + 1, n):

            if (
                appointments[j]["urgency"],
                appointments[j]["arrival"]
            ) < (
                appointments[min_index]["urgency"],
                appointments[min_index]["arrival"]
            ):

                min_index = j

        appointments[i], appointments[min_index] = (
            appointments[min_index],
            appointments[i]
        )

    return appointments


appointments = [
    {"name": "Ravi", "urgency": 2, "arrival": 10},
    {"name": "Priya", "urgency": 1, "arrival": 9},
    {"name": "Arun", "urgency": 2, "arrival": 8},
    {"name": "Kavi", "urgency": 3, "arrival": 7}
]

print(selection_sort(appointments))



# quick_sort
def quick_sort(arr):

    if len(arr) <= 1:
        return arr

    pivot = arr[-1]

    left = []
    right = []

    for item in arr[:-1]:

        if (
            item["urgency"],
            item["arrival"]
        ) <= (
            pivot["urgency"],
            pivot["arrival"]
        ):

            left.append(item)

        else:
            right.append(item)

    return (
        quick_sort(left)
        + [pivot]
        + quick_sort(right)
    )


appointments = [
    {"name": "Ravi", "urgency": 2, "arrival": 10},
    {"name": "Priya", "urgency": 1, "arrival": 9},
    {"name": "Arun", "urgency": 2, "arrival": 8},
    {"name": "Kavi", "urgency": 3, "arrival": 7}
]

print(quick_sort(appointments))
