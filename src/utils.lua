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

    for i=2,#set do
        local node = set[i]
        if score[node] < bestScore then
            best = node
            bestScore = score[node]
        end
    end

    return best
end

function remove_value(t, val)
    for i=1,#t do
        if t[i] == val then
            table.remove(t,i)
            return
        end
    end
end
