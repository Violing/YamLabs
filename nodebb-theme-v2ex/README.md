# NodeBB Theme V2EX

A NodeBB 4.x theme that recreates the understated typography, spacing, and greyscale palette from [V2EX](https://www.v2ex.com/).

## Features

- Header and navigation styled after V2EX with soft borders and pill-like navigation chips.
- Topic index lists redesigned to emphasize avatars, titles, and clean metadata rows.
- Node (category) grid providing quick access to sections with V2EX-inspired cards.
- Topic view with panelised posts, restrained typography, and contextual metadata layout.
- Minimal admin screen to highlight configuration instructions.

## File structure

```
nodebb-theme-v2ex/
├── client.js
├── library.js
├── package.json
├── plugin.json
├── README.md
├── less/
│   └── style.less
├── lib/
│   └── controllers.js
└── templates/
    ├── layouts/
    │   └── layout.tpl
    ├── home.tpl
    ├── category.tpl
    ├── topic.tpl
    └── partials/
        ├── header.tpl
        └── footer.tpl
```

## Development

1. Clone into `node_modules` or install via `npm link` inside a running NodeBB installation.
2. Activate the theme from the Admin Control Panel.
3. Rebuild assets: `./nodebb build`.
4. Restart NodeBB.

Adjust the Less variables at the top of `less/style.less` to tweak the palette, fonts, or spacing.

## License

MIT
