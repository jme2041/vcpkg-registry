vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO jme2041/maggie
    REF v0.1.0.0
    SHA512 0c7769fc008c12ef85329377b423fc6718397925b84dfe1aee900211585590d94c3ea93b43f68c32aedbf22d9862032be71cc91e24747ccbab60bef93304f3fd
    HEAD_REF main)

vcpkg_cmake_configure(SOURCE_PATH "${SOURCE_PATH}")

vcpkg_cmake_install()

vcpkg_cmake_config_fixup(PACKAGE_NAME "maggie")

file(REMOVE_RECURSE "${CURRENT_PACKAGES_DIR}/debug/include")
vcpkg_install_copyright(FILE_LIST "${SOURCE_PATH}/LICENSE.txt")
file(
    INSTALL "${CMAKE_CURRENT_LIST_DIR}/usage"
    DESTINATION "${CURRENT_PACKAGES_DIR}/share/${PORT}")
