# Test 29.1: Process substitution input
# Use process substitution for input

# Process substitution
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_proc_sub.txt" set < <(echo '{...}')

# Result: pass
# Process substitution worked
