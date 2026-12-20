# k-json-json5

K0229 · 宽松语法解析 · **v0.2.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

将 https://spec.json5.org/ 的常用子集转成严格 JSON，支持注释、单引号、十六进制字符转义、续行、尾逗号及冒号前仅含普通空白的 ASCII 标识符键。词法错误定位原文，结构错误定位转换后的文本。限制 0–128 层。不支持扩展数值、Unicode 标识符或全部空白字符。

## 架构与安装

根门面 [`json_json5.k`](json_json5.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import json_json5;`：

```sh
k add kense-labs/k-json-json5 --version "^0.2.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](json_json5.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：三种注释、三种逗号结尾、三档深度、五类值，核对转换字节、重复逗号拒绝、出错路径和失败保留。端到端另测重复键、未闭合注释、空元素、十六进制字符和重放。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
