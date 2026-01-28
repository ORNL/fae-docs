# Test 1.1: Simple string assignment
# Set and retrieve a simple string value

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set name = "apple" 

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "name"

# Result: pass
# JSON output matched expected
