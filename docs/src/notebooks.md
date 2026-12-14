# Interactive Pluto Notebooks

The `vignettes/` directory contains **156 interactive [Pluto.jl](https://plutojl.org/)
notebooks**, one for each benchmark model in `eval/models/`. Each notebook wraps its model
in a live browser-based NetLogo-style interface (via [`pluto_gui`](@ref) and
`vignettes/_support.jl`) with **setup**, **go once**, and **go** buttons, tick and global
monitors, live plots of tracked globals, and parameter sliders.

## Prerequisites and launching a notebook

`Pluto` is not a runtime dependency of `NetLogo.jl` itself; install it into your global
Julia environment (or a dedicated notebook environment) once:

```julia
julia> using Pkg
julia> Pkg.add("Pluto")
```

Then start Pluto from the root of a local `NetLogo.jl` clone and open any notebook under
`vignettes/<model>/<model>.jl` — for example, the Ants foraging model:

```bash
julia --project=. -e 'using Pluto; Pluto.run(notebook = "vignettes/ants/ants.jl")'
```

Or launch the Pluto file picker and browse to `vignettes/`:

```bash
julia --project=. -e 'using Pluto; Pluto.run()'
```

Inside each notebook, changing the `<model>_seed` cell tears down the previous local GUI
server cleanly and starts a fresh session with the new random seed.

## Discovering all 156 notebooks

The notebooks are generated from the model registry in `eval/models/` via
`vignettes/generate_vignettes.jl`. You can list every available model key from Julia:

```julia
include("vignettes/_support.jl")
keys = NetLogoVignetteSupport.benchmark_model_keys()
length(keys)  # 156
```

Representative self-contained notebooks (no external data required):

- **Classic ecology & spatial ABMs**: `vignettes/ants/ants.jl`, `vignettes/fire/fire.jl`,
  `vignettes/wolfsheep/wolfsheep.jl`, `vignettes/flocking/flocking.jl`,
  `vignettes/grassbrushtrees/grassbrushtrees.jl`, `vignettes/crop_rotation/crop_rotation.jl`,
  `vignettes/fungal_bioremediation/fungal_bioremediation.jl`
- **Epidemiology & contagion**: `vignettes/sir/sir.jl`, `vignettes/virus/virus.jl`,
  `vignettes/contagion_si/contagion_si.jl`, `vignettes/contagion_sir/contagion_sir.jl`,
  `vignettes/lassa_virus/lassa_virus.jl`, `vignettes/minimal_sis/minimal_sis.jl`
- **Social, economic & network models**: `vignettes/schelling/schelling.jl`,
  `vignettes/segregation/segregation.jl`, `vignettes/el_farol/el_farol.jl`,
  `vignettes/axelrod_cultural/axelrod_cultural.jl`, `vignettes/opinion_bc/opinion_bc.jl`,
  `vignettes/diffusion_network/diffusion_network.jl`
- **Physics & cellular automata**: `vignettes/ising/ising.jl`,
  `vignettes/diffusion/diffusion.jl`, `vignettes/brians_brain/brians_brain.jl`,
  `vignettes/life/life.jl`, `vignettes/sand/sand.jl`

## Optional external data corpora

**147 of the 156 notebooks are completely self-contained** and run immediately with no
external files. The remaining 9 notebooks load third-party GIS rasters/shapefiles or
original `.nlogo` source files that cannot be redistributed in this repository:

| Models | External corpus | Environment variable |
|---|---|---|
| `bomb_scenario`, `diffusion_of_hiv`, `hiking_elevation`, `multidrug_resistant`, `rise_of_radicalism`, `sleuth_landuse` | GMU CSS `ClassModels` GIS data | `NETLOGO_CLASSMODELS_DIR` (or `NETLOGO_DATA_DIR/ClassModels`) |
| `daisyworld`, `dla`, `ethnocentrism` | Modeling Commons `.nlogo` archives (`1420-daisyworld`, `1358-dla`, `1478-ethnocentrism`) | `NETLOGO_MODELINGCOMMONS_DIR` (or `NETLOGO_DATA_DIR/modelingcommons`) |

In addition, `vignettes/_support.jl` can optionally extract extra slider metadata from
local copies of the NetLogo 6.4.0 models library (`NETLOGO_HOME` or `NETLOGO_MODELS_DIR`)
or `model-zoo` (`NETLOGO_MODEL_ZOO_DIR` or `NETLOGO_DATA_DIR/model-zoo`); when those
environment variables are unset, notebooks use built-in interface defaults automatically.

Set `NETLOGO_DATA_DIR` to a parent directory containing any downloaded corpora, or set
the individual variables above, before launching Pluto:

```bash
export NETLOGO_DATA_DIR="/path/to/netlogo-corpora"
julia --project=. -e 'using Pluto; Pluto.run(notebook = "vignettes/hiking_elevation/hiking_elevation.jl")'
```
