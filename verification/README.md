# 有限域契约验证

- 实现提交 `9dbca76d2fe1dd804f04b30cbcc85672c17b4eb4`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为团队成员关系管理与乐观锁版本控制，防止重复添加成员、越界超出席位上限或过期版本写入。
- [独立判据及枚举](model.k) 生成 16 个观察值，期望为真的有 2 个，为假的有 14 个。
- 输入边界为席位容量、重复成员与乐观锁版本共 16 组成员关系验证。
- 契约文件 SHA-256 为 `121bc24bf597c72c6e27339bf589f6cd13e1e11cf7e0fa5a90ac33c9aaf4864d`。

## 结果

```text
states: 31 generated, 16 distinct, 0 left on queue, depth 2
actions (times enabled): Done=15 Evaluate=15
VERDICT: PASS
states: 33 generated, 17 distinct, 0 left on queue, depth 2
actions (times enabled): Done=16 Evaluate=16
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if expected_ver != team.version {` 改为 `    if expected_ver < 0 {` 后，第 9 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
