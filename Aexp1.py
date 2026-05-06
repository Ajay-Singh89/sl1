# Program: Implement DFS and BFS in an Undirected Graph

from collections import deque

# Create Graph using Adjacency List
graph = {
    'A': ['B', 'C'],
    'B': ['A', 'D', 'E'],
    'C': ['A', 'F'],
    'D': ['B'],
    'E': ['B', 'F'],
    'F': ['C', 'E']
}

# ---------- DEPTH FIRST SEARCH (DFS) ----------
visited_dfs = set()

def dfs(vertex):
    if vertex not in visited_dfs:
        print(vertex, end=" ")
        visited_dfs.add(vertex)
        for neighbour in graph[vertex]:
            dfs(neighbour)

# ---------- BREADTH FIRST SEARCH (BFS) ----------
def bfs(start):
    visited_bfs = set()
    queue = deque([start])
    visited_bfs.add(start)

    while queue:
        vertex = queue.popleft()
        print(vertex, end=" ")
        for neighbour in graph[vertex]:
            if neighbour not in visited_bfs:
                queue.append(neighbour)
                visited_bfs.add(neighbour)

# ---------- MAIN PROGRAM ----------
print("Graph Traversal using DFS and BFS")
print("---------------------------------")
start_vertex = input("Enter starting vertex (A-F): ").upper()

print("\nDepth First Search Traversal:")
dfs(start_vertex)

print("\n\nBreadth First Search Traversal:")
bfs(start_vertex)
print()