# Test 8.3: Very deep nesting
# Create and access very deeply nested structure

# Set metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" set 'a.b.c.d.e.f="deep"'

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/nested.txt" get "a.b.c.d.e.f"

# Result: pass
# JSON output matched expected
