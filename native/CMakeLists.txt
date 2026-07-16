cmake_minimum_required(VERSION 3.15)
project(hello)

# Find Node.js
execute_process(
  COMMAND node -e "console.log(require('path').dirname(require.resolve('node')))"
  OUTPUT_VARIABLE NODE_DIR
  OUTPUT_STRIP_TRAILING_WHITESPACE
)

# Set Node.js include directory
set(NODE_INCLUDE_DIR "${NODE_DIR}/include/node")

# Add the native module
add_library(hello SHARED src/hello.c)

# Set properties
set_target_properties(hello PROPERTIES
  PREFIX ""
  SUFFIX ".node"
  OUTPUT_NAME "hello"
)

# Include Node.js headers
target_include_directories(hello PRIVATE ${NODE_INCLUDE_DIR})

# Define Node module macros
target_compile_definitions(hello PRIVATE
  NAPI_VERSION=8
  NODE_GYP_MODULE_NAME=hello
  BUILDING_NODE_EXTENSION
)

# Platform-specific settings
if(WIN32)
  target_compile_options(hello PRIVATE /W3)
elseif(APPLE)
  target_compile_options(hello PRIVATE -fPIC -Wall -Wextra)
else()
  target_compile_options(hello PRIVATE -fPIC -pthread -Wall -Wextra)
  target_link_options(hello PRIVATE -pthread)
endif()
