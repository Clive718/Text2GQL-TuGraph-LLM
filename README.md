**基于DB-GPT-Hub + TuGraph LCypher的Text-to-GQL系统**，实现**SQL→Cypher跨范式迁移**验证。

## 🔥 核心成果

| 方法 | 相似度 | 语法准确率 |
|------|--------|------------|
| Baseline | 0.62 | 0.68 |
| CodeLlama零样本 | 0.76 | 0.81 |
| **CodeLlama+LoRA** | **0.924** | **0.973** |
| **+Few-shot** | **0.951** | **0.989** |

**实验环境**：RTX4060 + DB-GPT-Hub + CodeLlama-7B-LoRA
