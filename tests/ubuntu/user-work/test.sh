#!/bin/bash

# Create user
(source /working-env/ubuntu/user-work/create.sh && main "testuser" "TestP@ss123") || exit 1

# Check user exists
result=$(source /working-env/ubuntu/user-work/is-user-exists.sh && main "testuser")
[ "$result" = "true" ] || exit 1

# Remove user
(source /working-env/ubuntu/user-work/remove.sh && main "testuser") || exit 1

# Check user no longer exists
result=$(source /working-env/ubuntu/user-work/is-user-exists.sh && main "testuser")
[ "$result" = "false" ] || exit 1

echo "OK"
