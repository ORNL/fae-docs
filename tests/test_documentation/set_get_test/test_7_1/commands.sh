# Test 7.1: Simple object
# Set and retrieve a simple JSON object

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" set '{ "name": "John", "age": 30 }'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/objects.txt" get

# Result: pass
# JSON output matched expected
