# ale-dev
A series of scripts for a better organization of ALE ecosystem

## Unified CMake build

Configure a build directory at the repository root, selecting the desired build
mode:

```sh
cmake -S . -B build-debug -DCMAKE_BUILD_TYPE=Debug
```

Build every project with `cmake --build build-debug`, or build a project and
its dependencies from its generated subdirectory. For example:

```sh
cd build-debug/interpreter-tests
make
```
