require("rain.remap")
require("rain.plugins")
require("rain.themes")
local osname = require("rain.set")
local function copilot_enabled()
    local root = vim.fs.root(0, { ".git" })

    if not root then
        return false
    end

    return vim.fn.filereadable(root .. "/.copilot") == 1
end

local copilot = copilot_enabled()

if not copilot then
    vim.cmd([[Copilot disable]])
end

local message = "\nOS: " .. osname

if copilot then
    message = message .. "\nCopilot enabled."
else
    message = message .. "\nCopilot disabled."
end


vim.notify(message, "info", { title = "Start up" })
