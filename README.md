# k-collab-membership

K1902 · 团队成员关系 · **v0.1.1** · K `>=0.8.5` · [MIT](LICENSE) · [生态目录](https://github.com/kense-labs/kense/tree/main/ecosystem)

团队成员关系管理与乐观锁版本控制，防止重复添加成员、越界超出席位上限或过期版本写入。

## 架构与安装

根门面 [`collab_membership.k`](collab_membership.k) 暴露公开类型与 API，核心实现隔离在 [`internal/`](internal/) 目录。

在消费项目运行以下命令安装并锁定兼容版本，随后在源码中 `import collab_membership;`：

```sh
k add kense-labs/k-collab-membership --version "^0.1.1"
k lock
k audit
```

## 本地验证与版本演进

[实现](collab_membership.k) · [端到端测试](tests/e2e.k) · [形式化验证与反例](verification/README.md) · [变更日志](CHANGELOG.md)

```sh
k task ci
# 或分步执行：
k install --locked --offline
k test --locked --offline
k verify
k build --locked --offline
k publish --dry-run
```

验证域：席位容量、重复成员与乐观锁版本共 16 组成员关系验证。

[设计](DESIGN.md)、[接口草案](API.md)与[验收规划](ACCEPTANCE.md)保留立项约定；版本演进遵循 [SemVer 2.0.0](https://github.com/kense-labs/kense/blob/main/ecosystem/VERSIONING.md)。
