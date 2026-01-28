# Test 13.4: Mixed Unicode
# Set and retrieve mixed Unicode content

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'mixed="Hello 世界 🌍"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "mixed"

# Result: pass
# JSON output matched expected
