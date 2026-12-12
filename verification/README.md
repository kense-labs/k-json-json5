# 有限域契约验证

- 实现提交 `89aa0a641e95794121a9702fa398c37be8ef53aa`，工具 `k v0.4.1-65-gaa152f5 (runtime ad0b647c1a57)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为将 https://spec.json5.org/ 的常用子集转成严格 JSON，支持注释、单引号、十六进制字符转义、续行、尾逗号及冒号前仅含普通空白的 ASCII 标识符键。词法错误定位原文，结构错误定位转换后的文本。限制 0–128 层。不支持扩展数值、Unicode 标识符或全部空白字符。
- [独立判据及枚举](model.k) 生成 135 个观察值，期望为真的有 30 个，为假的有 105 个。
- 输入边界为三种注释、三种逗号结尾、三档深度、五类值，核对转换字节、重复逗号拒绝、出错路径和失败保留。端到端另测重复键、未闭合注释、空元素、十六进制字符和重放。
- 契约文件 SHA-256 为 `801d656ade720690a6f12f96cc1cf0be824335b3f972b5443f04e9fcb944b72f`。

## 结果

```text
states: 269 generated, 135 distinct, 0 left on queue, depth 2
actions (times enabled): Done=134 Evaluate=134
VERDICT: PASS
states: 271 generated, 136 distinct, 0 left on queue, depth 2
actions (times enabled): Done=135 Evaluate=135
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `buf[comma] = 32` 改为 `buf[comma] = 44` 后，第 25 号观察值出现反例。预期 1，实际 0，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
