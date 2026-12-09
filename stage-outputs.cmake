if(NOT SDK_DIR OR NOT STORAGE_PROFILE_DIR)
    message(FATAL_ERROR "SDK_DIR and STORAGE_PROFILE_DIR are required")
endif()

file(MAKE_DIRECTORY "${STORAGE_PROFILE_DIR}/include")
file(MAKE_DIRECTORY "${STORAGE_PROFILE_DIR}/library")
file(MAKE_DIRECTORY "${STORAGE_PROFILE_DIR}/binary")

# Stage headers
foreach(header IN ITEMS zlib.h zconf.h)
    if(EXISTS "${SDK_DIR}/include/${header}")
        file(COPY_FILE "${SDK_DIR}/include/${header}" "${STORAGE_PROFILE_DIR}/include/${header}")
    endif()
endforeach()

# Stage import library
if(MSVC)
    if(EXISTS "${SDK_DIR}/lib/zlib.lib")
        file(COPY_FILE "${SDK_DIR}/lib/zlib.lib" "${STORAGE_PROFILE_DIR}/library/zlib.lib")
    endif()
else()
    if(EXISTS "${SDK_DIR}/lib/libzlib.dll.a")
        file(COPY_FILE "${SDK_DIR}/lib/libzlib.dll.a" "${STORAGE_PROFILE_DIR}/library/libzlib.dll.a")
    endif()
endif()

# Stage runtime DLL and Debug PDB (matching package name: zlib.dll / zlib.pdb)
if(EXISTS "${SDK_DIR}/bin/zlib.dll")
    file(COPY_FILE "${SDK_DIR}/bin/zlib.dll" "${STORAGE_PROFILE_DIR}/binary/zlib.dll")
endif()
if(EXISTS "${SDK_DIR}/bin/zlib.pdb")
    file(COPY_FILE "${SDK_DIR}/bin/zlib.pdb" "${STORAGE_PROFILE_DIR}/binary/zlib.pdb")
endif()
