-- ==============================
-- UTILS
-- ==============================

function get_path(parent, start, goal)
    local path = {}
    local node = goal

    while node ~= start do
        table.insert(path, 1, node)
        node = parent[node]
    end

    table.insert(path, 1, start)
    return path
end

function get_lowest(set, score)
    local best = set[1]
    local bestScore = score[best]

    for i = 2, #set do
        local node = set[i]
        if score[node] < bestScore then
            best = node
            bestScore = score[node]
        end
    end

    return best
end

function remove_value(t, val)
    for i = 1, #t do
        if t[i] == val then
            table.remove(t, i)
            return
        end
    end
end

-- ==============================
-- GRAPH LOADER
-- ==============================

function load_nodes(filename)
    local coords = {}
    local heuristic = {}

    for line in io.lines(filename) do
        if not line:match("^#") and line ~= "" then
            local id,x,y,h = line:match("(%d+),([%-%d%.]+),([%-%d%.]+),([%-%d%.]+)")
            if id then
                coords[tonumber(id)] = {tonumber(x), tonumber(y)}
                heuristic[tonumber(id)] = tonumber(h)
            end
        end
    end

    return coords, heuristic
end

function load_edges(filename)
    local graph = {}

    for line in io.lines(filename) do
        if not line:match("^#") and line ~= "" then
            local a,b,c = line:match("(%d+),(%d+),([%-%d%.]+)")
            if a then
                a = tonumber(a)
                b = tonumber(b)
                c = tonumber(c)

                graph[a] = graph[a] or {}
                graph[b] = graph[b] or {}

                table.insert(graph[a], {b, c})
                table.insert(graph[b], {a, c})
            end
        end
    end

    return graph
end

-- ==============================
-- A STAR
-- ==============================

function astar(graph, heuristic, start, goal)

    local open = {start}
    local g = {}
    local f = {}
    local parent = {}
    local visited = 0

    g[start] = 0
    f[start] = heuristic[start]

    while #open > 0 do

        local current = get_lowest(open, f)
        remove_value(open, current)
        visited = visited + 1

        if current == goal then
            return parent, g[goal], visited
        end

        for _, edge in ipairs(graph[current] or {}) do
            local neighbor = edge[1]
            local cost = edge[2]

            local newCost = g[current] + cost

            if not g[neighbor] or newCost < g[neighbor] then
                g[neighbor] = newCost
                f[neighbor] = newCost + heuristic[neighbor]
                parent[neighbor] = current
                table.insert(open, neighbor)
            end
        end
    end

    return parent, g[goal], visited
end

-- ==============================
-- DIJKSTRA
-- ==============================
function dijkstra(graph, start, goal)

    local open = {start}
    local dist = {}
    local parent = {}
    local closed = {}
    local visited = 0

    dist[start] = 0

    while #open > 0 do

        local current = get_lowest(open, dist)
        remove_value(open, current)

        if not closed[current] then
            closed[current] = true
            visited = visited + 1

            if current == goal then
                return parent, dist[goal], visited
            end

            for _,edge in ipairs(graph[current] or {}) do
                local neighbor = edge[1]
                local cost = edge[2]

                local newCost = dist[current] + cost

                if not dist[neighbor] or newCost < dist[neighbor] then
                    dist[neighbor] = newCost
                    parent[neighbor] = current
                    table.insert(open, neighbor)
                end
            end
        end
    end

    return parent, dist[goal], visited
end




-- ==============================
-- MAIN
-- ==============================

os.execute("mkdir output")

local coords, heuristic = load_nodes("data/nodes.csv")
local graph = load_edges("data/edges.csv")

local start = 1
local goal = 12

local parentA, costA, visitA = astar(graph, heuristic, start, goal)
local pathA = get_path(parentA, start, goal)

local parentD, costD, visitD = dijkstra(graph, start, goal)
local pathD = get_path(parentD, start, goal)



print("\nA* Path:")
for _,v in ipairs(pathA) do io.write(v.." ") end
print("\nCost:", costA)
print("Nodes Explored:", visitA)

print("\nDijkstra Path:")
for _,v in ipairs(pathD) do io.write(v.." ") end
print("\nCost:", costD)
print("Nodes Explored:", visitD)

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
