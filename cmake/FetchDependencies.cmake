# MakeAvailable <dependency_name> after including this file to fetch it on demand.
# Only targets that actually call MakeAvailable download/build the dependency.

include(FetchContent)

####################################### Fetch googletest #######################################
FetchContent_Declare(
  googletest
  GIT_REPOSITORY https://github.com/google/googletest.git
  GIT_SHALLOW    TRUE
  GIT_TAG        v1.17.0
)
# For Windows: Prevent overriding the parent project's compiler/linker settings
set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
# Disable googletest's own install rules so they don't pollute the project install
set(INSTALL_GTEST OFF CACHE BOOL "" FORCE)

####################################### other libraries #######################################
