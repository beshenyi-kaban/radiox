cmake_minimum_required(VERSION 3.18)
project(radiox LANGUAGES Fortran VERSION 0.4.2)

set(CMAKE_Fortran_STANDARD 2008)
set(CMAKE_Fortran_MODULE_DIRECTORY ${CMAKE_BINARY_DIR}/mod)

if(NOT CMAKE_BUILD_TYPE)
  set(CMAKE_BUILD_TYPE Release)
endif()

set(CMAKE_Fortran_FLAGS_RELEASE "-O2 -ffree-line-length-none")
set(CMAKE_Fortran_FLAGS_DEBUG   "-O0 -g -fcheck=all -fbacktrace")

set(SRC
  src/radiox_kinds.f90
  src/radiox_constants.f90
  src/radiox_quadrature.f90
  src/radiox_legendre.f90
  src/radiox_planck.f90
  src/radiox_rayleigh.f90
  src/radiox_mie.f90
  src/radiox_brdf.f90
  src/radiox_atmosphere.f90
  src/radiox_gas.f90
  src/radiox_delta_m.f90
  src/radiox_disort.f90
  src/radiox_solver.f90
  src/radiox.f90)

add_library(radiox STATIC ${SRC})
target_include_directories(radiox PUBLIC ${CMAKE_BINARY_DIR}/mod)

option(RADIOX_BUILD_TESTS "Build unit tests" ON)
option(RADIOX_BUILD_EXAMPLES "Build examples" ON)

if(RADIOX_BUILD_EXAMPLES)
  foreach(ex clearsky thermal_ir aerosol_load)
    add_executable(${ex} examples/${ex}.f90)
    target_link_libraries(${ex} PRIVATE radiox)
  endforeach()
endif()

if(RADIOX_BUILD_TESTS)
  enable_testing()
  foreach(t planck quadrature rayleigh legendre disort)
    add_executable(test_${t} tests/test_${t}.f90)
    target_link_libraries(test_${t} PRIVATE radiox)
    add_test(NAME test_${t} COMMAND test_${t})
  endforeach()
endif()
