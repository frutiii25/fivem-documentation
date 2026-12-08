local lastRequest = {}

RegisterNetEvent('docs-example:request', function()
    local src = source
    local now = os.time()
    local previous = lastRequest[src] or 0

    if now - previous < 3 then
        return
    end

    lastRequest[src] = now
    print(('Validated demo request from player %s'):format(src))
end)

AddEventHandler('playerDropped', function()
    lastRequest[source] = nil
end)
