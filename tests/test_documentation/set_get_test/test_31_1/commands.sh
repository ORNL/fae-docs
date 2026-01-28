# Test 31.1: Read, modify, save scenario
# Complete workflow: read JSON file, modify, save to metadata

# Read-modify-save
cat file.json | jq 'modify' | fae set

# Result: pass
# Workflow completed successfully
