# Test 25.6: Pipe get to sed
# Transform get output with sed

# Pipe get to sed
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "name" | sed 's/test/modified/'

# Result: pass
# sed transformation worked
