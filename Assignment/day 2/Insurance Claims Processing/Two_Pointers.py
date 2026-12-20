
def merge_claims(a, b):

    i = 0

    j = 0

    result = []

    while i < len(a) and j < len(b):

        if a[i] <= b[j]:

            result.append(a[i])

            i += 1

        else:

            result.append(b[j])

            j += 1

    # Add remaining elements
    result.extend(a[i:])

    result.extend(b[j:])

    return result


office1 = [101, 103, 105, 108]

office2 = [102, 104, 106, 107]

print(merge_claims(office1, office2))
