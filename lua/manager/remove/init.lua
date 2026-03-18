---@alias Manager.Clean fun(self: Manager)
---@alias Manager.Remove fun(self: Manager, id: string)

---@class Manager
---@field clean Manager.Clean
---@field remove Manager.Remove

---@type Manager.Clean
local function clean(self)
    local installed_dirs = vim.fn.globpath(self.install_base_path, "*", true, true)
    local removed_plugins = {}

    if #installed_dirs == 0 then
        return
    end

    for _, path in ipairs(installed_dirs) do
        if vim.fn.isdirectory(path) == 1 then
            local id = vim.fn.fnamemodify(path, ":t")

            if not self.plugins[id] then
                local ok, err = pcall(vim.fn.delete, path, "rf")
                if ok then
                    table.insert(removed_plugins, id)
                else
                    self.logger:error("Failed to remove '" .. id .. "': " .. err)
                end
            end
        end
    end
    self.logger:info("Successfully cleared untracked plugins.")
end

---@type Manager.Remove
local function remove(self, id)
    local plugin = self.plugins[id]
    if not plugin then
        self.logger:warn("Plugin '" .. id .. "' not found.")
        return
    end

    local path = self:plugin_path(id)
    if vim.fn.isdirectory(path) == 1 then
        local ok, err = pcall(vim.fn.delete, path, "rf")
        if ok then
            plugin.status = "new"
            self.logger:info("Plugin '" .. id .. "' removed.")
        else
            self.logger:error("Failed to remove '" .. id .. "': " .. err)
        end
    else
        self.logger:warn("Plugin directory for '" .. id .. "' does not exist.")
    end
end

local M = {}

function M.setup(manager)
    manager.clean = clean
    manager.remove = remove
end

return M
