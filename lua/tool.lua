
---@class Tool
---@field gh function
---@field addplug function
---@field lazy function
local M = {}

---@param name string
---@param repo string
M.gh = function (name, repo)
    return ("https://github.com/%s/%s"):format(name, repo)
end

---@param dir string
---@return table
M.addplug = function(dir)
    ---@type table
    local names = {}
    for name in vim.fs.dir(dir) do names[#names + 1] = name end
    table.sort(names)

    local p = {}
    for _, n in ipairs(names) do
        local path = dir .. "/" .. n
        if vim.fn.isdirectory(path) == 1 then
            vim.list_extend(p, M.addplug(path))
        elseif n:match("%.lua$") then
            local ok, spec = pcall(dofile, path)
            if not ok then
                vim.notify(
                    ("failed to load plugin spec %s: %s"):format(path, spec),
                    vim.log.levels.ERROR
                )
            elseif type(spec) == 'table' and not spec.src then
                for _, spc in ipairs(spec) do
                    p[#p + 1] = spc
                end
            elseif type(spec) == "table" then
                p[#p + 1] = spec
            end
        end
    end
    return p
end


---@class Data
---@field event? string|string[]
---@field ft? string|string[]
---@field once? boolean
---@field opts? function
---@field defer? integer 
---@field cmd? string

---@class Spec : vim.pack.Spec
---@field data? Data

---@param plug vim.pack.PlugData
M.lazy = function(plug)
    ---@cast plug.spec Spec

    local d = plug.spec.data or {}
    local name = plug.spec.name
    local packadded = false

    local function notify_err(stage, err)
        vim.notify(
            ("plugin %s: %s failed: %s"):format(name, stage, err),
            vim.log.levels.ERROR
        )
    end

    local function load(ev)
        if not packadded then
            local ok, err = pcall(function () vim.cmd.packadd(name) end)
            if not ok then
                notify_err("packadd", err)
                return
            end
            packadded = true
        end

        if d.opts then
            local ok, err = pcall(d.opts, ev)
            if not ok then
                notify_err("setup", err)
            end
        end
    end



    local once = d.once ~= false

    local defer_time = 0
    if d.defer != nil and d.defer > 0 then 
        defer_time = d.defer
    end

    local defer = function(fn)
        if defer_time == 0 then
            return load
        else
            return function()
                vim.defer_fn(fn, defer_time * 50)
            end
        end
    end

    if d.event then
        vim.api.nvim_create_autocmd(d.event, {
            once = once,
            callback = defer(load),
        })
    end

    if d.ft then
        vim.api.nvim_create_autocmd("FileType", {
            once = once,
            pattern = d.ft,
            callback = defer(load),
        })
    end

    if d.cmd then
        vim.api.nvim_create_user_command(d.cmd, function(ev)
            defer(load)()
            vim.cmd(d.cmd .. ' ' .. ev.args)
        end, { nargs = '*' })
    end
    

    if not d.event and 
        not d.ft and 
        not d.cmd and
        not d.defer then
        load()
    end
end

return M
