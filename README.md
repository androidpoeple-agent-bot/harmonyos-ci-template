# HarmonyOS CI Template

基于 GitHub Actions 的无头鸿蒙（HarmonyOS API 26 / Stage 模型）静态检查与 HAP 构建模板，无需在本地安装 DevEco Studio 或占用沙箱磁盘空间。

## 特性

- **零本地磁盘占用**：依托 `ubuntu-latest`（公开仓库免费 4 vCPU / 16 GB RAM / 14 GB SSD）和容器镜像 `ghcr.io/dalongzhuazi/harmonyos-ci:api26r`（HarmonyOS 26.0.0 / API 26 正式版）。
- **自动化验证闭环**：每次 `push` / `pull_request` / 手动触发自动执行 `ohpm install --all` → `codelinter -s .` → `hvigorw assembleHap` → 产物校验并上传 `hap-unsigned` Artifact。
- **支持切换镜像版本**：可通过 `workflow_dispatch` 的 `image` 参数覆盖容器镜像（例如切换 `api24` / `api23` 或私有 GHCR 镜像）。

## 快速使用（从沙箱 CLI 操作）

```bash
# 手动触发一次构建
gh workflow run harmonyos-ci.yml -R androidpoeple-agent-bot/harmonyos-ci-template

# 跟踪最新一次运行日志
gh run watch -R androidpoeple-agent-bot/harmonyos-ci-template

# 查看失败日志
gh run view --log-failed -R androidpoeple-agent-bot/harmonyos-ci-template

# 下载构建产物 (.hap)
gh run download -R androidpoeple-agent-bot/harmonyos-ci-template -n hap-unsigned -D /tmp/hap-out
```

## 安全与正式发布建议

- 当前默认容器镜像 `ghcr.io/dalongzhuazi/harmonyos-ci:api26r` 来自社区维护，适合学习、ArkTS 静态检查和未签名 Debug 验证。
- 涉及正式项目或正式签名发布时，建议自行从华为开发者官网下载并校验 `commandline-tools-linux-x64`，构建私有 GHCR 镜像并通过 `CI_IMAGE` 替换，同时将签名证书（`.p12` / `.cer` / `.p7b`）与口令放入 GitHub Secrets。
