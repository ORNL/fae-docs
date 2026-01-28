# Test 14.1: String with leading/trailing spaces
# Preserve spaces in string values

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" set 'padded="  spaces  "'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/whitespace.txt" get "padded"

# Result: pass
# JSON output matched expected
