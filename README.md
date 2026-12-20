# k-terminal-recorder

K1260 · 会话回放 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

终端录制帧时间轴回放调度器，按单调递增时间戳与倍速因子推进帧索引并拒绝时间倒流帧。

## 架构与安装

根门面 [`terminal_recorder.k`](terminal_recorder.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import terminal_recorder;`：

```sh
k add kense-labs/k-terminal-recorder --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](terminal_recorder.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：前帧时间戳、当前帧时间戳、回放倍速与帧字节数共 48 组会话回放验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
