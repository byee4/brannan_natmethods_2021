# Replacement for the retired 'module load sailor/1.1.0' (TSCC1 modulefile .yeolab/sailor/1.1.0).
# Puts the same pinned tools on PATH from their existing installs under /tscc/projects/ps-yeolab4/software:
#   SAILOR 1.1.0 (wf/cwl/bin), sailor-1.1.0 conda env (python 2.7), samtools 1.3.1, bcftools 1.2,
#   cwltool 1.0.20180306140409, node 10.8.0.
# Usage: source sailor-1.1.0_env.sh; ./<barcode>.json   (json has '#!/usr/bin/env SAILOR')
SW=/tscc/projects/ps-yeolab4/software
export SAILOR_HOME=${SW}/sailor/1.1.0
export PATH=${SAILOR_HOME}/wf:${SAILOR_HOME}/cwl:${SAILOR_HOME}/bin:${SW}/yeolabconda3/envs/sailor-1.1.0/bin:${SW}/yeolabconda3/envs/samtools-1.3.1/bin:${SW}/eclipconda/envs/bcftools-1.2/bin:${SW}/eclipconda/envs/node-10.8.0/bin:${PATH}
# cwltool's console script has a stale '#!/projects/...' shebang; call it through its env's python.
cwltool() { /tscc/projects/ps-yeolab4/software/eclipconda/envs/cwltool-1.0.20180306140409/bin/python /tscc/projects/ps-yeolab4/software/eclipconda/envs/cwltool-1.0.20180306140409/bin/cwltool "$@"; }
export -f cwltool
