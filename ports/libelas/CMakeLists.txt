cmake_minimum_required(VERSION 3.15)
project(libelas VERSION 20150630 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

add_library(elas
    src/descriptor.cpp
    src/elas.cpp
    src/filter.cpp
    src/matrix.cpp
    src/triangle.cpp)
add_library(elas::elas ALIAS elas)
set_target_properties(elas PROPERTIES WINDOWS_EXPORT_ALL_SYMBOLS ON)

target_include_directories(elas PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/src>
    $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>)

if(MSVC)
    target_compile_definitions(elas PRIVATE _CRT_SECURE_NO_WARNINGS)
    target_compile_options(elas PRIVATE /bigobj)
else()
    target_compile_options(elas PRIVATE -msse3)
endif()

install(TARGETS elas EXPORT elasTargets
        ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
        RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
install(FILES src/elas.h DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
install(EXPORT elasTargets NAMESPACE elas:: DESTINATION share/elas)

configure_package_config_file(
    ${CMAKE_CURRENT_SOURCE_DIR}/cmake/elasConfig.cmake.in
    ${CMAKE_CURRENT_BINARY_DIR}/elasConfig.cmake
    INSTALL_DESTINATION share/elas)
install(FILES ${CMAKE_CURRENT_BINARY_DIR}/elasConfig.cmake DESTINATION share/elas)
