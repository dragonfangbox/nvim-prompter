# nvim-prompter
Prompt from inside neovim!

## Configuration
```lua
--[[
    in your neovim config, after installing nvim-prompter 
    with your favorite package manager:
]]
require("nvim-prompter").setup({
        provider = "openrouter/chatgpt/ollama",
        api_key = "supersecretapikey",
        model = "free",
        system_prompt = "You are a helpful assistant",
        stream = false,
    })
```

## Supported APIs
- Openrouter

## Planned APIs
- local Ollama
- Claude
- ChatGPT

### TODO
- make it so blank lines in the prompt get highlighted
- add the ability to insert files into a prompt
- add streaming
