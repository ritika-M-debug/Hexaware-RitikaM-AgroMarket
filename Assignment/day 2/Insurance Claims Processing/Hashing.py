
def detect_duplicates(claims):

    seen = set()

    duplicates = []

    for policy, date in claims:

        # Normalize policy number
        policy = policy.strip().lower()

        date = date.strip()

        # Create a unique key
        key = (policy, date)

        if key in seen:

            duplicates.append(key)

        else:

            seen.add(key)

    return duplicates


claims = [
    ("POL123", "2026-12-01"),
    ("pol123", "2026-12-01"),
    ("POL456", "2026-12-02"),
    (" POL123 ", "2026-12-01")
]

print(detect_duplicates(claims))
