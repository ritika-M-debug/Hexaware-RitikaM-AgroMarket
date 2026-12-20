# BFS – Shortest path

from collections import deque

def shortest_path(graph, start, target):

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


graph = {
    "registration": ["assessment"],
    "assessment": ["surveyor", "settlement"],
    "surveyor": ["settlement"],
    "settlement": []
}

print(
    shortest_path(
        graph,
        "registration",
        "settlement"
    )
)


# DFS – Detect a cycle


def has_cycle(graph):

    state = {
        node: 0 for node in graph
    }

    def dfs(node):

        if state[node] == 1:
            return True

        if state[node] == 2:
            return False

        state[node] = 1

        for neighbour in graph[node]:

            if dfs(neighbour):
                return True

        state[node] = 2

        return False

    for node in graph:

        if dfs(node):
            return True

    return False


graph = {
    "registration": ["assessment"],
    "assessment": ["surveyor"],
    "surveyor": ["settlement"],
    "settlement": ["registration"]
}

print("Cycle detected:", has_cycle(graph))
