"""
蓝鹰AI网关 (BlueEagle AI Gateway) - Python 调用示例
官方文档: https://ahg.codes
"""

from openai import OpenAI

# ========== 配置 ==========
API_KEY = "YOUR_API_KEY"          # 替换为你的蓝鹰API Key
BASE_URL = "https://ahg.codes/v1" # 蓝鹰API端点
MODEL = "gpt-4o"                  # 可选: gpt-4o, claude-4-sonnet, gemini-2.5-pro 等

# ========== 初始化客户端 ==========
client = OpenAI(
    api_key=API_KEY,
    base_url=BASE_URL
)


def chat_completion():
    """基础对话补全示例"""
    response = client.chat.completions.create(
        model=MODEL,
        messages=[
            {"role": "system", "content": "You are a helpful assistant."},
            {"role": "user", "content": "你好！请介绍一下蓝鹰AI网关的核心优势。"}
        ],
        temperature=0.7,
        max_tokens=1024
    )

    print(f"模型: {response.model}")
    print(f"回复: {response.choices[0].message.content}")
    print(f"Token用量 - 输入: {response.usage.prompt_tokens}, 输出: {response.usage.completion_tokens}")
    return response


def streaming_chat():
    """流式输出示例"""
    print("=== 流式输出 ===")
    stream = client.chat.completions.create(
        model=MODEL,
        messages=[
            {"role": "user", "content": "用3句话解释什么是AI大模型中转站。"}
        ],
        stream=True
    )

    for chunk in stream:
        if chunk.choices[0].delta.content is not None:
            print(chunk.choices[0].delta.content, end="", flush=True)
    print("\n")


def multi_model_demo():
    """多模型调用示例"""
    models = ["gpt-4o", "claude-4-sonnet", "gemini-2.5-pro"]
    question = "What is 2 + 2?"

    for model in models:
        try:
            response = client.chat.completions.create(
                model=model,
                messages=[{"role": "user", "content": question}],
                max_tokens=50
            )
            print(f"[{model}] {response.choices[0].message.content}")
        except Exception as e:
            print(f"[{model}] 错误: {e}")


if __name__ == "__main__":
    # 1. 基础调用
    chat_completion()

    # 2. 流式输出
    streaming_chat()

    # 3. 多模型切换
    multi_model_demo()
