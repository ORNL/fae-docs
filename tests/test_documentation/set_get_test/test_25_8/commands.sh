# Test 25.8: Chain get to another set
# Copy metadata from one file to another via pipe

# Chain get to set
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_chain_dest.txt" set

# Result: pass
# Metadata copied via pipe
