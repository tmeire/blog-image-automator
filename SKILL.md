---
name: blog-image-automator
description: Automates the generation, processing, and optimization of blog post header images using Imagen 3.
---

# Blog Image Automator

This skill manages the lifecycle of blog post header images, ensuring they follow a consistent visual style and are optimized for the web.

## Workflow

### 1. Style Discovery
- **Search for Style Guide**: Look for a `BLOG_IMAGE_STYLE.md` or similar document in the root of the workspace.
- **Identify Rules**: Extract core visual requirements (aspect ratio, palette, protagonists, texture, perspective).
- **Default (Optional)**: If no style guide is found, ask the user if they would like to define one or use a "General Playful Technical" style.

### 2. Topic Analysis
- Identify the blog post's topic, primary metaphors, and the desired filename (slug).
- Determine if the post relates to a specific technology (e.g., Go, Python) to choose the correct protagonist (e.g., Go Gopher).

### 3. Image Generation
- Use `mcp_nanobanana_generate_image` with a detailed prompt that incorporates both the blog topic and the found style rules.
- **Recommended Prompt Structure:**
    - "[Aspect Ratio] [Subject] in [Style Name] style..."
    - Detail the character, action, environment, and specific technical metaphors.
    - Specify palette and texture (e.g., "heavy stipple-grain").

### 4. Processing & Optimization
- Use the included script to convert the generated PNG to WebP.
- **Command:** `bash scripts/process_image.sh <input_png_path> <slug> [output_dir]`
- Default output directory is `static/images/blog`.

### 5. Integration
- The agent should scan the project to identify where the image needs to be updated.
- **Common targets:**
    - Blog post HTML/Markdown templates (JSON-LD, meta tags, `<figure>`).
    - Teaser lists or index pages.
    - Database/Handler files containing image metadata.

## Bundled Resources
- `scripts/process_image.sh`: Automates WebP conversion via `cwebp`.
