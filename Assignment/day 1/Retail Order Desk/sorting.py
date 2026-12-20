# O(n²) - bubble sort

def bubble_sort(arr):
    n=len(arr)
    for i in range(n):
        swap=False
        for j in range(n-1-i):
            if arr[j]<arr[j+1]:
                arr[j],arr[j+1]=arr[j+1],arr[j]
                swap=True
            if swap:
                break
    return arr

# O(n log n) merge sort

def merge_sort(arr):

    mid=len(arr)//2

    left=merge_sort(arr[:mid])
    right=merge_sort(arr[mid:])

    res=[]
    i=j=0

    while(i < len(left) and j < len(right)):
        if left[i]>=right[i]:
            res.append(left[i])
            i=i+1
        else:
            res.append(right[j])
            j=j+1

    res.append(left[i:])
    res.append(right[j:])

# built-in 

arr.sort(reverse = True)