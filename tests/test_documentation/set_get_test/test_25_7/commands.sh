# Test 25.7: Pipe get to awk
# Process get numeric output with awk

# Pipe get to awk
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "number" | awk '{print $1 * 2}'

# Result: pass
# awk calculation correct
