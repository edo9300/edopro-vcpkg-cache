# Barely modified from the original vcpkg discord-rpc portfile

include(vcpkg_common_functions)

vcpkg_from_github(
    OUT_SOURCE_PATH SOURCE_PATH
    REPO edo9300/discord-rpc
    REF eeedcfced6751b4025100bbc89808f2987d48934
    SHA512 253094644a31dd9253b155f96408cd1e7adbb502ab5382cce2acf52b70bcdbe72a8915a658f3d39f5d0a7e4c4120f6fb2939b1f334ed1597ff0044c0654a1bbb
    HEAD_REF master
    PATCHES disable-downloading.patch
)

string(COMPARE EQUAL "${VCPKG_CRT_LINKAGE}" "static" STATIC_CRT)
file(REMOVE_RECURSE ${SOURCE_PATH}/thirdparty)

vcpkg_configure_cmake(
    SOURCE_PATH ${SOURCE_PATH}
    PREFER_NINJA
    OPTIONS
        -DUSE_STATIC_CRT=${STATIC_CRT}
        -DBUILD_EXAMPLES=OFF
        -DRAPIDJSONTEST=TRUE
        -DRAPIDJSON=${CURRENT_INSTALLED_DIR}
)

if(EXISTS ${SOURCE_PATH}/thirdparty)
    message(FATAL_ERROR "The source directory should not be modified during the build.")
endif()

vcpkg_install_cmake()

file(REMOVE_RECURSE ${CURRENT_PACKAGES_DIR}/debug/include)

# Copy copyright information
file(INSTALL "${SOURCE_PATH}/LICENSE" DESTINATION "${CURRENT_PACKAGES_DIR}/share/discord-rpc-payload" RENAME "copyright")

vcpkg_copy_pdbs()
vcpkg_fixup_pkgconfig()
