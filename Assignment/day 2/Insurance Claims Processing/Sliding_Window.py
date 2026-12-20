
def longest_claim_run(claims):

    current = 0

    maximum = 0

    for count in claims:

        if count > 100:

            current += 1

            maximum = max(maximum, current)

        else:

            current = 0

    return maximum


claims = [120, 130, 90, 150, 160, 170, 80, 140]

print("Longest run:", longest_claim_run(claims))
