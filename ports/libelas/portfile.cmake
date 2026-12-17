vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO kou1okada/libelas
    REF 862ee4ef30a070753e9b92965855562a4482da05
    SHA512 00e25074e1bd465f1a1356425c2e7c0e7c746b7db17c20a049b3e121fd5631f559a6c7fe1db0d2d4800501d1146d7a8f9387caf89da2ab469f86e0a9a8a33851
    HEAD_REF master
)

file(COPY "${CMAKE_CURRENT_LIST_DIR}/CMakeLists.txt" DESTINATION "${SOURCE_PATH}")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/elasConfig.cmake.in" DESTINATION "${SOURCE_PATH}/cmake")

# Current MSVC already defines these in stdint.h, which the SSE headers include.
set(libelas_msvc_stdint [=[
#ifndef _MSC_VER
  #include <stdint.h>
#else
  typedef __int8            int8_t;
  typedef __int16           int16_t;
  typedef __int32           int32_t;
  typedef __int64           int64_t;
  typedef unsigned __int8   uint8_t;
  typedef unsigned __int16  uint16_t;
  typedef unsigned __int32  uint32_t;
  typedef unsigned __int64  uint64_t;
#endif]=])
foreach(libelas_header IN ITEMS src/elas.h src/descriptor.h src/filter.h src/filter.cpp src/matrix.h src/timer.h)
    vcpkg_replace_string("${SOURCE_PATH}/${libelas_header}" "${libelas_msvc_stdint}" "#include <stdint.h>")
endforeach()

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")
vcpkg_cmake_install()
vcpkg_copy_pdbs()
vcpkg_cmake_config_fixup(PACKAGE_NAME elas CONFIG_PATH share/elas)

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/share")

if(EXISTS "${SOURCE_PATH}/README.TXT")
    vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/README.TXT")
endif()
