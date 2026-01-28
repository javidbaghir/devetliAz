#!/bin/bash

# ============================================
# Strapi v4 Setup Script for Wedding Invitation Platform
# ============================================
#
# IMPORTANT: Strapi v4 requires Node.js 18-20
# If you have Node 22+, use nvm to switch:
#   nvm install 20
#   nvm use 20
# ============================================

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STRAPI_DIR="$SCRIPT_DIR/strapi"

echo "============================================"
echo "Wedding Invitation Platform - Strapi Setup"
echo "============================================"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "ERROR: Node.js is not installed. Please install Node.js 18-20 first."
    exit 1
fi

NODE_VERSION=$(node -v | cut -d'v' -f2 | cut -d'.' -f1)
echo "Node.js version: $(node -v)"

if [ "$NODE_VERSION" -lt 18 ]; then
    echo "ERROR: Node.js 18+ is required. Current version: $(node -v)"
    exit 1
fi

if [ "$NODE_VERSION" -gt 20 ]; then
    echo ""
    echo "WARNING: Strapi v4 requires Node.js 18-20"
    echo "Your current version is $(node -v)"
    echo ""
    echo "Please switch to Node 20 using nvm:"
    echo "  nvm install 20"
    echo "  nvm use 20"
    echo "  ./setup-strapi.sh"
    echo ""
    exit 1
fi

echo ""

# Step 1: Create Strapi project
if [ -d "$STRAPI_DIR" ]; then
    echo "Strapi directory already exists. Skipping project creation."
else
    echo "Step 1: Creating Strapi v4 project..."
    cd "$SCRIPT_DIR"
    npx create-strapi-app@4.25.0 strapi --quickstart --no-run
    echo "Strapi project created successfully!"
fi

echo ""
echo "Step 2: Copying schema files..."

# Copy API schemas
for content_type in site-content wedding package order demo faq; do
    SOURCE_DIR="$SCRIPT_DIR/strapi-schemas/api/$content_type"
    TARGET_DIR="$STRAPI_DIR/src/api/$content_type"

    if [ -d "$SOURCE_DIR" ]; then
        echo "  - Copying $content_type..."
        rm -rf "$TARGET_DIR"
        cp -r "$SOURCE_DIR" "$TARGET_DIR"
    fi
done

# Copy components
echo "  - Copying components..."
mkdir -p "$STRAPI_DIR/src/components"
cp -r "$SCRIPT_DIR/strapi-schemas/components/shared" "$STRAPI_DIR/src/components/"

# Copy config
echo "  - Copying config..."
cp "$SCRIPT_DIR/strapi-schemas/config/plugins.js" "$STRAPI_DIR/config/plugins.js"

echo ""
echo "Step 3: Schema files copied successfully!"
echo ""
echo "============================================"
echo "SETUP COMPLETE!"
echo "============================================"
echo ""
echo "Next steps:"
echo ""
echo "1. Start Strapi:"
echo "   cd $STRAPI_DIR"
echo "   npm run develop"
echo ""
echo "2. Open Admin Panel:"
echo "   http://localhost:1337/admin"
echo ""
echo "3. Create your first admin user when prompted"
echo ""
echo "4. Add locales in Settings > Internationalization:"
echo "   - az (Azerbaijani) - set as default"
echo "   - en (English)"
echo "   - ru (Russian)"
echo ""
echo "5. Configure API permissions in Settings > Roles > Public:"
echo "   - Enable find/findOne for: site-content, wedding, package, demo, faq"
echo ""
echo "6. Create API token in Settings > API Tokens"
echo "   Add to frontend .env.local:"
echo "   NEXT_PUBLIC_STRAPI_URL=http://localhost:1337"
echo "   STRAPI_API_TOKEN=your-token-here"
echo ""
echo "============================================"
