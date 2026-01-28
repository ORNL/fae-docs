# Test 24.5: Pipe multiline JSON
# Pipe formatted multiline JSON

# Pipe multiline JSON
cat << 'EOF' | fae "/home/cloud/fae_test_suite/tests/set_get_test/pipe_multiline.txt" set

# Result: pass
# Multiline JSON parsed correctly
