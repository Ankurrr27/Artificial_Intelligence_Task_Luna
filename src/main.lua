dofile("src/graph_loader.lua")
dofile("src/astar.lua")
dofile("src/dijkstra.lua")
dofile("src/utils.lua")

os.execute("mkdir output")

local coords, heuristic = load_nodes("data/nodes.csv")
local graph = load_edges("data/edges.csv")

local start = 1
local goal = 12

local parentA, costA, visitA = astar(graph, heuristic, start, goal)
local pathA = get_path(parentA, start, goal)

local parentD, costD, visitD = dijkstra(graph, start, goal)
local pathD = get_path(parentD, start, goal)

-- Print clean output
print("\n===== FINAL RESULT =====")

print("\nA* Path:")
for _,v in ipairs(pathA) do io.write(v.." ") end
print("\nCost:", costA)
print("Nodes Explored:", visitA)

print("\nDijkstra Path:")
for _,v in ipairs(pathD) do io.write(v.." ") end
print("\nCost:", costD)
print("Nodes Explored:", visitD)

-- Save files

local f = io.open("output/astar_path.txt", "w")
for _,v in ipairs(pathA) do f:write(v.." ") end
f:close()

local f = io.open("output/dijkstra_path.txt", "w")
for _,v in ipairs(pathD) do f:write(v.." ") end
f:close()

local f = io.open("output/comparison.txt", "w")
f:write("A* Cost: "..costA.."\n")
f:write("A* Nodes Explored: "..visitA.."\n\n")
f:write("Dijkstra Cost: "..costD.."\n")
f:write("Dijkstra Nodes Explored: "..visitD)
f:close()
