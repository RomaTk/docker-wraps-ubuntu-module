# User work

This wrap implements work with users in ubuntu image.

### Functionality

```bash
# Notes:
# - All scripts use a directory-level lock file: flock-file.lock
# - Run these inside the container (WORKDIR: /working-env/ubuntu/user-work)
# - Most operations require root privileges (useradd, userdel, chpasswd)

# Create user (non-interactive; requires root)
(source /working-env/ubuntu/user-work/create.sh && main "alice" "s3cretP@ss") || exit 1

# Create user (interactive; prompts for username and password)
(source /working-env/ubuntu/user-work/create.sh && mainInteractive) || exit 1

# Check if a user exists (non-interactive). Outputs "true" or "false".
(source /working-env/ubuntu/user-work/is-user-exists.sh && main "alice") || exit 1

# Check if a user exists (interactive)
(source /working-env/ubuntu/user-work/is-user-exists.sh && mainInteractive) || exit 1

# Remove user (non-interactive; requires root)
(source /working-env/ubuntu/user-work/remove.sh && main "alice") || exit 1

# Remove user (interactive)
(source /working-env/ubuntu/user-work/remove.sh && mainInteractive) || exit 1
```

Functions do not return, but exit with code, so wrap them within `()` to avoid exiting the whole script.