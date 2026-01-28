# Test 25.3: Pipe get to wc
# Pipe get output through wc for counting

# Pipe get to wc
fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_output.txt" get "long_text" | tr -d '"' | wc -c

# Result: pass
# wc counted characters correctly
