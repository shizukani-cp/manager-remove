# manager-remove

Remove and clean extension for manager.nvim.

## Features

- **Clean**: Remove all plugin directories not defined in your config.
- **Remove**: Uninstall a specific plugin by its ID.
- **Safe**: Uses internal logger to report success or errors.

## Usage

```lua
local manager = require("manager.core").new()
require("manager.remove").setup(manager)

-- Delete all untracked plugins
manager:clean()

-- Delete specific plugin
manager:remove("telescope.nvim")
```

## License

MIT
