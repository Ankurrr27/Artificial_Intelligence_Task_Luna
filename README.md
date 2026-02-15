# AI Path Planning using A* and Dijkstra (Lua Implementation)

## Overview

This project implements path planning using the A* Search Algorithm and compares its performance with Dijkstra’s Algorithm.

The system operates on a motion-planning graph used in robotic navigation (V-REP / CoppeliaSim environment).

The goal is to compute the optimal path from a start node to a goal node.

---

## Project Structure

AI_Pathfinding_Lua/

├── data/  
│   ├── nodes.csv  
│   └── edges.csv  

├── src/  
│   ├── main.lua  
│   ├── astar.lua  
│   ├── dijkstra.lua  
│   ├── graph_loader.lua  
│   └── utils.lua  

├── output/  
│   ├── astar_path.txt  
│   ├── dijkstra_path.txt  
│   └── comparison.txt  

└── README.md  

---

## Input Files

### nodes.csv

Format:

ID, x, y, heuristic-cost-to-go

Contains node positions and optimistic heuristic values for A*.

---

### edges.csv

Format:

ID1, ID2, Cost

Represents bidirectional connections between nodes.

---

## Algorithms Implemented

### A* Search

Uses:

f(n) = g(n) + h(n)

Where:

g(n) = cost from start  
h(n) = heuristic estimate to goal  

This allows faster optimal path discovery.

---

### Dijkstra’s Algorithm

Computes shortest path without heuristic guidance.

Used for performance comparison.

---

## How to Run

Step 1: Open terminal in project root.

Step 2: Run:

lua src/main.lua

---

## Output

Results are generated inside:

output/

Files created:

- astar_path.txt
- dijkstra_path.txt
- comparison.txt

---

## Start & Goal

Start Node = 1  
Goal Node = 12  

---

## Observation

A* explores fewer nodes than Dijkstra while still producing the optimal path.

---

## Requirements

Lua 5.x
No external libraries required.
