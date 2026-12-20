# duplicate 

def detect_double_booking(appointments):

    booked_slots = set()
    duplicates = []

    for appointment in appointments:

        key = (
            appointment["patientId"],
            appointment["slot"]
        )

        if key in booked_slots:
            duplicates.append(appointment)

        else:
            booked_slots.add(key)

    return duplicates


appointments = [
    {"patientId": 101, "slot": "10:00 AM"},
    {"patientId": 102, "slot": "10:00 AM"},
    {"patientId": 101, "slot": "10:00 AM"},
    {"patientId": 103, "slot": "11:00 AM"}
]

print(detect_double_booking(appointments))
