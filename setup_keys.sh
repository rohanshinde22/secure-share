#!/bin/bash

echo "Generating SSH key..."
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -N ""

echo "Generating age key..."
age-keygen -o key.txt

echo "Your public age key:"
grep "public key:" key.txt

echo "Setup complete!"
