<div align="center">

# 🦅 蓝鹰AI网关 | BlueEagle AI Gateway

**一个API，全模型覆盖。0.09x成本，100%官方。**
**One API, All Models. 0.09x Cost, 100% Official.**

[![Official Site](https://img.shields.io/badge/官网-Official_Site-blue?style=for-the-badge&logo=globe)](https://ahg.codes)
[![0.09x Cost](https://img.shields.io/badge/消耗倍率-0.09x_%28仅9%25%29-brightgreen?style=for-the-badge)](https://ahg.codes)
[![1:1 Recharge](https://img.shields.io/badge/充值比例-1%3A1_%281元%3D1%24%29-orange?style=for-the-badge)](https://ahg.codes)
[![100% Native](https://img.shields.io/badge/API号池-100%25_原生官方-purple?style=for-the-badge)](https://ahg.codes)
[![OpenAI Compatible](https://img.shields.io/badge/接口规范-OpenAI_兼容-success?style=for-the-badge)](https://ahg.codes)
[![Free Trial](https://img.shields.io/badge/免费测试-注册即送-yellow?style=for-the-badge)](https://ahg.codes)

[立即注册 / Sign Up Now](https://ahg.codes) &nbsp;|&nbsp; [快速开始 / Quick Start](#-快速开始--quick-start) &nbsp;|&nbsp; [支持模型 / Supported Models](#-支持模型--supported-models)

</div>

---

## 📖 项目简介 / About

**蓝鹰AI网关（BlueEagle AI Gateway）** 是一个全球顶尖大模型统一API网关，让开发者通过一个接口即可接入所有主流AI模型。

> 💡 **核心亮点**：充值比例 **1:1**（充1元 = 1美元官方额度），消耗倍率仅 **0.09x**（官方定价的9%），相当于用不到一折的价格使用原版GPT-4o、Claude 3.5、Gemini 2.0等顶级模型。

**BlueEagle AI Gateway** is a unified API gateway for the world's leading AI models. Access all mainstream AI models through a single API endpoint.

> 💡 **Key Highlight**: **1:1 recharge ratio** (1 CNY = 1 USD official credit) with only **0.09x consumption rate** (9% of official pricing) — use GPT-4o, Claude 3.5, Gemini 2.0 and more at less than 10% of the original cost.

---

## ✨ 核心优势 / Core Advantages

| 优势 / Advantage | 说明 / Description |
|:---|:---|
| 💰 **0.09x 超低倍率** | 仅为官方定价的9%，用1元人民币享受1美元官方额度的AI能力 / Only 9% of official pricing |
| 💱 **1:1 充值比例** | 充1元人民币 = 1美元官方额度，无汇率溢价 / 1 CNY = 1 USD official credit |
| 🔒 **100%原生官方号池** | 无掺假、无共享、无二次中转，纯原生官方API / No mixing, no sharing, 100% native official API |
| 🔄 **智能负载均衡** | 多账号智能分发 + 毫秒级自动故障切换 / Smart multi-account routing + instant failover |
| 🔌 **OpenAI完全兼容** | 零代码迁移，替换base_url即可 / Zero code migration, just change base_url |
| 🎁 **免费测试** | 注册即送测试额度，体验后再决定 / Free trial credits on registration |
| ♾️ **额度永不过期** | 按量计费，用多少付多少，余额永久有效 / Pay-as-you-go, credits never expire |

---

## 📋 支持模型 / Supported Models

### 🟢 已支持 / Currently Supported

| 模型系列 / Model Family | 支持模型 / Available Models | 状态 |
|:---|:---|:---:|
| **OpenAI GPT** | GPT-4o, GPT-4o-mini, GPT-4-Turbo, GPT-4, GPT-3.5-Turbo, o1, o1-mini, o3-mini | ✅ |
| **Anthropic Claude** | Claude 4 Sonnet, Claude 4 Opus, Claude 3.5 Sonnet, Claude 3.5 Haiku, Claude 3 Opus, Claude 3 Sonnet | ✅ |
| **Google Gemini** | Gemini 2.5 Pro, Gemini 2.5 Flash, Gemini 2.0 Flash, Gemini 1.5 Pro, Gemini 1.5 Flash | ✅ |
| **Antigravity** | Antigravity 全系列 / Full Series | ✅ |

### 🟡 即将支持 / Coming Soon

| 模型系列 / Model Family | 预计上线 / ETA |
|:---|:---|
| **DeepSeek** | 🔄 即将上线 / Coming Soon |
| **通义千问 / Qwen** | 🔄 即将上线 / Coming Soon |
| **Llama 3** | 🔄 即将上线 / Coming Soon |

> 📌 持续更新中，访问 [官网](https://ahg.codes) 获取最新模型列表。

---

## 🚀 快速开始 / Quick Start

### 前置条件 / Prerequisites

1. 前往 [https://ahg.codes](https://ahg.codes) 注册账号
2. 获取你的 API Key（注册即送免费测试额度）
3. 将下方示例中的 `YOUR_API_KEY` 替换为你的实际Key

### Base URL

```
https://ahg.codes/v1
```

### 📌 cURL 示例

```bash
curl https://ahg.codes/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -d '{
    "model": "gpt-4o",
    "messages": [
      {"role": "user", "content": "Hello! What is BlueEagle AI Gateway?"}
    ],
    "temperature": 0.7
  }'
```

### 🐍 Python 示例

```python
from openai import OpenAI

client = OpenAI(
    api_key="YOUR_API_KEY",
    base_url="https://ahg.codes/v1"
)

response = client.chat.completions.create(
    model="gpt-4o",
    messages=[
        {"role": "system", "content": "You are a helpful assistant."},
        {"role": "user", "content": "Hello! What is BlueEagle AI Gateway?"}
    ],
    temperature=0.7
)

print(response.choices[0].message.content)
```

### 🟢 Node.js 示例

```javascript
import OpenAI from 'openai';

const client = new OpenAI({
  apiKey: 'YOUR_API_KEY',
  baseURL: 'https://ahg.codes/v1'
});

async function main() {
  const response = await client.chat.completions.create({
    model: 'gpt-4o',
    messages: [
      { role: 'system', content: 'You are a helpful assistant.' },
      { role: 'user', content: 'Hello! What is BlueEagle AI Gateway?' }
    ],
    temperature: 0.7
  });

  console.log(response.choices[0].message.content);
}

main();
```

> 💡 **迁移提示**：如果你已经在使用OpenAI SDK，只需将 `base_url` 改为 `https://ahg.codes/v1`，将 `api_key` 改为蓝鹰的Key，其他代码无需任何修改！

---

## 💰 充值与计费 / Pricing & Billing

### 计费规则 / Billing Rules

| 项目 / Item | 说明 / Description |
|:---|:---|
| **充值比例** | 1元人民币 = 1美元官方额度 |
| **消耗倍率** | 0.09x（官方价格的9%） |
| **计费方式** | 按量计费 / Pay-as-you-go |
| **额度有效期** | 永久有效，不清零 / Never expires |

### 💡 费用示例 / Cost Example

以 **GPT-4o** 为例（官方定价：$5.00 / 1M input tokens）：

| 使用量 / Usage | 官方费用 / Official Cost | 蓝鹰费用 / BlueEagle Cost | 节省 / Savings |
|:---|:---:|:---:|:---:|
| 100万 input tokens | $5.00 (≈¥36) | **¥0.45** | **98.75%** |
| 500万 input tokens | $25.00 (≈¥180) | **¥2.25** | **98.75%** |
| 1000万 input tokens | $50.00 (≈¥360) | **¥4.50** | **98.75%** |

> 🎯 充值10元人民币即可获得约 **2220万 GPT-4o input tokens** 的使用量，性价比极高！

---

## ⚔️ 竞品对比 / Comparison

| 特性 / Feature | **蓝鹰AI网关** | 官方直连 | 其他中转站 |
|:---|:---:|:---:|:---:|
| **消耗倍率** | **0.09x** ✅ | 1.0x | 0.3x ~ 1.0x |
| **充值比例** | **1:1** ✅ | 按汇率 | 1:5 ~ 1:10 |
| **API号池** | **100%原生官方** ✅ | 官方 | 混合/共享 |
| **负载均衡** | ✅ 智能多账号 | ❌ 单账号 | 部分支持 |
| **故障切换** | ✅ 毫秒级自动 | ❌ 无 | 部分支持 |
| **OpenAI兼容** | ✅ 完全兼容 | ✅ 原生 | 部分兼容 |
| **免费测试** | ✅ 注册即送 | ❌ 需绑卡 | 部分支持 |
| **额度有效期** | ✅ 永不过期 | 按月计费 | 各不相同 |

---

## 📁 项目结构 / Project Structure

```
BlueEagle-AI-Gateway/
├── README.md                    # 项目说明文档
├── LICENSE                      # 开源许可证
├── examples/                    # 调用示例代码
│   ├── python_example.py        # Python 示例
│   ├── node_example.js          # Node.js 示例
│   └── curl_example.sh          # cURL 示例
└── docs/                        # 文档目录
    ├── MIGRATION_GUIDE.md       # 迁移指南
    └── PRICING.md               # 详细定价
```

---

## 📞 联系与支持 / Contact & Support

- 🌐 **官方网站**：[https://ahg.codes](https://ahg.codes)
- 📧 **邮箱支持**：通过官网联系客服
- 💬 **问题反馈**：提交 [GitHub Issue](../../issues)

---

## ⚠️ 免责声明 / Disclaimer

本项目为「蓝鹰AI网关」的介绍与推广仓库。所有AI模型服务由各模型官方提供，蓝鹰AI网关仅提供统一的API转发服务。使用本服务时，请遵守各AI模型提供商的使用条款及当地法律法规。

This repository serves as an introduction and promotion for BlueEagle AI Gateway. All AI model services are provided by their respective official providers. BlueEagle AI Gateway only provides unified API forwarding services. Please comply with the terms of service of each AI model provider and applicable local laws and regulations when using this service.

---

<div align="center">

**⭐ 如果这个项目对你有帮助，请给一个Star！⭐**
**⭐ If you find this project helpful, please give it a Star! ⭐**

Made with ❤️ by [BlueEagle AI Gateway](https://ahg.codes)

</div>
