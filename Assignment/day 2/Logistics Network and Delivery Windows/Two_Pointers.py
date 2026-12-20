
def is_palindrome(route):

    # Normalize the route
    cleaned = ""

    for char in route:

        if char.isalnum():

            cleaned += char.lower()

    left = 0

    right = len(cleaned) - 1

    while left < right:

        if cleaned[left] != cleaned[right]:

            return False

        left += 1

        right -= 1

    return True


route1 = "A-B-C-B-A"

route2 = "H1-H2-H3"

print(is_palindrome(route1))

print(is_palindrome(route2))
