cmake_minimum_required(VERSION 3.16)
project(ale_dev LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
	set(CMAKE_BUILD_TYPE Release CACHE STRING "Choose the type of build." FORCE)
	set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS
		"Debug" "DebugWithLogs" "Profiling" "Instrumentation" "Release")
endif()

set(ALE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/ale")
set(INTERPRETER_DIR "${CMAKE_CURRENT_SOURCE_DIR}/interpreter")
set(INTERPRETER_TESTS_DIR "${CMAKE_CURRENT_SOURCE_DIR}/interpreter-tests")

add_subdirectory(ale)
add_subdirectory(ale-profiling)
add_subdirectory(ale-tests)
add_subdirectory(interpreter)
add_subdirectory(interpreter-tests)
