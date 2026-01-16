vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jme2041/treasure
    REF v0.1.0.0
    SHA512 e2fba4e6abdd1ae19be1c1c460822965567a954fad103efa38d15cb8339d55cd8f9b20ebfec35db2c4efb72cb1a5b547ec0352dc9e4389c1b33606565e1c0efc
    HEAD_REF main)

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME "treasure")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
file(
    INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage"
    DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
