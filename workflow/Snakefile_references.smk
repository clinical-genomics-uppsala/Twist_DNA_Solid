# vim: syntax=python tabstop=4 expandtab
# coding: utf-8

__author__ = "Jonas A"
__copyright__ = "Copyright 2021, Jonas A"
__email__ = "jonas.almlof@igp.uu.se"
__license__ = "GPL-3"

# Reference workflow structure is documented in workflow/manifest.yaml.

include: "rules/common_references.smk"
include: "rules/result_files_references.smk"

rule all:
    input:
        unpack(compile_output_list),

report: "report/workflow.rst"

# Reusable hydra module for reference asset generation.
module references:
    snakefile:
        get_module_snakefile(config, "hydra-genetics/references", path="workflow/Snakefile", tag=config["modules"]["references"])
    config:
        config

use rule * from references as references_*
