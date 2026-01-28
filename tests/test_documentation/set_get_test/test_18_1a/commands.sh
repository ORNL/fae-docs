# Test 18.1a: File 1 has id=1
# Verify isolated metadata on file 1

# Get metadata
fae "/home/cloud/fae_test_suite/tests/set_get_test/multi1.txt" get "id"

# Result: pass
# JSON output matched expected
