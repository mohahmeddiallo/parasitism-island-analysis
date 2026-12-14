# Parasitism island analysis configuration

This repository contains the study-specific configuration and launch wrapper
for running the Parasitism Island Detection pipeline. The pipeline itself is
maintained separately at
[Vicky-Hunt-Lab/Parasitism-Island-Detection](https://github.com/Vicky-Hunt-Lab/Parasitism-Island-Detection).

## Contents

- `config_300724.yml` — species tree, genome and annotation paths, and expression
  datasets used for the `SRattiClusterRun_300724` analysis.
- `piPipeline.sh` — SLURM job wrapper that invokes
  the installed `parasitismIslandPipeline.py` entry point with that config.

## Inputs and outputs

The YAML config references genome FASTA files, annotations, and expression data
under `Rhabditophanes/`, `Sratti/`, and `Sstercoralis/`. Those datasets are not
included here. The paths are relative to the run directory, so recreate the
expected directory layout or edit the configuration for your environment.

The script submits a 40-core SLURM job. It looks for
`parasitismIslandPipeline.py` on `PATH` by default; set
`PI_PIPELINE_ENTRYPOINT` to its full path if it is installed elsewhere. Review
cluster resources, input paths, and output location before running. Outputs are
produced by the external pipeline and should be kept out of this repository.

## Software

Install and configure the upstream Parasitism Island Detection pipeline and its
dependencies as documented by that project. This repository does not currently
pin the pipeline revision or dependency versions; record the commit and software
versions used for each analysis to support reproducibility.

## Running

From a directory containing the input data tree expected by the config, submit
the wrapper with your site's scheduler, or invoke the upstream Python entry
point directly with `config_300724.yml`. Confirm that the input files and
pipeline installation are available on the compute nodes. If the entry point
is not on `PATH`, export `PI_PIPELINE_ENTRYPOINT` to its installed path before
submitting the job.

## Data and privacy

Do not commit genome or transcriptome data, large outputs, credentials, or data
that cannot be redistributed. Share accessions or a data manifest when public
data sources are available.
