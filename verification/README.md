# 有限域契约验证

- 实现提交 `4f483272ed0b1eaee04d9f6b3c787316a8046a2f`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为托管运行时调用桥，校验 AppDomain 存活、GC 固定句柄状态与参数封送上限。
- [独立判据及枚举](model.k) 生成 56 个观察值，期望为真的有 4 个，为假的有 52 个。
- 输入边界为域存活、GC 固定标志与参数个数 0..10 共 36 组托管方法调用校验。
- 契约文件 SHA-256 为 `569f8ec393b4e113ede0b921c6494fdbd1bc0085bf53b20e6bd685a2c79e9ca5`。

## 结果

```text
states: 111 generated, 56 distinct, 0 left on queue, depth 2
actions (times enabled): Done=55 Evaluate=55
VERDICT: PASS
states: 113 generated, 57 distinct, 0 left on queue, depth 2
actions (times enabled): Done=56 Evaluate=56
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if !rt.domain_alive || !rt.gc_pinned {` 改为 `    if !rt.domain_alive {` 后，第 36 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
