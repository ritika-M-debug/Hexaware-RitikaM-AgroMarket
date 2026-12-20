# hash-based structure

from datetime import datetime

def duplicate_order(orders):

    seen={}
    duplicate=[]

    for order in range(orders):

        minute = order["createdAt"].replace(
            second=0,
            microsecond=0
        )

        key=(order["customerId"],order["amount"],minute)

        if key in seen:
            duplicate.append(key)
        else:
            seen[key]=order["orderId"]

    return duplicate


