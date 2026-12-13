# Autonomous navigation with Thymio

**EPFL · MICRO-452 · Team 15 · Computer vision, state estimation and planning**

Our four-person team built a navigation loop for a physical Thymio robot. The robot had to reach a target even when it encountered an obstacle missing from the original path plan.

## From camera frame to motion

We began with color segmentation and then used ArUco markers to identify the arena, obstacles, robot and goal. Transforming the camera view into a top-down grid gave the planner a common coordinate system.

```mermaid
flowchart TD
  A[Camera and ArUco markers] --> B[Occupancy grid]
  A --> C[Kalman pose estimate]
  B --> D[A* route]
  C --> D
  D --> E[Motion controller]
  E --> F{Obstacle nearby?}
  F -->|Yes| G[Local avoidance]
  G --> H[Update position]
  H --> D
  F -->|No| I[Follow next waypoint]
```

Local avoidance can leave the robot away from its original route. We recalculated the global path from the updated position. We also considered how to recover when the robot was picked up and moved.

## Try the planning step

[Open the standalone Python example](../examples/replan.py) · Python 3.9+ · Standard library only

```sh
python3 examples/replan.py
```

The example uses a synthetic map with two openings in a wall. After two steps, the closer opening closes. A* finds a route through the other opening. The remaining distance changes from **6 to 12 steps**.

This portfolio example isolates the planning decision. The original team system also included perception, filtering and hardware control.

[Back to portfolio](../README.md)
