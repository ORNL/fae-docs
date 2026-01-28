# Test 1.5: String with escaped quotes
# Set and retrieve a string containing escaped quotes

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" set 'quoted="she said \"hello\""'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/basic_strings.txt" get "quoted"

# Result: pass
# JSON output matched expected
