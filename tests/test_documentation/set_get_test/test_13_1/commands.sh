# Test 13.1: Japanese characters
# Set and retrieve Japanese Unicode string

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'greeting="こんにちは"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "greeting"

# Result: pass
# JSON output matched expected
