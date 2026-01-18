cmake_minimum_required(VERSION 3.16)
project(toy LANGUAGES CXX)

message("PROJECT NAME is " ${PROJECT_NAME})
set(CMAKE_CXX_COMPILER clang++)
set(CMAKE_C_COMPILER clang)

# set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -static")

# 设置 C++ 标准
set(CMAKE_CXX_STANDARD 11)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 导出 compile_commands.json，方便 clangd / coc.nvim
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
# set(BUILD_SHARED_LIBS OFF)   # 告诉 CMake 使用静态库

# 默认构建类型（可通过 -DCMAKE_BUILD_TYPE=Release 覆盖）
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Debug CACHE STRING
        "Choose the build type: Debug, Release, RelWithDebInfo, MinSizeRel"
        FORCE)
endif()

if(CMAKE_BUILD_TYPE STREQUAL "Debug")
    add_compile_definitions(BUILD_DEBUG)
    message("================= building debug =====================")
elseif(CMAKE_BUILD_TYPE STREQUAL "Release")
    add_compile_definitions(BUILD_RELEASE)
endif()

message("Src dir is ${CMAKE_SOURCE_DIR}")

# 线程库
find_package(Threads REQUIRED)

# 包含目录
include_directories(${CMAKE_SOURCE_DIR}/inc)

# 查找源文件
file(GLOB_RECURSE SOURCES ${CMAKE_SOURCE_DIR}/src/*.cpp)

# 可执行文件输出目录（根据 Debug/Release 区分）
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin/${CMAKE_BUILD_TYPE})

# 定义可执行文件
add_executable(${PROJECT_NAME} ${SOURCES})

target_include_directories(${PROJECT_NAME} PRIVATE 
    ${CMAKE_SOURCE_DIR}/inc
)


# 编译选项变量
set(MY_COMMON_FLAGS "-Wall -pthread -fPIC")

target_compile_options(${PROJECT_NAME} PRIVATE 
    $<$<COMPILE_LANGUAGE:CXX>:-Wall -pthread -fPIC>
    $<$<CONFIG:Debug>:-O0 -g>
    $<$<CONFIG:Release>:-O3 -DNDEBUG>
)

