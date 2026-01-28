# Test 13.3: Chinese characters
# Set and retrieve Chinese Unicode string

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'chinese="你好世界"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "chinese"

# Result: pass
# JSON output matched expected
