# 有限域契约验证

- 实现提交 `59b0e1d88cffb71d264e6410a802cd9a5b05a197`，工具 `k v0.8.5 (runtime 05df1a2ae2ee)`
- [端到端程序](../tests/e2e.k) 通过。验证范围为WASM 二进制模块读取器，校验 \0asm 魔数、版本号 1 及各段（section ID 与 LEB128 长度）不越界。
- [独立判据及枚举](model.k) 生成 40 个观察值，期望为真的有 1 个，为假的有 39 个。
- 输入边界为合法与截断/坏魔数/坏版本/越界段二进制共 32 组 WASM 模块解析。
- 契约文件 SHA-256 为 `44787c341d3a43e9c71a8c69407f786f7e09a232c645fbbcc28ed170973c3ad6`。

## 结果

```text
states: 79 generated, 40 distinct, 0 left on queue, depth 2
actions (times enabled): Done=39 Evaluate=39
VERDICT: PASS
states: 81 generated, 41 distinct, 0 left on queue, depth 2
actions (times enabled): Done=40 Evaluate=40
VERDICT: PASS
```

TLC 穷举前 N−1 和全部 N 个观察值。每个编号由 K 测试程序的循环确定。每行包含编号、独立预期、实际判定与后置条件。模型校验判定相符且后置条件成立。检查对象是实际 K 代码在有限域内的结果表，不覆盖未枚举输入、真实并发交错、编译器正确性或外部服务行为。

## 反例

在临时副本把 `    if b.len < 8 || b[0] != 0 || b[1] != 97 || b[2] != 115 || b[3] != 109 {` 改为 `    if b.len < 8 || b[0] != 0 || b[1] != 97 || b[2] != 115 {` 后，第 2 号观察值出现反例。预期 0，实际 1，后置条件 0。模型中反转 Observed 判断也触发 ContractHolds 违规。原始源码未被更改。

## 复核

运行 `k run tests/e2e.k` 和 `k run verification/model.k`。正式复核使用 kense 主仓库的 [验证脚本](https://github.com/kense-labs/kense/blob/main/ecosystem/verify.py) 和 dmoka/skills 的 model-check-design 工具。
