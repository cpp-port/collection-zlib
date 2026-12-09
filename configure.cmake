include("${SETTINGS_FILE}")

if(PHASE STREQUAL "configure")
    file(MAKE_DIRECTORY "${BINARY_DIR}")
    set(override_file "${BINARY_DIR}/normalize-zlib-output.cmake")
    file(WRITE "${override_file}" [=[
function(_normalize_zlib_output_name)
    if(TARGET zlib)
        set_target_properties(zlib PROPERTIES
            OUTPUT_NAME "zlib"
            RUNTIME_OUTPUT_NAME "zlib"
            ARCHIVE_OUTPUT_NAME "zlib"
            DEBUG_POSTFIX ""
            RELEASE_POSTFIX ""
            SUFFIX ".dll")
    endif()
endfunction()
cmake_language(DEFER CALL _normalize_zlib_output_name)
]=])
    set(configure_args
        -G Ninja
        "-DCMAKE_BUILD_TYPE=${CMAKE_BUILD_TYPE}"
        "-DCMAKE_INSTALL_PREFIX=${ZLIB_INSTALL_DIR}"
        "-DCMAKE_PROJECT_zlib_INCLUDE=${override_file}"
        "-DZLIB_BUILD_EXAMPLES=OFF"
        "-DBUILD_SHARED_LIBS=ON")
    if(CMAKE_C_COMPILER)
        list(APPEND configure_args "-DCMAKE_C_COMPILER=${CMAKE_C_COMPILER}")
    endif()
    if(CMAKE_RC_COMPILER)
        list(APPEND configure_args "-DCMAKE_RC_COMPILER=${CMAKE_RC_COMPILER}")
    endif()
    if(CMAKE_MAKE_PROGRAM)
        list(APPEND configure_args "-DCMAKE_MAKE_PROGRAM=${CMAKE_MAKE_PROGRAM}")
    endif()
    if(MSVC)
        if(CMAKE_BUILD_TYPE STREQUAL "Debug")
            list(APPEND configure_args "-DCMAKE_C_FLAGS_DEBUG=/MDd /Zi /Ob0 /Od /RTC1")
            list(APPEND configure_args "-DCMAKE_SHARED_LINKER_FLAGS_DEBUG=/DEBUG")
        else()
            list(APPEND configure_args "-DCMAKE_C_FLAGS_RELEASE=/MD /O2 /Ob2 /DNDEBUG")
        endif()
    endif()
    execute_process(
        COMMAND "${CMAKE_COMMAND}" -S "${SOURCE_DIR}" -B "${BINARY_DIR}" ${configure_args}
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "zlib configure failed with exit code ${result}")
    endif()
elseif(PHASE STREQUAL "build")
    execute_process(
        COMMAND "${CMAKE_COMMAND}" --build "${BINARY_DIR}" --parallel "${ZLIB_JOBS}"
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "zlib build failed with exit code ${result}")
    endif()
elseif(PHASE STREQUAL "install")
    execute_process(
        COMMAND "${CMAKE_COMMAND}" --install "${BINARY_DIR}"
        RESULT_VARIABLE result)
    if(NOT result EQUAL 0)
        message(FATAL_ERROR "zlib install failed with exit code ${result}")
    endif()

    # Ensure zlib.pdb (Debug) is copied beside zlib.dll in bin/.
    if(MSVC)
        if(EXISTS "${BINARY_DIR}/zlib.pdb")
            file(COPY_FILE "${BINARY_DIR}/zlib.pdb" "${ZLIB_INSTALL_DIR}/bin/zlib.pdb")
        endif()
    elseif(MINGW)
        foreach(candidate IN ITEMS "libzlib.dll.a" "libz.dll.a")
            if(EXISTS "${ZLIB_INSTALL_DIR}/lib/${candidate}")
                if(NOT candidate STREQUAL "libzlib.dll.a")
                    file(COPY_FILE "${ZLIB_INSTALL_DIR}/lib/${candidate}" "${ZLIB_INSTALL_DIR}/lib/libzlib.dll.a")
                endif()
                break()
            endif()
        endforeach()
    endif()
else()
    message(FATAL_ERROR "Unknown PHASE: ${PHASE}")
endif()
