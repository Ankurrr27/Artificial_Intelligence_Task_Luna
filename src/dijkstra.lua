dofile("src/utils.lua")

function dijkstra(graph, start, goal)

    local open = {start}
    local dist = {}
    local parent = {}
    local visited = 0

    dist[start] = 0

    while #open > 0 do

        local current = get_lowest(open, dist)
        remove_value(open, current)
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

    return parent, dist[goal], visited
end
