# `prismatique` job on Fir

This repository contains, more or less, a minimal example for submitting jobs on
the Fir server that execute commands that use the `prismatique` library.

Below we describe the files in this repository.

## ./job.py

This Python script contains the main steps of your SLURM job to be executed on
Fir. This particular script generates a set of potential slices using
`prismatique`.

## ./data/atomic_coords.xyz

This is an input data file that stores the atomic coordinates of the model of
the sample for which to generate the potential slices. This file is required
required to execute the file `./job.py` successfully.

## ./data/sim_param_generator_output/multislice_stem_sim_params.json

This is an input data file that stores multislice simulation parameters. Only a
subset of these parameters are actually used to generate potential slices. This
file is required required to execute the file `./job.py` successfully.

## ./env_setup_for_slurm_jobs.sh

This script will create a virtual environment, then activate it within the
current shell, and then install the `prismatique` library within said
environment. This script should only be executed via the batch script
`./prepare_and_submit_slurm_job.sh`

## ./prepare_and_submit_slurm_job.sh

This is the batch script that is responsible for preparing and submitting a
SLURM job that: creates a virtual environment; activates said environment;
installs `prismatique`; then executes the Python script `./job.py`, i.e. the
main steps of the SLURM job. The correct form of the command to run this script
is:

 sbatch prepare_and_submit_slurm_job.sh

Users can modify the `SBATCH` options according to their needs. For instance,
one might want to add the line `#SBATCH --mail-user=<your_email_address>`, where
`<your_email_address>` is your email address. By adding this line, you would
receive emails notifying you when job execution starts and finishes. Users may
need to modify the variables ``path_to_env_setup_script`` and
``path_to_python_script`` therein when adapting the files in this repository for
their own applications. See the comments in the batch script for more details.

## ./.gitignore

This file specifies intentionally untracked files that `git` should ignore. This
file is not used at all for submitting SLURM jobs.