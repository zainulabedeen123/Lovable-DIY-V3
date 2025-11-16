#!/bin/bash

# ======================================
# Environment Variables Validation Script
# For Coolify/Production Deployment
# ======================================

echo "🔍 Validating Environment Variables for bolt.diy Deployment"
echo "============================================================"
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Counters
ERRORS=0
WARNINGS=0
SUCCESS=0

# Function to check if variable is set
check_var() {
    local var_name=$1
    local var_value="${!var_name}"
    local is_required=$2
    
    if [ -z "$var_value" ]; then
        if [ "$is_required" = "required" ]; then
            echo -e "${RED}✗${NC} $var_name - MISSING (Required)"
            ((ERRORS++))
        else
            echo -e "${YELLOW}⚠${NC} $var_name - Not set (Optional)"
            ((WARNINGS++))
        fi
    else
        echo -e "${GREEN}✓${NC} $var_name - Set"
        ((SUCCESS++))
    fi
}

echo "📋 Checking Required Settings..."
echo "--------------------------------"
check_var "NODE_ENV" "required"
check_var "PORT" "optional"
check_var "VITE_LOG_LEVEL" "optional"
check_var "DEFAULT_NUM_CTX" "optional"
echo ""

echo "🤖 Checking AI Provider API Keys..."
echo "------------------------------------"
echo "Note: At least ONE provider is required"
echo ""

AI_PROVIDERS=0

# Check each AI provider
if [ ! -z "$OPENAI_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} OpenAI - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$ANTHROPIC_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Anthropic - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$GROQ_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Groq - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$GOOGLE_GENERATIVE_AI_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Google Gemini - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$DEEPSEEK_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} DeepSeek - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$MISTRAL_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Mistral - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$COHERE_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Cohere - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$XAI_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} xAI - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$TOGETHER_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Together AI - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$PERPLEXITY_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Perplexity - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$HuggingFace_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} HuggingFace - Configured"
    ((AI_PROVIDERS++))
fi

if [ ! -z "$OPEN_ROUTER_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} OpenRouter - Configured"
    ((AI_PROVIDERS++))
fi

if [ $AI_PROVIDERS -eq 0 ]; then
    echo -e "${RED}✗${NC} No AI providers configured!"
    echo -e "${RED}  At least ONE AI provider API key is required!${NC}"
    ((ERRORS++))
else
    echo -e "${GREEN}✓${NC} $AI_PROVIDERS AI provider(s) configured"
fi

echo ""
echo "🔌 Checking Optional Integrations..."
echo "-------------------------------------"
check_var "VITE_GITHUB_ACCESS_TOKEN" "optional"
check_var "VITE_VERCEL_ACCESS_TOKEN" "optional"
check_var "VITE_NETLIFY_ACCESS_TOKEN" "optional"
check_var "VITE_SUPABASE_URL" "optional"
echo ""

echo "============================================================"
echo "📊 Validation Summary"
echo "============================================================"
echo -e "${GREEN}✓${NC} Configured: $SUCCESS"
echo -e "${YELLOW}⚠${NC} Warnings: $WARNINGS"
echo -e "${RED}✗${NC} Errors: $ERRORS"
echo ""

if [ $ERRORS -gt 0 ]; then
    echo -e "${RED}❌ Validation FAILED${NC}"
    echo "Please fix the errors above before deploying."
    exit 1
else
    echo -e "${GREEN}✅ Validation PASSED${NC}"
    echo "Your environment is ready for deployment!"
    exit 0
fi

