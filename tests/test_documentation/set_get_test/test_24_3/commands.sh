# Test 24.3: Pipe from cat command
# Pipe JSON from file via cat

# Pipe from cat
cat temp.json | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_from_cat.txt" set

# Result: pass
# Cat pipe worked correctly
