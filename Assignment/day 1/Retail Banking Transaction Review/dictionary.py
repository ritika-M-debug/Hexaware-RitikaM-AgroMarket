# duplicate using dictionary

from datetime import datetime

def detect_duplicates(transactions):

    groups = {}
    duplicates = []

    for transaction in transactions:

        key = (
            transaction["account"],
            transaction["amount"],
            transaction["merchant"]
        )

        timestamp = transaction["time"]

        if key not in groups:
            groups[key] = []

        for previous_time in groups[key]:

            difference = abs(
                (timestamp - previous_time).total_seconds()
            )

            if difference <= 60:
                duplicates.append(transaction)
                break

        groups[key].append(timestamp)

    return duplicates


transactions = [
    {
        "account": 101,
        "amount": 500,
        "merchant": "Amazon",
        "time": datetime(2026, 12, 19, 10, 0, 0)
    },
    {
        "account": 101,
        "amount": 500,
        "merchant": "Amazon",
        "time": datetime(2026, 12, 19, 10, 0, 40)
    },
    {
        "account": 102,
        "amount": 500,
        "merchant": "Amazon",
        "time": datetime(2026, 12, 19, 10, 0, 20)
    }
]

print(detect_duplicates(transactions))
