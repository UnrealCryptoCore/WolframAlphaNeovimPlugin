local M = {}

M.config = {
    appid = nil,
}

function M.setup(opts)
    M.config = vim.tbl_extend("force", M.config, opts or {})
end

local function get_api_key()
    return vim.env.WOLFRAM_ALPHA_APPID or M.config.api_key
end

local function open_float(lines)
    local buf = vim.api.nvim_create_buf(false, true)

    vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
    vim.api.nvim_buf_set_option(buf, "modifiable", false)

    local win = vim.api.nvim_open_win(buf, true, {
        relative = "cursor",
        style = "minimal",
        border = "rounded",
        width = math.min(80, vim.o.columns),
        height = math.min(#lines, vim.o.lines),
        row = 1,
        col = 0,
    })

    vim.keymap.set("n", "q", function()
        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, true)
        end
    end, { buffer = buf, nowait = true })

    vim.keymap.set("n", "<Esc>", function()
        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_close(win, true)
        end
    end, { buffer = buf, nowait = true })
end

local function get_selection()
   -- does not handle rectangular selection
   local s_start = vim.fn.getpos "."
   local s_end = vim.fn.getpos "v"
   local lines = vim.fn.getregion(s_start,s_end)
   return table.concat(lines, '\n')
   -- return lines
end

function M.query_wa_higlight()
    local arg = get_selection()
    M.query_wa(vim.fn.shellescape(arg))
end

function M.query_wa(question)
    local url = "https://api.wolframalpha.com/v1/result"

    local appid = get_api_key()
    vim.notify(appid, vim.log.levels.INFO)
    if not appid then
        vim.notify("API key for wolframalpha not set", vim.log.levels.ERROR)
        return
    end

    local param_appid = "appid=" .. appid
    local param_question = "i=" .. question
    vim.system(
        { "curl", "-s", "--get", "--data-urlencode", param_appid, "--data-urlencode", param_question, url },
        { text = true },
        function(result)
            local lines

            if result.code ~= 0 then
                lines = { "Request failed" }
            else
                lines = vim.split(result.stdout, "\n", { trimempty = true })
                if #lines == 0 then
                    lines = { "(empty response)" }
                end
            end

            vim.schedule(function()
                open_float(lines)
            end)
        end
    )
end

return M
