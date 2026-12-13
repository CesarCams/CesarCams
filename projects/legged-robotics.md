# Legged locomotion in simulation

**EPFL · Legged Robots · Python, Stable-Baselines3**

![Simulated quadruped moving from level ground onto a slope](../assets/trot.gif)

*Central pattern generator (CPG) trial. Watch the front feet reach the incline while the rear feet are still on level ground.*

## Quadruped gait generation

In the CPG experiments, I explored how a network of coupled Hopf oscillators coordinates the legs. Each oscillator generates a repeating motion. The relative timing between oscillators determines which feet swing together. For a trot, diagonal pairs move together.

I worked with slow and fast trot settings and examined foot contact forces and body position. These signals give two complementary views of a gait. Contact forces show **when each foot supports the robot**. Body position shows **what happens to the chassis** during those transitions.

## Learning a policy

A separate experiment used Stable-Baselines3 with a Soft Actor-Critic configuration. The question changes from choosing a rhythm to learning actions from observations and rewards. I examined body velocity and foot trajectories to relate forward progress to the motion of the individual legs.

The clip above shows the oscillator controller. It does not establish a performance ranking between the controllers.

## Bipedal locomotion

In a separate practical, I worked with Divergent Component of Motion (DCM) trajectories, foot recovery and quadratic programming. The DCM combines center-of-mass position and velocity. Two walkers can have the same posture but require different next steps if one is moving faster.

[Back to portfolio](../README.md)
