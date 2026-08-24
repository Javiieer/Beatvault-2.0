add_executable(core_tests core_tests.cpp)

target_link_libraries(core_tests PRIVATE beatvault_analysis beatvault_core beatvault_jobs)

add_test(NAME core_tests COMMAND core_tests)
