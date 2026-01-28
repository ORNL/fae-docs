# Test 11.1: Complex nested structure
# Set and retrieve complex nested JSON structure

# Set complex JSON
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" set '<complex_json>'

# Get all metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/complex.txt" get

# Result: pass
# Complex JSON structure set correctly
