# Program: Implement A* Algorithm for Graph Search Problem

from queue import PriorityQueue

# Define the graph as adjacency list with edge cost
graph = {
    'A': {'B': 1, 'C': 4},
    'B': {'A': 1, 'C': 2, 'D': 5},
    'C': {'A': 4, 'B': 2, 'D': 1},
    'D': {'B': 5, 'C': 1, 'E': 3},
    'E': {'D': 3}
}

# Heuristic values (estimated distance to goal)
heuristic = {
    'A': 7,
    'B': 6,
    'C': 2,
    'D': 1,
    'E': 0
}

def a_star(start, goal):
    pq = PriorityQueue()
    pq.put((0, start))
    g_cost = {start: 0}
    came_from = {start: None}

    while not pq.empty():
        (f, current) = pq.get()
        print(f"Visiting: {current}")

        if current == goal:
            print("\nGoal reached!")
            break

        for neighbor, cost in graph[current].items():
            new_cost = g_cost[current] + cost
            if neighbor not in g_cost or new_cost < g_cost[neighbor]:
                g_cost[neighbor] = new_cost
                f_cost = new_cost + heuristic[neighbor]
                pq.put((f_cost, neighbor))
                came_from[neighbor] = current

    # Reconstruct path
    path = []
    node = goal
    while node is not None:
        path.append(node)
        node = came_from[node]
    path.reverse()

    print("\nOptimal Path:", " → ".join(path))
    print("Total Cost:", g_cost[goal])

# Main program
start_node = 'A'
goal_node = 'E'
print("A* Search from", start_node, "to", goal_node)
print("------------------------------------")
a_star(start_node, goal_node)