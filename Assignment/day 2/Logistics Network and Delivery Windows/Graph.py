
from collections import deque

graph = {

    "H1": ["H2", "H3"],

    "H2": ["H1", "H4", "H5"],

    "H3": ["H1", "H6"],

    "H4": ["H2", "H7"],

    "H5": ["H2", "H8"],

    "H6": ["H3", "H9"],

    "H7": ["H4"],

    "H8": ["H5", "H10"],

    "H9": ["H6"],

    "H10": ["H8"]
}


# BFS - Shortest route

def shortest_route(graph, start, target):

    queue = deque([(start, [start])])

    visited = {start}

    while queue:

        current, path = queue.popleft()

        if current == target:
            return path

        for neighbour in graph[current]:

            if neighbour not in visited:

                visited.add(neighbour)

                queue.append(
                    (neighbour, path + [neighbour])
                )

    return None


# DFS - Reachable hubs

def reachable_hubs(graph, start):

    visited = set()

    def dfs(node):

        visited.add(node)

        for neighbour in graph[node]:

            if neighbour not in visited:

                dfs(neighbour)

    dfs(start)

    return visited


print("Shortest route:")

print(shortest_route(graph, "H1", "H10"))

print("Reachable hubs:")

print(reachable_hubs(graph, "H1"))
