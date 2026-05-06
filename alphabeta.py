# Program: Alpha-Beta Pruning Implementation

import math

# Alpha-Beta Pruning Function
def alpha_beta(depth, node_index, maximizing_player, values, alpha, beta, max_depth):
    # Base Case: Leaf node reached
    if depth == max_depth:
        return values[node_index]
    
    if maximizing_player:
        best = -math.inf
        # Explore left and right child
        for i in range(2):
            val = alpha_beta(depth + 1, node_index * 2 + i, False, values, alpha, beta, max_depth)
            best = max(best, val)
            alpha = max(alpha, best)
            # Pruning condition
            if beta <= alpha:
                print(f"Pruned at depth {depth} (α={alpha}, β={beta})")
                break
        return best
    else:
        best = math.inf
        for i in range(2):
            val = alpha_beta(depth + 1, node_index * 2 + i, True, values, alpha, beta, max_depth)
            best = min(best, val)
            beta = min(beta, best)
            # Pruning condition
            if beta <= alpha:
                print(f"Pruned at depth {depth} (α={alpha}, β={beta})")
                break
        return best


# Main Program
if __name__ == "__main__":
    print("Alpha-Beta Pruning Algorithm\n")
    values = [3, 5, 6, 9, 1, 2, 0, -1]  # Example leaf node values
    max_depth = int(math.log(len(values), 2))
    
    print("Leaf Nodes:", values)
    optimal_value = alpha_beta(0, 0, True, values, -math.inf, math.inf, max_depth)
    
    print("\nOptimal Value (Best Outcome):", optimal_value)