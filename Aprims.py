# Prim's Algorithm for Minimum Spanning Tree (MST)
# Using Greedy Approach

import sys

# Number of vertices in the graph
V = 5

# Function to find vertex with minimum key value
def minKey(key, mstSet):
    min_val = sys.maxsize
    min_index = -1
    for v in range(V):
        if key[v] < min_val and not mstSet[v]:
            min_val = key[v]
            min_index = v
    return min_index

# Function to print the constructed MST
def printMST(parent, graph):
    print("Edge \tWeight")
    total_cost = 0
    for i in range(1, V):
        print(f"{parent[i]} - {i} \t{graph[i][parent[i]]}")
        total_cost += graph[i][parent[i]]
    print(f"\nTotal cost of MST: {total_cost}")

# Function to construct MST using Prim's Algorithm
def primMST(graph):
    key = [sys.maxsize] * V   # Key values used to pick minimum weight edge
    parent = [None] * V       # Array to store MST
    key[0] = 0                # Start from first vertex
    mstSet = [False] * V      # Vertices included in MST

    parent[0] = -1  # First node is always root of MST

    for _ in range(V):
        u = minKey(key, mstSet)
        mstSet[u] = True

        for v in range(V):
            if graph[u][v] > 0 and not mstSet[v] and key[v] > graph[u][v]:
                key[v] = graph[u][v]
                parent[v] = u

    printMST(parent, graph)

# Example graph (Adjacency Matrix)
graph = [
    [0, 2, 0, 6, 0],
    [2, 0, 3, 8, 5],
    [0, 3, 0, 0, 7],
    [6, 8, 0, 0, 9],
    [0, 5, 7, 9, 0]
]

primMST(graph)
