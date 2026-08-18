local BASE_URL =
    "https://eclectic-praline-b61a46.netlify.app"

local LOAD_DELAY = 3

local FILES = {
    "optimizer.lua",
    "autosell.lua",
    "autohatch.lua",
    "autosteal.lua",
    "autorejoin.lua",
}

local function loadModule(fileName)
    local url =
        BASE_URL
        .. "/"
        .. fileName

    print(
        "[SAE LOADER] Fetching:",
        fileName
    )

    local ok,
        result =
        pcall(function()

            local source =
                game:HttpGet(url)

            assert(
                type(source) == "string"
                    and source:match("%S"),
                "empty response"
            )

            local fn,
                compileErr =
                loadstring(source)

            assert(
                fn,
                "compile error: "
                    .. tostring(compileErr)
            )

            return fn()
        end)

    if not ok then
        warn(
            "[SAE LOADER] "
            .. fileName
            .. " FAILED: "
            .. tostring(result)
        )

        return false
    end

    print(
        "[SAE LOADER] Loaded:",
        fileName
    )

    return true
end

if not game:IsLoaded() then
    game.Loaded:Wait()
end

print(
    "[SAE LOADER] Starting | modules:",
    #FILES
)

for index,
    fileName in ipairs(FILES)
do
    loadModule(fileName)

    if index < #FILES then
        task.wait(LOAD_DELAY)
    end
end

print(
    "[SAE LOADER] All scripts finished loading."
)