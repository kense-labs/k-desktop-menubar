# 有限域契约验证

- 实现提交 `7d27ee32db258df7043a8a433cb19b63cdbf6fd4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为原生应用菜单栏绑定器，按窗口存活态与顶层菜单数量上限原子替换菜单栏并递增代际版本号。
- [独立判据及枚举](model.k) 生成 24 个观察值，期望为真的有 5 个，为假的有 19 个。
- 输入边界为窗口存活态、顶层菜单数与最大槽位组合共 40 组菜单栏设置验证。
- 契约文件 SHA-256 为 `7371f209e89296ee59cbd4aee932a8ec769c7f3a3ee57b3369262ca630f8ffa6`。

## 结果

```text
states: 47 generated, 24 distinct, 0 left on queue, depth 2
actions (times enabled): Done=23 Evaluate=23
VERDICT: PASS
states: 49 generated, 25 distinct, 0 left on queue, depth 2
actions (times enabled): Done=24 Evaluate=24
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if item_count <= 0 || item_count > bar.max_top {` 改为 `    if item_count < 0 || item_count > bar.max_top + 20 {` 后，第 13 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
