# greedy approach

def greedy_approach(amount,coins):
    count=0

    for coin in sorted(coins , reverse=True):
        count+=amount//coin
        amount=amount%coin
    
    return count

greedy =greedy_approach(55,[20,30,5,4,3])


# dynamic programming

def dynamic_programming(amount,coins):
    dp=[float('inf')]*(amount+1)

    dp[0]=0

    for i in range(1,amount+1):

        for coin in coins:

            if i>=coin:
                dp[i]=min(dp[i],dp[i-coin]+1)

    return dp[amount] if dp[amount]!= float('inf') else -1