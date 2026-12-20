# 有限域契约验证

- 实现提交 `90223803614a255e7b9dc7288f45b1c2d6598fd0`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为二进制描述子汉明距离最近邻对应匹配器，支持距离上限与 Lowe 比率检验过滤歧义匹配。
- [独立判据及枚举](model.k) 生成 12 个观察值，期望为真的有 10 个，为假的有 2 个。
- 输入边界为查询描述子、库描述子与最大汉明距离阈值共 24 组状态。
- 契约文件 SHA-256 为 `982b79837b333d449e2875cb4965910fdfa01de539e8b5110f1502b29d13112f`。

## 结果

```text
states: 23 generated, 12 distinct, 0 left on queue, depth 2
actions (times enabled): Done=11 Evaluate=11
VERDICT: PASS
states: 25 generated, 13 distinct, 0 left on queue, depth 2
actions (times enabled): Done=12 Evaluate=12
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if best_d <= max_dist {` 改为 `    if best_d < max_dist {` 后，第 2 号观察值出现反例。预期 1，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
