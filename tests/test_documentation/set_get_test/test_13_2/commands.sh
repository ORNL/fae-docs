# Test 13.2: Emoji characters
# Set and retrieve emoji characters

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" set 'emoji="🎉🎊🎁"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/unicode.txt" get "emoji"

# Result: pass
# JSON output matched expected
