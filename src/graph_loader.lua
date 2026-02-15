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
