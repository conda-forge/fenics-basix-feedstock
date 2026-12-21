#!/bin/bash
cd cpp

# conda-forge's libc++ provides std::to_chars even on older macOS targets.
if [[ "$target_platform" == osx-* ]]; then
  export CXXFLAGS="${CXXFLAGS} -D_LIBCPP_DISABLE_AVAILABILITY"
fi

export CMAKE_BUILD_PARALLEL_LEVEL=${CPU_COUNT}

# explicitly link cblas, since FindBLAS doesn't cover it,
# but it's needed when building against netlib
cmake \
  ${CMAKE_ARGS} \
  -DCMAKE_BUILD_TYPE=Release \
  -B build-dir \
  -DCMAKE_INSTALL_PREFIX="$PREFIX" \
  -DBLA_VENDOR="Generic" \
  -DBLAS_LIBRARIES="$PREFIX/lib/libblas${SHLIB_EXT};$PREFIX/lib/libcblas${SHLIB_EXT}" \
  -S .
cmake --build build-dir
cmake --install build-dir
