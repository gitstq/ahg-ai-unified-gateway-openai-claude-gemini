#!/bin/bash
# ============================================================
# 蓝鹰AI网关 (BlueEagle AI Gateway) - cURL 调用示例
# 官方文档: https://ahg.codes
# ============================================================

# ========== 配置 ==========
API_KEY="YOUR_API_KEY"            # 替换为你的蓝鹰API Key
BASE_URL="https://ahg.codes/v1"   # 蓝鹰API端点

echo "=========================================="
echo "  蓝鹰AI网关 (BlueEagle AI Gateway) cURL 示例"
echo "=========================================="

# ---------- 1. 基础对话 (GPT-4o) ----------
echo ""
echo ">>> 1. 基础对话 - GPT-4o"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "system", "content": "You are a helpful assistant."},
      {"role": "user", "content": "Hello! What is BlueEagle AI Gateway?"}
    ],
    "temperature": 0.7
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装python3以格式化JSON输出)"

# ---------- 2. Claude 4 Sonnet ----------
echo ""
echo ">>> 2. Claude 4 Sonnet 对话"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "claude-4-sonnet",
    "messages": [
      {"role": "user", "content": "用中文介绍蓝鹰AI网关的0.09x倍率优势。"}
    ],
    "max_tokens": 500
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装python3以格式化JSON输出)"

# ---------- 3. Gemini 2.5 Pro ----------
echo ""
echo ">>> 3. Gemini 2.5 Pro 对话"
curl -s "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gemini-2.5-pro",
    "messages": [
      {"role": "user", "content": "Explain the 1:1 recharge ratio of BlueEagle AI Gateway."}
    ],
    "max_tokens": 500
  }' | python3 -m json.tool 2>/dev/null || echo "(请安装python3以格式化JSON输出)"

# ---------- 4. 流式输出 ----------
echo ""
echo ">>> 4. 流式输出 (SSE)"
curl -N "${BASE_URL}/chat/completions" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${API_KEY}" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Count from 1 to 5."}
    ],
    "stream": true
  }'

echo ""
echo "=========================================="
echo "  示例执行完毕！"
echo "  注册获取免费测试额度: https://ahg.codes"
echo "=========================================="
