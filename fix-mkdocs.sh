#!/bin/bash

echo "🔧 修复 MkDocs 配置..."

# 1. 安装缺失的插件
echo "📦 安装缺失插件..."
python3 -m pip install --user mkdocs-git-revision-date-localized-plugin

# 2. 备份原配置
if [ -f mkdocs.yml ]; then
    echo "💾 备份原配置..."
    cp mkdocs.yml mkdocs.yml.backup
fi

# 3. 创建新的配置文件
echo "📝 创建新配置文件..."
cat > mkdocs.yml << 'YML'
site_name: 架构师 Skill 库
site_description: 资深研发架构师技能库
theme:
  name: material
  language: zh
  features:
    - navigation.tabs
    - navigation.sections
    - navigation.top
    - search.suggest
plugins:
  - search
markdown_extensions:
  - admonition
  - pymdownx.details
  - pymdownx.superfences
  - pymdownx.highlight
  - pymdownx.emoji:
      emoji_index: !!python/name:material.extensions.emoji.twemoji
      emoji_generator: !!python/name:material.extensions.emoji.to_svg
YML

# 4. 创建资源目录
echo "📁 创建资源目录..."
mkdir -p docs/assets/css docs/assets/js

# 5. 创建简单的首页
echo "📄 创建首页..."
cat > docs/index.md << 'MD'
# 架构师 Skill 库

欢迎使用架构师 Skill 库！

## Skill 分类

- **架构设计** - 微服务、高可用、数据架构
- **技术选型** - 框架、数据库、中间件  
- **代码质量** - 审查、优化、测试
- **项目管理** - 评审、债务、复盘
- **运维保障** - 监控、容量、灾备
MD

echo "✅ 修复完成！"
echo "🚀 运行 'mkdocs serve' 启动服务"
