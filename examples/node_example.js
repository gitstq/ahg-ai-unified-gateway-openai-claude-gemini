/**
 * 蓝鹰AI网关 (BlueEagle AI Gateway) - Node.js 调用示例
 * 官方文档: https://ahg.codes
 */

import OpenAI from 'openai';

// ========== 配置 ==========
const API_KEY = 'YOUR_API_KEY';          // 替换为你的蓝鹰API Key
const BASE_URL = 'https://ahg.codes/v1'; // 蓝鹰API端点
const MODEL = 'gpt-4o';                  // 可选: gpt-4o, claude-4-sonnet, gemini-2.5-pro 等

// ========== 初始化客户端 ==========
const client = new OpenAI({
  apiKey: API_KEY,
  baseURL: BASE_URL,
});

// ========== 基础对话补全 ==========
async function chatCompletion() {
  const response = await client.chat.completions.create({
    model: MODEL,
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: '你好！请介绍一下蓝鹰AI网关的核心优势。' },
    ],
    temperature: 0.7,
    max_tokens: 1024,
  });

  console.log(`模型: ${response.model}`);
  console.log(`回复: ${response.choices[0].message.content}`);
  console.log(`Token用量 - 输入: ${response.usage.prompt_tokens}, 输出: ${response.usage.completion_tokens}`);
  return response;
}

// ========== 流式输出 ==========
async function streamingChat() {
  console.log('=== 流式输出 ===');
  const stream = await client.chat.completions.create({
    model: MODEL,
    messages: [
      { role: 'user', content: '用3句话解释什么是AI大模型中转站。' },
    ],
    stream: true,
  });

  for await (const chunk of stream) {
    const content = chunk.choices[0]?.delta?.content;
    if (content) {
      process.stdout.write(content);
    }
  }
  console.log('\n');
}

// ========== 多模型调用 ==========
async function multiModelDemo() {
  const models = ['gpt-4o', 'claude-4-sonnet', 'gemini-2.5-pro'];
  const question = 'What is 2 + 2?';

  for (const model of models) {
    try {
      const response = await client.chat.completions.create({
        model,
        messages: [{ role: 'user', content: question }],
        max_tokens: 50,
      });
      console.log(`[${model}] ${response.choices[0].message.content}`);
    } catch (e) {
      console.log(`[${model}] 错误: ${e.message}`);
    }
  }
}

// ========== 主函数 ==========
async function main() {
  await chatCompletion();
  await streamingChat();
  await multiModelDemo();
}

main().catch(console.error);
