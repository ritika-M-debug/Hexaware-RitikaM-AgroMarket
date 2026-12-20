
from collections import deque

def deployment_order(graph):

    indegree = {
        service: 0 for service in graph
    }

    # Calculate indegree
    for service in graph:

        for neighbour in graph[service]:
            indegree[neighbour] += 1

    queue = deque()

    for service in indegree:

        if indegree[service] == 0:
            queue.append(service)

    order = []

    while queue:

        service = queue.popleft()

        order.append(service)

        for neighbour in graph[service]:

            indegree[neighbour] -= 1

            if indegree[neighbour] == 0:
                queue.append(neighbour)

    if len(order) != len(graph):
        return None

    return order


graph = {
    "inventory": [],
    "pricing": ["inventory"],
    "cart": ["pricing"],
    "payment": ["cart"],
    "notification": ["payment"]
}

result = deployment_order(graph)

if result is None:
    print("Circular dependency detected")
else:
    print("Deployment order:", result)
