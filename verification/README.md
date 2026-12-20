# 有限域契约验证

- 实现提交 `2a0c68db0d2e945fa891a4de0cbb710a13219902`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为CI 缓存键查找器，优先精确匹配主键，其次回退前缀恢复键（restore_key），禁止跨分支作用域越权读取。
- [独立判据及枚举](model.k) 生成 32 个观察值，期望为真的有 8 个，为假的有 24 个。
- 输入边界为作用域匹配、主键精确命中、恢复键前缀回退与未命中组合共 32 组缓存查找。
- 契约文件 SHA-256 为 `78bd5c6b17dbadd0f069473b80bf5f815b1202d43eb460031c25e54c165a0fad`。

## 结果

```text
states: 63 generated, 32 distinct, 0 left on queue, depth 2
actions (times enabled): Done=31 Evaluate=31
VERDICT: PASS
states: 65 generated, 33 distinct, 0 left on queue, depth 2
actions (times enabled): Done=32 Evaluate=32
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if cached_key == primary_key {` 改为 `    if false && cached_key == primary_key {` 后，第 1 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
