# Test 25.2: Pipe get to grep
# Pipe get output through grep for searching

# Pipe get to grep
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | grep -o '"name"'

# Result: pass
# grep found pattern in get output
