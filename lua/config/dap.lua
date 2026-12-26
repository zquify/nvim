local dap = require("dap")
local dapui = require("dapui")

-- GDB adapter using its built-in DAP support
dap.adapters.gdb = {
    type = "executable",
    command = "gdb",
    args = { "--interpreter=dap" },
}

-- C debugging
dap.configurations.c = {
    {
        name = "Launch C program",
        type = "gdb",
        request = "launch",
        program = function()
            local path = vim.fn.input(
                "Executable: ",
                vim.fn.getcwd() .. "/",
                "file"
            )

            if path == "" then
                return nil
            end

            return path
        end,
        cwd = "${workspaceFolder}",
        stopAtBeginningOfMainSubprogram = false,
    },
}

-- C++ debugging
dap.configurations.cpp = dap.configurations.c

-- Python debugging
dap.adapters.python = {
    type = "executable",
    command = vim.fn.getcwd() .. "/.venv/bin/python",
    args = {
        "-Xfrozen_modules=off",
        "-m",
        "debugpy.adapter",
    },
}

dap.configurations.python = {
    {
        name = "Launch Python file",
        type = "python",
        request = "launch",
        program = "${file}",
        pythonPath = function()
            return vim.fn.getcwd() .. "/.venv/bin/python"
        end,
        console = "integratedTerminal",
    },
}

-- Debugging keymaps
local map = vim.keymap.set

map("n", "<F5>", dap.continue, { desc = "Debug: Continue" })
map("n", "<F10>", dap.step_over, { desc = "Debug: Step over" })
map("n", "<F11>", dap.step_into, { desc = "Debug: Step into" })
map("n", "<F12>", dap.step_out, { desc = "Debug: Step out" })

map("n", "<leader>b", dap.toggle_breakpoint,
    { desc = "Debug: Toggle breakpoint" })

map("n", "<leader>dr", dap.repl.open,
    { desc = "Debug: Open REPL" })

map("n", "<leader>dq", dap.terminate,
    { desc = "Debug: Terminate" })

-- Automatically manage DAP UI panels
dap.listeners.after.event_initialized["dapui_config"] = function()
    dapui.open()
end

dap.listeners.before.event_terminated["dapui_config"] = function()
    dapui.close()
end

dap.listeners.before.event_exited["dapui_config"] = function()
    dapui.close()
end
