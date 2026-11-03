# CMakeLibTemplate

CMakeLibTemplate is a ready-to-use template for building C++ libraries with `CMake`. It provides a clear directory structure, sensible CMake configuration, and best practices out of the box, so you can focus on writing your library code instead of build plumbing.

## Features

* **Library build (static or shared):** controlled with the standard `BUILD_SHARED_LIBS` variable.
* **Examples:** example code that links against your library.
* **Tests using Google Test:** unit tests with automatic test discovery via CTest.
* **Documentation using Doxygen:** with the [doxygen-awesome](https://github.com/jothepro/doxygen-awesome-css) theme.
* **Install & package:** `find_package()` support through an installed/exported CMake package.
* **On-demand dependencies:** dependencies are declared once and fetched only when actually needed.

## Project layout

```
CMakeLibTemplate/
├── CMakeLists.txt          # Top-level project configuration
├── CMakePresets.json       # Configure/build/test presets
├── cmake/
│   ├── FetchDependencies.cmake   # Dependency declarations (FetchContent)
│   └── CMakeLibTemplateConfig.cmake.in   # Package config template
├── lib/                    # The library
│   ├── CMakeLists.txt
│   ├── include/            # Public headers
│   └── source/             # Implementation files
├── tests/                  # One executable + one test file each
├── examples/               # One executable each
└── doc/                    # Doxygen documentation
```

## How to use

1. Clone the repository.
2. Rename the project:
   * Replace all instances of `CMakeLibTemplate` with your project name.
   * Replace `qlm` with your namespace (`lib/CMakeLists.txt`).
3. Add your sources in `lib/source/` and headers in `lib/include/`.
4. Add a test file and/or an example file — each `*.cpp` file is turned into its own executable with the same name automatically (e.g. `tests/test0.cpp` → target `test0`).

## Options configuration

| Option | Default | Description |
| --- | --- | --- |
| `CMakeLibTemplate_BUILD_TESTING` | `ON` | Build tests (requires an available test framework) |
| `CMakeLibTemplate_BUILD_EXAMPLES` | `ON` | Build examples |
| `CMakeLibTemplate_BUILD_DOC` | `ON` | Register the documentation target |
| `BUILD_SHARED_LIBS` | `OFF` | Build the library as `SHARED` instead of `STATIC` |

## Build & targets

### Configure 
    $ cmake -S <source_dir> -B <build_dir>

You can use `presets`

    $ cmake -S <source_dir> --preset <preset_name>

To know the existing presets

    $ cmake -S <source_dir> --list-presets

Available presets:

| Preset | Generator | Mode |
| --- | --- | --- |
| `gnu_release` / `gnu_debug` | MinGW Makefiles | Release / Debug |
| `msvc_release` / `msvc_debug` | Visual Studio 17 2022 | Release / Debug |
### Build
    $ cmake --build <build_dir>

or with a preset

    $ cmake --build <build_dir> --preset <preset_name>

### Install
    $ cmake --install <build_dir> --prefix <install_dir>

### Generate Documentations
    $ cmake --build <build_dir> --target documentation

### Running Tests
#### Run a specific test
    $ cmake --build <build_dir> --target Test_<test_name>

#### Run all tests
    $ ctest --test-dir <build_dir>

#### Examples
    $ cmake --build <build_dir> --target Example_<example_name>

## Adding dependencies

Dependencies are managed with `FetchContent` in `cmake/FetchDependencies.cmake`. This file is included once by the top-level `CMakeLists.txt`, and declares all dependencies **without downloading anything**. A dependency is only fetched and built when one of the subdirectories explicitly requests it with `FetchContent_MakeAvailable()` — so a library-only build (`CMakeLibTemplate_BUILD_TESTING=OFF`) never downloads the test framework.

To add a new dependency, declare it inside `cmake/FetchDependencies.cmake`:

```cmake
FetchContent_Declare(
  json
  GIT_REPOSITORY https://github.com/nlohmann/json.git
  GIT_TAG        v3.11.3
)
```

and make it available on demand where it is needed, e.g. in `lib/CMakeLists.txt` or `tests/CMakeLists.txt`:

```cmake
FetchContent_MakeAvailable(json)
target_link_libraries(${PROJECT_NAME} PRIVATE nlohmann_json::nlohmann_json)
```

## Consuming the installed library

After `cmake --install`, downstream projects can use the library through `find_package()`:

```cmake
find_package(CMakeLibTemplate 1.0 REQUIRED)
target_link_libraries(my_app PRIVATE qlm::CMakeLibTemplate)
```

The library can also be consumed directly as a subdirectory or via `FetchContent` without installing:

```cmake
FetchContent_Declare(
  CMakeLibTemplate
  GIT_REPOSITORY https://github.com/<user>/<repo>.git
  GIT_TAG        v1.0.0
)
FetchContent_MakeAvailable(CMakeLibTemplate)

target_link_libraries(my_app PRIVATE qlm::CMakeLibTemplate)
```

When consumed this way, tests, examples, and documentation are not built by default — only the library itself.
