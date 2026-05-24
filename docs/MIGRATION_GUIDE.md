# 迁移指南 | Migration Guide

## 从官方OpenAI迁移到蓝鹰AI网关 / Migrating from Official OpenAI to BlueEagle

只需修改 **2行代码**，即可完成迁移！

### Python

```python
# 修改前 / Before
client = OpenAI(api_key="sk-xxx")

# 修改后 / After
client = OpenAI(
    api_key="YOUR_BLUEEAGLE_KEY",    # 1. 替换API Key
    base_url="https://ahg.codes/v1"  # 2. 替换Base URL
)
```

### Node.js

```javascript
// 修改前 / Before
const client = new OpenAI({ apiKey: 'sk-xxx' });

// 修改后 / After
const client = new OpenAI({
  apiKey: 'YOUR_BLUEEAGLE_KEY',      // 1. 替换API Key
  baseURL: 'https://ahg.codes/v1'    // 2. 替换Base URL
});
```

### 环境变量方式（推荐）/ Environment Variables (Recommended)

```bash
# .env 文件
OPENAI_API_KEY=YOUR_BLUEEAGLE_KEY
OPENAI_BASE_URL=https://ahg.codes/v1
```

> 🎉 其他代码完全不需要修改！蓝鹰完全兼容OpenAI接口规范。

---

## 支持的模型名称 / Supported Model Names

| 官方名称 / Official Name | 蓝鹰名称 / BlueEagle Name |
|:---|:---|
| gpt-4o | `gpt-4o` |
| gpt-4o-mini | `gpt-4o-mini` |
| gpt-4-turbo | `gpt-4-turbo` |
| claude-4-sonnet | `claude-4-sonnet` |
| claude-4-opus | `claude-4-opus` |
| claude-3.5-sonnet | `claude-3.5-sonnet` |
| gemini-2.5-pro | `gemini-2.5-pro` |
| gemini-2.5-flash | `gemini-2.5-flash` |

> 📌 模型名称与官方保持一致，无需任何转换。

---

## 常见问题 / FAQ

**Q: 支持流式输出吗？**
A: 完全支持，与官方OpenAI的SSE流式接口完全一致。

**Q: 支持Function Calling吗？**
A: 支持，所有官方支持的参数均可正常使用。

**Q: 我的代码需要做其他修改吗？**
A: 不需要。只需替换API Key和Base URL，其他代码零修改。

**Q: 如何获取API Key？**
A: 访问 [https://ahg.codes](https://ahg.codes) 注册账号，即可获取API Key和免费测试额度。
