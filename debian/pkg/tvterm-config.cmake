include(CMakeFindDependencyMacro)
find_dependency(tvision CONFIG)
find_dependency(Threads)

if(NOT TARGET tvterm::tvterm-core)
    get_filename_component(_tvterm_libdir "${CMAKE_CURRENT_LIST_DIR}/../.." ABSOLUTE)
    add_library(tvterm::tvterm-core STATIC IMPORTED)
    set_target_properties(tvterm::tvterm-core PROPERTIES
        IMPORTED_LOCATION "${_tvterm_libdir}/libtvterm-core.a"
        INTERFACE_LINK_LIBRARIES "tvision::tvision;vterm;util;Threads::Threads")
    unset(_tvterm_libdir)
endif()
