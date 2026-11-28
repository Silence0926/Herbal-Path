# Herbal Path — Project Charter
# 《本草问道》— 项目章程

## 1. Product Vision / 产品愿景

Herbal Path is a first-person, stylized 3D learning game that introduces players to traditional Chinese medicine through exploration, observation, guided clinical-learning scenarios, and interactive study.

《本草问道》是一款第一人称、风格化 3D 中医学习游戏。玩家通过世界探索、药材观察、引导式诊疗案例与互动学习，逐步认识中医知识。

This is an educational game, not a medical diagnosis or treatment product.
本项目是教育游戏，不是医疗诊断或治疗产品。

## 2. Confirmed Experience Direction / 已确认体验方向

- Perspective: first-person.
- Hands: visible; current blockout meshes are temporary proxies, not final hand assets.
- Camera: immersive first-person camera.
- World: connected-world experience, with region streaming where appropriate.
- Visual direction: stylized 3D with coherent Chinese-inspired, hand-crafted art direction.
- Languages: Chinese and English documentation; in-game localization architecture is required.
- Target platforms: Windows, Web, Android, and iOS. Each platform must be validated before being described as supported.

## 3. Core Learning Pillars / 核心学习支柱

1. Materia Medica / 本草辨识: identify medicinal plants, inspect morphology, compare distinguishing features, and consult curated references.
2. Four Examinations / 四诊学习: learn inspection, listening and smelling, inquiry, and palpation through supervised fictional cases.
3. Treatment Learning / 治法学习: explore traditional treatment concepts through safe, non-prescriptive simulations.

The three pillars must form one coherent learning journey rather than unrelated mini-games.
三大模块必须融入同一学习旅程，而不是互不相关的小游戏。

## 4. Player Journey / 玩家旅程

Explore the academy, medicinal garden, nearby paths, forest, village, and clinic. Meet teachers and fictional residents, collect and inspect plants, consult the materia medica, and complete structured learning cases with feedback.

玩家探索师门、药园、山路、山林、村落与医馆，与师傅和虚构居民互动，采集并观察药材，查阅本草资料，并在教学反馈中完成学习案例。

## 5. Delivery Principles / 交付原则

- Build a playable vertical slice before expanding content.
- Keep confirmed requirements, implementation status, and unvalidated assumptions separate.
- Prefer maintainable, data-driven systems over one-off scripts.
- Protect credentials, private data, and third-party intellectual property.
- Do not claim a platform, feature, or test is complete until evidence exists.
- Require qualified subject-matter review for medical and pharmacognosy content.

## 6. Safety and Evidence / 安全与证据

Every educational entry must distinguish historical source statements, traditional TCM theory, modern botanical or pharmacological evidence, fictional teaching-case information, and game-only fictional content.

The game must not provide real-world self-diagnosis, prescriptions, dosage instructions, or procedural instructions for unsupervised treatment. Content requires source tracking and qualified review before release.

## 7. Initial Vertical Slice / 首个垂直切片

A small connected outdoor space, first-person movement, visible placeholder hands, a reusable interaction contract, one inspectable medicinal-plant specimen, a bilingual reference entry, and a simple guided learning interaction.

首个垂直切片：小型连续户外空间、第一人称移动、可见占位双手、可复用交互接口、一个可检查药材样本、一条双语资料，以及一个简单引导式学习交互。
