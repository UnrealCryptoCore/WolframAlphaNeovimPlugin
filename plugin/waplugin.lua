vim.api.nvim_create_user_command("AskWA", function(opts)
    require("waplug").query_wa(opts.args)
end, {
    nargs = 1,
    desc = "Query the wolfram alpha short answer api.",
})

vim.api.nvim_create_user_command("AskWAHl", function(_)
    require("waplug").query_wa_higlight()
end, {
    nargs = 0,
    desc = "Query the wolfram alpha short answer api with the highlighted text.",
})
