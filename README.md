# k-workflow-cache

K0949 · 缓存服务接口 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

CI 缓存键查找器，优先精确匹配主键，其次回退前缀恢复键（restore_key），禁止跨分支作用域越权读取。

## 架构与安装

根门面 [`workflow_cache.k`](workflow_cache.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import workflow_cache;`：

```sh
k add kense-labs/k-workflow-cache --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](workflow_cache.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：作用域匹配、主键精确命中、恢复键前缀回退与未命中组合共 32 组缓存查找。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
