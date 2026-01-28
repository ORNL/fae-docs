# Test 13.5: Accented characters
# Set and retrieve accented Latin characters

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'french="café résumé naïve"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "french"

# Result: pass
# JSON output matched expected
