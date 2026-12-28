print("[GroundedFivePlayerProbe] Read-only discovery probe loaded\n")

local function safeCall(label, callback)
    local ok, result = pcall(callback)
    if ok then
        return result
    end
    print(string.format("[GroundedFivePlayerProbe] %s unavailable: %s\n", label, tostring(result)))
    return nil
end

local function safeProperty(object, propertyName)
    return safeCall("Property " .. propertyName, function()
        return object[propertyName]
    end)
end

print("[GroundedFivePlayerProbe] Runtime object/property discovery; no values are changed\n")

for _, className in ipairs({ "GameMode", "GameModeBase", "GameSession" }) do
    local instances = safeCall("FindAllOf " .. className, function()
        return FindAllOf(className)
    end)

    if instances then
        print(string.format("[GroundedFivePlayerProbe] Found %d %s instance(s)\n", #instances, className))
        for _, instance in ipairs(instances) do
            local fullName = safeCall("GetFullName " .. className, function()
                return instance:GetFullName()
            end)
            local address = safeCall("GetAddress " .. className, function()
                return instance:GetAddress()
            end)
            print(string.format(
                "[GroundedFivePlayerProbe] %s object full_name=%s address=%s\n",
                className,
                tostring(fullName),
                tostring(address)
            ))

            for _, propertyName in ipairs({
                "NumPlayers",
                "NumSpectators",
                "MaxInactivePlayers",
                "GameSession",
                "OptionsString",
            }) do
                local value = safeProperty(instance, propertyName)
                if value ~= nil then
                    print(string.format(
                        "[GroundedFivePlayerProbe] %s.%s=%s\n",
                        className,
                        propertyName,
                        tostring(value)
                    ))
                end
            end
        end
    end
end

local hookNames = {
    "/Script/Engine.GameModeBase:InitGame",
    "/Script/Engine.GameModeBase:InitGameState",
    "/Script/Engine.GameModeBase:GetNumPlayers",
    "/Script/Engine.GameModeBase:GetNumSpectators",
    "/Script/Engine.GameModeBase:Login",
    "/Script/Engine.GameModeBase:PostLogin",
    "/Script/Engine.GameModeBase:Logout",
    "/Script/Engine.GameModeBase:GetGameSessionClass",
    "/Script/Engine.GameMode:StartNewPlayer",
    "/Script/Engine.GameMode:HandleDisconnect",
}

for _, fullName in ipairs(hookNames) do
    safeCall("RegisterHook " .. fullName, function()
        local preId, postId = RegisterHook(fullName, function(...)
            local parts = {}
            local count = select("#", ...)
            for index = 1, count do
                local param = select(index, ...)
                local paramType = safeCall("Param:type", function()
                    return param:type()
                end)
                local paramValue = safeCall("Param:get", function()
                    return param:get()
                end)
                table.insert(parts, string.format(
                    "#%d type=%s value=%s",
                    index,
                    tostring(paramType),
                    tostring(paramValue)
                ))
            end
            print(string.format(
                "[GroundedFivePlayerProbe] UFunction call %s; %s\n",
                fullName,
                table.concat(parts, "; ")
            ))
        end)

        if preId or postId then
            print(string.format("[GroundedFivePlayerProbe] Hook registered: %s\n", fullName))
        end
    end)
end
