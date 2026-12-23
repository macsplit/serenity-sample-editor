cmake_minimum_required(VERSION 3.25)
project(SampleEditor LANGUAGES CXX)

if (NOT CMAKE_SYSTEM_NAME STREQUAL "SerenityOS")
    message(FATAL_ERROR "SampleEditor only builds for SerenityOS; use ./package.sh")
endif()

if (NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

# Match the options SerenityOS builds its own userland with where they affect AK and the system headers.
set(CMAKE_CXX_STANDARD 26)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)
add_compile_options(-Wall -Wextra -Wno-literal-suffix -Wno-psabi -fno-exceptions)

add_executable(SampleEditor
    Source/SampleFile.cpp
    Source/SampleBlock.cpp
    Source/SampleDocument.cpp
    Source/SamplePainter.cpp
    Source/SampleEditorPalette.cpp
    Source/SampleWidget.cpp
    Source/MainWidget.cpp
    Source/main.cpp
)

# Generated IPC endpoint headers (<AudioServer/AudioClientEndpoint.h> and friends) are installed below these.
target_include_directories(SampleEditor SYSTEM PRIVATE
    ${CMAKE_SYSROOT}/usr/include/Services
    ${CMAKE_SYSROOT}/usr/include/Userland/Services
)

target_link_libraries(SampleEditor PRIVATE
    main gui gfx audio desktop config filesystemaccessclient filesystem
    ipc threading url core corebasic coreminimal
)

install(TARGETS SampleEditor RUNTIME DESTINATION bin)
