dofile("src/utils.lua")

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

        for _,edge in ipairs(graph[current] or {}) do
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
