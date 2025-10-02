#!/bin/bash

# This script helps you publish the n8n Voice Assistant template to GitHub

echo "🚀 Publishing n8n Voice Assistant to GitHub..."
echo ""

# Check if git is initialized
if [ ! -d .git ]; then
    echo "📦 Initializing git repository..."
    git init
    echo "✅ Git initialized"
else
    echo "✅ Git already initialized"
fi

# Add all files
echo ""
echo "📝 Adding files to git..."
git add .

# Create initial commit
echo ""
echo "💾 Creating initial commit..."
git commit -m "Initial commit: n8n Personal Productivity Voice Assistant

- Main workflow with Slack trigger and AI agent
- Three sub-workflows: Trello, Outlook, Todoist
- Complete documentation and setup guide
- Example commands and use cases
- Architecture documentation"

# Check if remote exists
if git remote get-url origin > /dev/null 2>&1; then
    echo "✅ Remote 'origin' already exists"
    echo ""
    echo "📤 Pushing to GitHub..."
    git push -u origin main
else
    echo ""
    echo "⚠️  No remote repository configured"
    echo ""
    echo "Next steps:"
    echo "1. Go to GitHub and create a new repository"
    echo "2. Copy the repository URL"
    echo "3. Run these commands:"
    echo ""
    echo "   git remote add origin YOUR_GITHUB_REPO_URL"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
fi

echo ""
echo "✨ Done!"
