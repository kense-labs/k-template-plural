# 有限域契约验证

- 实现提交 `93f0c51476a5670dcd6478581148243f7f7c8023`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为CLDR 复数规则分类选择器，支持 en/fr/zh/ru 语言复数规则 (zero/one/few/many/other)，拒绝负数计数与不支持语言码。
- [独立判据及枚举](model.k) 生成 30 个观察值，期望为真的有 20 个，为假的有 10 个。
- 输入边界为覆盖 en/fr/zh/ru 及未知语言、负数与 0..25 边界整数共 32 组样本。
- 契约文件 SHA-256 为 `4fff97e4d121c2798bbc8e797bcaefb76e8b643951d2d2e9aadd3aee2df0c848`。

## 结果

```text
states: 59 generated, 30 distinct, 0 left on queue, depth 2
actions (times enabled): Done=29 Evaluate=29
VERDICT: PASS
states: 61 generated, 31 distinct, 0 left on queue, depth 2
actions (times enabled): Done=30 Evaluate=30
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `if n == 1 {` 改为 `if n == 2 {` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
