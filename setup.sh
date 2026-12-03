#!/bin/bash

# Define the three usernames
USER1="frog123"
USER2="theone983"
USER3="lapija292"

echo "Starting user and directory setup..."

# Loop through each user to create accounts and set up home directories
for u in "$USER1" "$USER2" "$USER3"; do
    # Check if the user already exists; if not, create the user with a home directory
    if id "$u" &>/dev/null; then
        echo "User $u already exists. Skipping user creation."
    else
        echo "Creating user $u with a home directory..."
        useradd -m "$u"
    fi

    # Ensure the home directory exists
    mkdir -p "/home/$u"

    # Delete everything inside the user's home directory if anything exists
    echo "Clearing existing contents in /home/$u..."
    rm -rf "/home/$u"/* "/home/$u"/.[!.]* "/home/$u"/..?* 2>/dev/null

    # Create 'homework' and 'projects' directories inside the user's home directory
    echo "Creating homework and projects directories for $u..."
    mkdir -p "/home/$u/homework" "/home/$u/projects"

    # Set proper ownership of the home directory and its subdirectories
    chown -R "$u:$u" "/home/$u"
done

# Create homework1 inside User 1's homework directory with the required text
echo "Creating homework1 in /home/$USER1/homework..."
echo "My Answers" > "/home/$USER1/homework/homework1"
chown "$USER1:$USER1" "/home/$USER1/homework/homework1"

# Create a hard link from User 2's homework1 to User 1's homework1
echo "Creating hard link for $USER2..."
ln "/home/$USER1/homework/homework1" "/home/$USER2/homework/homework1"

# Create a symbolic link from User 3's homework1 to User 1's homework1
echo "Creating symbolic link for $USER3..."
ln -s "/home/$USER1/homework/homework1" "/home/$USER3/homework/homework1"

# Print the contents of homework1 for each user to verify
echo "Printing contents of homework1 for each user:"
echo "--- $USER1 ---"
cat "/home/$USER1/homework/homework1"
echo "--- $USER2 ---"
cat "/home/$USER2/homework/homework1"
echo "--- $USER3 ---"
cat "/home/$USER3/homework/homework1"

echo "Setup complete!"