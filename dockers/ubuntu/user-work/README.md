# User work

This wrap implements work with users in ubuntu image.

### Functionality

```bash
# Notes:
# - All scripts use a directory-level lock file: flock-file.lock
# - Run these inside the container (WORKDIR: /working-env/ubuntu/user-work)
# - Most operations require root privileges (useradd, userdel, chpasswd)

# Create user (non-interactive; requires root)
source /working-env/ubuntu/user-work/create.sh && main "alice" "s3cretP@ss"

# Create user (interactive; prompts for username and password)
source /working-env/ubuntu/user-work/create.sh && mainInteractive

# Check if a user exists (non-interactive). Outputs "true" or "false".
source /working-env/ubuntu/user-work/is-user-exists.sh && main "alice"

# Check if a user exists (interactive)
source /working-env/ubuntu/user-work/is-user-exists.sh && mainInteractive

# Remove user (non-interactive; requires root)
source /working-env/ubuntu/user-work/remove.sh && main "alice"

# Remove user (interactive)
source /working-env/ubuntu/user-work/remove.sh && mainInteractive
```