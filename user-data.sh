#!/bin/bash
# Ensure systemd service is enabled and started

# Reload systemd in case the service already exists
sudo systemctl daemon-reload

# Enable and start Strapi service
sudo systemctl enable strapi.service
sudo systemctl start strapi.service
