# Dark Academia

![Dark Academia: Neovim and a terminal over Pieter Claesz's still life with a skull and a writing quill](preview.png)

A theme for [Omarchy](https://omarchy.org): a library after dark, by
candlelight. Walnut shelves, parchment, the old gold of tooled spines, and a
little sealing wax.

The wallpapers are candlelit Old Master paintings in the public domain: Wright
of Derby's philosopher lecturing on the orrery, and two vanitas still lifes, by
Pieter Claesz and Edwaert Collier. After them come four textures from a
scholar's life: the tufted back of a polished leather Chesterfield, stained
parchment, an old desk carved with penknives and worn smooth by centuries of
hands, and tweed.

## Install

```bash
omarchy theme install https://github.com/marcelolacanna/omarchy-dark-academia-theme
```

It switches to Dark Academia as soon as it is installed. Later, pick it again from the theme switcher (`omarchy theme switcher`).

## What it covers

Everything Omarchy draws from a theme's `colors.toml`: terminals, btop, Neovim
and the other editors, Claude Code, Chromium, the keyboard backlight, the boot
and login screens. On top of that, it ships its own:

- **Shell** (`shell.toml`): the bar is the shelf, in dark walnut with parchment
  lettering and gold for whatever asks for attention. Panels and menus are
  leather covers with a gilt fillet. Tooltips are library cards, ink on paper.
  Errors are sealing wax.
- **GTK 4 / libadwaita** (`gtk.css`): opaque walnut and leather surfaces, gold
  accents with dark ink on them, and window titles set in EB Garamond when it is
  installed, falling back to the system serif.
- **App icons:** with the Papercraft icon set the icons are drawn in gold leaf
  with a wax seal. Icon sets apply to every theme, so this one is your call:

  ```bash
  omarchy icons set papercraft
  ```

## Palette

| Role | Colour | |
|---|---|---|
| Background | `#16110D` | walnut |
| Surface | `#231A14` | leather |
| Text | `#E6D9BE` | parchment |
| Accent | `#C9A45C` | old gold |
| Selection | `#3B2B21` | tooled leather |
| Red | `#C65D4E` | sealing wax |
| Yellow | `#D9B26A` | candle flame |
| Green | `#8A9E6A` | ivy |
| Cyan | `#6FA39A` | verdigris |
| Blue | `#7C93AE` | iron-gall ink |
| Magenta | `#A9708F` | mulberry |
| Orange | `#C97C45` | amber |
| Brown | `#8E6B4A` | calfskin |

Body text is 13.4:1 against the background, the accent 8:1, and every terminal colour at least 4.5:1.

## Optional extras

These change things beyond the theme, so they are left to you.

### Window motion

`extras/hyprland.lua` adds the theme's motion and shape: the focused window in
full light and the rest dimmed, as if under a lamp; warm, long candle shadows;
corners like a book cover's; and workspaces that turn like pages. Omarchy never
loads Lua from an installed theme, so copy it next to your Hyprland config:

```bash
cp ~/.config/omarchy/themes/dark-academia/extras/hyprland.lua ~/.config/hypr/dark-academia.lua
```

Then add this to the end of `~/.config/hypr/hyprland.lua`, so it only applies
while Dark Academia is the current theme:

```lua
do
  local f = io.open(os.getenv("HOME") .. "/.local/state/omarchy/current/theme.name", "r")
  local theme = f and f:read("*l")
  if f then f:close() end
  if theme == "dark-academia" then require("hypr.dark-academia") end
end
```

### Fonts

The theme looks its best with two free fonts from Google Fonts:

- [Courier Prime](https://fonts.google.com/specimen/Courier+Prime), a typewriter
  face for the terminal. `omarchy font set "Courier Prime"` sets it, but for
  every theme and for the bar too. Courier Prime has no Nerd Font icons;
  terminals borrow them from another installed font.
- [EB Garamond](https://fonts.google.com/specimen/EB+Garamond), for the window
  titles of GTK 4 apps. Nothing to set: the theme picks it up once it is
  installed.

## Wallpapers

### Paintings

Reproductions of public domain paintings, cropped to 16:9.

| File | Painting | Source |
|---|---|---|
| `1-orrery.jpg` | Joseph Wright of Derby, *A Philosopher Lecturing on the Orrery*, c. 1766. Derby Museum and Art Gallery | [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Wright_of_Derby,_The_Orrery.jpg) |
| `2-skull-and-quill.jpg` | Pieter Claesz, *Still Life with a Skull and a Writing Quill*, 1628. The Met, 49.107 | [The Met Open Access](https://www.metmuseum.org/art/collection/search/435904) |
| `3-vanitas.jpg` | Edwaert Collier, *Vanitas Still Life*, 1662. The Met, 71.19 | [The Met Open Access](https://www.metmuseum.org/art/collection/search/435918) |

### Textures

| File | Photo | Source and license |
|---|---|---|
| `4-chesterfield.jpg` | The tufted back of an oxblood leather Chesterfield sofa, by Booby05. Cropped to 16:9 and deepened a little | [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Chesterfield_balmoral_.jpg), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/); this crop is under the same license |
| `5-parchment.jpg` | Parchment, by [Caleb Kimbrough](https://www.flickr.com/photos/calebkimbrough/4691644631). Cropped to 16:9 and darkened towards the edges, as by candlelight | [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Parchment.00.jpg), [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) |
| `6-carved-desk.jpg` | Graffiti on a choir desk at the Hospital of St Cross, Winchester, by Celuici. Cropped to 16:9 | [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Choir_desk_graffiti,_Hospital_of_St_Cross,_August_2018.jpg), [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/); this crop is under the same license |
| `7-tweed.jpg` | Donegal tweed, by Toxophilus. Cropped to 16:9 | [Wikimedia Commons](https://commons.wikimedia.org/wiki/File:Donegal_Tweed.JPG), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/); this crop is under the same license |

## License

The theme files are MIT licensed (see `LICENSE`). The wallpapers keep their
own licenses: the paintings are in the public domain, the parchment is CC BY
2.0, and the Chesterfield, the desk and the tweed are CC BY-SA (see the tables
above).
