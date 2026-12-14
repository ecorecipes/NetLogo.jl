# Evaluation and Benchmarking

The `eval/` directory contains the comparison harness used to test `NetLogo.jl` against the reference Java NetLogo runtime.

The harness includes wrappers for several model families:

- original NetLogo library-style benchmark models,
- class and extension stress models,
- compatibility models derived from public Modeling Commons descriptions and behavior,
- and a growing set of file-backed comparison cases.

## Entry point

Run the harness from the package root:

```bash
julia --project=. eval/run_comparison.jl [mode] [model] [n_reps]
```

Supported modes:

- `julia-only`: quick smoke test of the Julia models without invoking Java NetLogo
- `simple`: single-batch comparison with summary thresholds
- `calibrated`: multi-batch null-calibrated comparison

Examples:

```bash
julia --project=. eval/run_comparison.jl julia-only
julia --project=. eval/run_comparison.jl simple all 50
julia --project=. eval/run_comparison.jl calibrated sir 30
```

## Using the comparison module directly from Julia

```@setup evaluation
using NetLogo

include(joinpath(dirname(dirname(pathof(NetLogo))), "eval", "NetLogoCompare.jl"))
using .NetLogoCompare
```

```@example evaluation
model = SIRModel()
traj = only(NetLogoCompare.run_julia_trajectories(model, [1]))

(length(traj.ticks), sort!(collect(keys(traj.values))))
```

## Java NetLogo and external corpus dependencies

The comparison harness expects a local NetLogo 6.4.0 installation when running `simple` or
`calibrated` comparisons against Java NetLogo. Download NetLogo 6.4.0 from
<https://ccl.northwestern.edu/netlogo/download.shtml> and configure its location via
`ENV["NETLOGO_HOME"]` (or `ENV["NETLOGO_DATA_DIR"]`, or programmatically before calling
comparison functions):

```julia
NetLogoCompare.NETLOGO_DIR[] = "/path/to/NetLogo-6.4.0-64"
```

Most models in `eval/models/` are self-contained. Nine models load external files that are
not distributed in this repository and are configured through environment variables:

- `NETLOGO_DATA_DIR`: optional parent folder containing `ClassModels/`,
  `modelingcommons/`, `NetLogo-dist/NetLogo-6.4.0-64/`, and/or `model-zoo/`.
- `NETLOGO_CLASSMODELS_DIR`: path to the GMU CSS `ClassModels` directory required by the
  six GIS benchmark models (`bomb_scenario`, `diffusion_of_hiv`, `hiking_elevation`,
  `multidrug_resistant`, `rise_of_radicalism`, `sleuth_landuse`).
- `NETLOGO_MODELINGCOMMONS_DIR`: path to downloaded Modeling Commons `.nlogo` archives
  required by the three file-backed models (`daisyworld`, `dla`, `ethnocentrism`).

If an external file is missing, the harness raises a clear error naming the expected
corpus and environment variable.

## Results

Comparison CSVs are written to `eval/results/`. The harness tracks per-model trajectory statistics and also reports speed comparisons between the Julia runtime and the reference Java implementation.

For local iteration, `julia-only` mode is usually the fastest way to smoke-test a benchmark wrapper before involving Java NetLogo.
