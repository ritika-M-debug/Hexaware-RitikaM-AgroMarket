
def detect_duplicate_scans(scans):

    tracking = {}

    duplicates = []

    for parcel, hub in scans:

        if parcel not in tracking:

            tracking[parcel] = set()

        if hub in tracking[parcel]:

            duplicates.append((parcel, hub))

        else:

            tracking[parcel].add(hub)

    return duplicates


scans = [
    ("P101", "Coimbatore"),
    ("P102", "Chennai"),
    ("P101", "Coimbatore"),
    ("P103", "Bangalore"),
    ("P101", "Chennai")
]

print(detect_duplicate_scans(scans))
