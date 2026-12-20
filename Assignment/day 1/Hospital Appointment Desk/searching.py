# linear_search
def linear_search(patients, target):

    for i in range(len(patients)):

        if patients[i]["patientId"] == target:
            return i

    return -1


patients = [
    {"patientId": 101, "name": "Ravi"},
    {"patientId": 102, "name": "Priya"},
    {"patientId": 103, "name": "Arun"},
    {"patientId": 104, "name": "Kavi"}
]

print(linear_search(patients, 103))


# binary_search


def binary_search(patients, target):

    low = 0
    high = len(patients) - 1

    while low <= high:

        mid = (low + high) // 2

        if patients[mid]["patientId"] == target:
            return mid

        elif patients[mid]["patientId"] < target:
            low = mid + 1

        else:
            high = mid - 1

    return -1


patients = [
    {"patientId": 101, "name": "Ravi"},
    {"patientId": 102, "name": "Priya"},
    {"patientId": 103, "name": "Arun"},
    {"patientId": 104, "name": "Kavi"}
]

print(binary_search(patients, 103))
