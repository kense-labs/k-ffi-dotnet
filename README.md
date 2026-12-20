# k-ffi-dotnet

K1037 · 托管调用桥 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

托管运行时调用桥，校验 AppDomain 存活、GC 固定句柄状态与参数封送上限。

## 架构与安装

根门面 [`ffi_dotnet.k`](ffi_dotnet.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import ffi_dotnet;`：

```sh
k add kense-labs/k-ffi-dotnet --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](ffi_dotnet.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：域存活、GC 固定标志与参数个数 0..10 共 36 组托管方法调用校验。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
