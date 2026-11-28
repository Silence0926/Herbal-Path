# Herbal Path | 本草问道

**A first-person, stylized 3D traditional Chinese medicine learning game.**  
**一款第一人称、风格化 3D 中医学习游戏。**

Repository: https://github.com/Silence0926/Herbal-Path

## Project Status / 项目状态

**Stage:** Foundation prototype / 基础原型阶段  
**Engine:** Godot 4.3.0  
**Language:** GDScript  
**Rendering baseline:** Godot Compatibility renderer.

The repository contains the initial Godot project scaffold, first-person controller blockout, and bilingual project, technical, and acceptance documents. The project has passed a cloud headless import/parse check and main-scene launch using Godot 4.3.0. This does not establish interactive visual quality, Windows runtime compatibility, or device performance. The scene remains a foundation prototype candidate, not a completed game.

当前仓库包含 Godot 工程初始骨架、第一人称控制器占位实现，以及中英双语项目、技术和验收文档。项目已在 Godot 4.3.0 云端无头环境通过资源导入/解析检查，并成功启动主场景。这不代表交互画面、Windows 实际运行或设备性能已经通过验证。当前仍是基础原型，不是完成品。

## Confirmed Direction / 已确认方向

- First-person immersive camera / 沉浸式第一人称镜头
- Visible player hands / 可见玩家双手
- Connected world experience / 连续连接的世界体验
- Stylized 3D art direction / 风格化 3D 美术方向
- Learning pillars: materia medica, four examinations, and treatment concepts / 学习支柱：本草、四诊与治法概念

## Documentation / 文档

- [Project Charter / 项目章程](docs/PROJECT_CHARTER.md)
- [Technical Baseline / 技术基线](docs/TECHNICAL_BASELINE.md)
- [Acceptance Criteria / 验收标准](docs/ACCEPTANCE_CRITERIA.md)

## Run / 运行

1. Install Godot 4.3.0 (standard, non-.NET build).
2. Import this repository as a Godot project.
3. Run the configured main scene at `res://scenes/main.tscn`.

## Windows Build Artifact / Windows 构建产物

GitHub Actions exports a Windows x86_64 executable using the committed `Windows Desktop` preset. After a successful workflow run, download **Herbal-Path-Windows-x86_64** from the run's **Artifacts** section. Artifacts are retained for 7 days.

The CI export proves that the project can be packaged by the cloud runner. It does not prove that the executable launches correctly on a clean Windows computer; that remains a separate acceptance test. The unsigned prototype build may trigger Windows SmartScreen warnings.

GitHub Actions 会使用仓库中的 `Windows Desktop` 预设导出 Windows x86_64 可执行文件。工作流程成功后，可在该次运行页面的 **Artifacts** 区域下载 **Herbal-Path-Windows-x86_64**，产物保留 7 天。

云端成功导出只证明构建打包流程可用，不代表程序已在干净的 Windows 电脑上成功启动；后者仍需单独验收。当前原型未进行代码签名，Windows SmartScreen 可能显示警告。

## Controls / 操作

| Action | Keyboard |
|---|---|
| Move | WASD |
| Look | Mouse |
| Jump | Space |
| Sprint | Left Shift |
| Interact | E |
| Release mouse | Esc |
| Recapture mouse | Click |

## Safety / 安全说明

This is an educational game, not a medical device or a source of personal medical advice. Medical, botanical, and pharmacological learning content must be sourced and reviewed by qualified subject-matter experts before release.
