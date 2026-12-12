# k-json-json5

K0229 · 宽松语法解析 · **实验性实现** · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将 https://spec.json5.org/ 的常用子集转成严格 JSON，支持注释、单引号、十六进制字符转义、续行、尾逗号及冒号前仅含普通空白的 ASCII 标识符键。词法错误定位原文，结构错误定位转换后的文本。限制 0–128 层。不支持扩展数值、Unicode 标识符或全部空白字符。

## 使用与验证

在消费项目运行 `k add kense-labs/k-json-json5` 和 `k lock`，然后在源码中使用 `import json_json5;`。

[实现](json_json5.k) · [端到端示例](tests/e2e.k) · [验证记录与反例](verification/README.md)

~~~sh
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
~~~

三种注释、三种逗号结尾、三档深度、五类值，核对转换字节、重复逗号拒绝、出错路径和失败保留。端到端另测重复键、未闭合注释、空元素、十六进制字符和重放。

[设计](DESIGN.md)、[接口草案](API.md)和[验收规划](ACCEPTANCE.md)保留立项时的约定。已验证边界以当前证据为准。
