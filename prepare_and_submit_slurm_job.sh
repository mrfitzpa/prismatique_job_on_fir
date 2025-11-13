#!/bin/bash
# -*- coding: utf-8 -*-
# Copyright 2025 Matthew Fitzpatrick.
#
# This program is free software: you can redistribute it and/or modify it under
# the terms of the GNU General Public License as published by the Free Software
# Foundation, version 3.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
# FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <https://www.gnu.org/licenses/gpl-3.0.html>.



# The current script prepares and submits a SLURM job that executes a Python
# script with the basename ``job.py``. To execute this script as intended,
# change into the directory containing the current script, and run
#
#   sbatch prepare_and_submit_slurm_job.sh
#
# See comments below to determine whether you need to modify any of the
# variables in this script.



# See the page ``https://slurm.schedmd.com/sbatch.html`` for a full description
# of all ``sbatch`` options. Also, see the page
# ``https://docs.alliancecan.ca/wiki/Allocations_and_compute_scheduling#Ratios_in_bundles``
# for recommended values of the ``sbatch`` options ``--cpu-per-task`` and
# ``--mem``. In particular, look at the column "Recommended per GPU" in the
# second table. For example, when requesting one instance of ``H100-2g.20gb``,
# it is recommended that users set ``--cpu-per-task=3`` and ``--mem=70G``.

#SBATCH --job-name=run_job
#SBATCH --nodes=1
#SBATCH --cpus-per-task=1
#SBATCH --gpus-per-node=nvidia_h100_80gb_hbm3_1g.10gb:1
#SBATCH --mem=35G
#SBATCH --time=00-00:59
#SBATCH --mail-type=ALL



# Setup the Python virtual environment used to execute the Python script. Note
# that the environment will be created at
# ``${SLURM_TMPDIR}/tempenv``. Computations will generally run faster when you
# create virtual environment on the node-local storage, i.e. within
# ``${SLURM_TMPDIR}``. It is also generally a good idea to handle most file I/O
# operations there too. See the following link for more details:
# https://docs.alliancecan.ca/wiki/Using_node-local_storage.
#
# Note that for your own applications, you may need to modify the variable
# ``path_to_env_setup_script`` depending on whether or not the script used to
# setup your virtual environment is in a directory other than the current
# working directory.
path_to_env_setup_script=./env_setup_for_slurm_jobs.sh
path_to_virtual_env=${SLURM_TMPDIR}/tempenv
source ${path_to_env_setup_script} ${path_to_virtual_env}



# Execute the Python script. Note that for your own applications, you may need
# to modify the variable ``path_to_python_script`` depending on whether or not
# the script is in a directory other than the current working directory, and/or
# a basename different from ``job.py``.
path_to_python_script=./job.py
python ${path_to_python_script}
python_script_exit_code=$?

if [ "${python_script_exit_code}" != 0 ];
then
    msg="\n\n\nThe slurm job terminated early with at least one error. "
    msg=${msg}"See traceback for details.\n\n\n"
    echo -e ${msg}
    exit 1
fi
