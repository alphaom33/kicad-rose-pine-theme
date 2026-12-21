<p align="center">
    <img src="https://github.com/rose-pine/rose-pine-theme/raw/main/assets/icon.png" width="80" />
    <h2 align="center">Rosé Pine for KiCad</h2>
</p>

<p align="center">All natural pine, faux fur and a bit of soho vibes for the classy minimalist</p>

## Installation

1. Open KiCad
2. Go to `Plugin and Content Manager`
3. Click on `Color themes` tab
4. Select `Rosé Pine`
5. Press `Install`
6. Press `Apply Pending Changes`

## Usage

1. Open `Preferences` (either `Ctrl+,` or `Preferences`->`Preferences...`)
2. Expand the `Schematic Editor` section
3. Click on the `Colors` submenu
4. Select `Rosé Pine` from the dropdown
5. Repeat for every other editor

> [!NOTE]
> This will not change KiCad's overall UI theme.
> If that is your desire, also try https://github.com/rose-pine/gtk

## Gallery

### Rosé Pine

<div style="display: flex">
<img width="256" alt="Rosé Pine with KiCad Schematic Editor" src="./assets/schematic-rose-pine.png" />
<img width="256" alt="Rosé Pine with KiCad PCB Editor" src="./assets/pcb-rose-pine.png" />
</div>

### Rosé Pine Moon

<div style="display: flex">
<img width="256" alt="Rosé Pine Moon with KiCad Schematic Editor" src="./assets/schematic-rose-pine-moon.png" />
<img width="256" alt="Rosé Pine Moon with KiCad PCB Editor" src="./assets/pcb-rose-pine-moon.png" />
</div>

### Rosé Pine Dawn

<div style="display: flex">
<img width="256" alt="Rosé Pine Dawn with KiCad Schematic Editor" src="./assets/schematic-rose-pine-dawn.png" />
<img width="256" alt="Rosé Pine Dawn with KiCad PCB Editor" src="./assets/pcb-rose-pine-dawn.png" />
</div>

## Contributing

to build the package, run `build.sh`

<!-- BLOOM_BUILD_START -->
This theme was built using [bloom](https://github.com/rose-pine/rose-pine-bloom):

```sh
bloom build template.json --output colors --prefix $ --format rgb
```
<!-- BLOOM_BUILD_END -->
