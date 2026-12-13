"""A* replanning on a synthetic occupancy grid. Run with Python 3.9+."""
from heapq import heappop, heappush


def plan(width, height, blocked, start, goal):
    """Shortest four-neighbor path, including endpoints, or [] if unreachable."""
    def free(point):
        x, y = point
        return 0 <= x < width and 0 <= y < height and point not in blocked

    def heuristic(point):
        return abs(point[0] - goal[0]) + abs(point[1] - goal[1])

    if not free(start) or not free(goal):
        return []
    frontier = [(heuristic(start), 0, start)]
    distance = {start: 0}
    parent = {}
    while frontier:
        _, cost, current = heappop(frontier)
        if cost != distance[current]:
            continue
        if current == goal:
            path = [current]
            while path[-1] != start:
                path.append(parent[path[-1]])
            return path[::-1]
        x, y = current
        for neighbor in ((x+1, y), (x-1, y), (x, y+1), (x, y-1)):
            candidate = cost + 1
            if free(neighbor) and candidate < distance.get(neighbor, float("inf")):
                distance[neighbor] = candidate
                parent[neighbor] = current
                heappush(frontier, (candidate + heuristic(neighbor), candidate, neighbor))
    return []


if __name__ == "__main__":
    # Two gaps in a wall. Block the closer gap after moving two cells.
    wall = {(4, y) for y in range(6) if y not in (1, 4)}
    goal = (8, 1)
    route = plan(9, 6, wall, (0, 1), goal)
    current = route[2]
    wall.add((4, 1))
    detour = plan(9, 6, wall, current, goal)
    print("Original route:", route)
    print("Replanned from", current, ":", detour)
    print("Extra steps:", len(detour) - len(route[2:]))
