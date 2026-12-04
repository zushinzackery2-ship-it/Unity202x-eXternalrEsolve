cmake_minimum_required(VERSION 3.18)

set(cache "${CMAKE_CURRENT_LIST_DIR}/obj")
set(release "glm-1.0.1")
set(package "${cache}/${release}.zip")
set(headers "${cache}/${release}")
file(MAKE_DIRECTORY "${cache}")
file(LOCK "${cache}/glm-restore.lock" GUARD PROCESS)
if(EXISTS "${headers}/.restored" AND EXISTS "${headers}/glm/glm.hpp")
    return()
endif()

file(DOWNLOAD "https://codeload.github.com/g-truc/glm/zip/refs/tags/1.0.1" "${package}"
    EXPECTED_HASH SHA256=09c5716296787e1f7fcb87b1cbdbf26814ec1288ed6259ccd30d5d9795809fa5
    TLS_VERIFY ON)
file(ARCHIVE_EXTRACT INPUT "${package}" DESTINATION "${cache}"
    PATTERNS "${release}/glm/*" "${release}/copying.txt")
file(TOUCH "${headers}/.restored")
