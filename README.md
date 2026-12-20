# k-wasm-wasm

K1042 · 二进制模块读取 · **v0.1.0** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

WASM 二进制模块读取器，校验 \0asm 魔数、版本号 1 及各段（section ID 与 LEB128 长度）不越界。

## 架构与安装

根门面 [`wasm_wasm.k`](wasm_wasm.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import wasm_wasm;`：

```sh
k add kense-labs/k-wasm-wasm --version "^0.1.0"
k lock
k audit
```

## 本地验证与版本演进

[实现](wasm_wasm.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：合法与截断/坏魔数/坏版本/越界段二进制共 32 组 WASM 模块解析。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
