help([[
]])

unload("cray-mpich/9.2.0")

local root = "/ncrc/proj/epic/spack-stack/c7/spack-stack-2.1.1/envs/ue-oneapi-2025.3.1/modules"

-- higher priority = searched first; all are ahead of system (unprioritized) paths
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/intel-oneapi-compilers/2025.3.1"), priority=150}
prepend_path{"MODULEPATH", pathJoin(root, "cray-mpich/9.2.0/gcc/16.1.0"), priority=140}
prepend_path{"MODULEPATH", pathJoin(root, "intel-oneapi-compilers/2025.3.1"), priority=130}
prepend_path{"MODULEPATH", pathJoin(root, "gcc/16.1.0"), priority=120}
prepend_path{"MODULEPATH", pathJoin(root, "Core"), priority=110}

local stack_oneapi_ver=os.getenv("stack_oneapi_ver") or "2025.3.1"
local stack_cray_mpich_ver=os.getenv("stack_cray_mpich_ver") or "9.2.0"
local Core_ver=os.getenv("Core_ver") or "26.06"
local grads_ver=os.getenv("grads_ver") or "2.2.3"

load(pathJoin("stack-intel-oneapi-compilers", stack_oneapi_ver))
load(pathJoin("stack-cray-mpich", stack_cray_mpich_ver))
-- The Core module add modules that were populated following a system upgrade in November 2024 (including GrADS)
load(pathJoin("Core", Core_ver))
load(pathJoin("grads", grads_ver))

load("common-run")
unload("cray-libsci")

whatis("Description: GSI Monitoring run-time environment on GaeaC7.intel")
