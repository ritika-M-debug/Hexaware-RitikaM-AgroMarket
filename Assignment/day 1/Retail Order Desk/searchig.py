# linear search 

def linear_search(orderId , target):
    for i in range(0, len(orderId)):
        if orderId[i]==target:
            return i
    else:
        return -1


# binary search 

def binary_search(orderId, target):
    left=0
    right=len(orderId)

    while(left<right):
        mid=(left+right)//2

        if orderId[mid]==target:
            return mid
        elif orderId[mid]<target:
            left=mid+1
        else:
            right=mid-1

    else:
        return -1
        
    