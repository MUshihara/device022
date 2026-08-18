-- SAE GitHub loader
-- Loads the master script directly from MUshihara/device022.

task.wait(2)

loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/MUshihara/device022/main/SAE_Netlify_Scripts/main.lua?t="
    .. tostring(os.time())
))()
