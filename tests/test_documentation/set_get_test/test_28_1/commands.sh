# Test 28.1: Pipe invalid JSON
# Attempt to pipe invalid JSON to set

# Execute command for information
echo 'not valid json {{{' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_errors.txt" set 2>&1

# Result: pass
# Info test - output: Unrecognized assignment syntax, missing ':' or '=' followed by value in not valid json {{{
