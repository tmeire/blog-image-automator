# Blog Image Automator Skill

A [Gemini CLI](https://geminicli.com) skill to automate the generation, optimization, and integration of blog header images using the [Nano Banana](https://github.com/gemini-cli-extensions/nanobanana) extension (Imagen 3).

## Features
- **Style-Aware Generation**: Automatically reads your `BLOG_IMAGE_STYLE.md` to ensure every image matches your brand.
- **WebP Optimization**: Converts high-res PNGs to lightweight WebP images using `cwebp`.
- **Project Integration**: Smart agentic updates to your templates and metadata files.

## Installation

1. **Prerequisites**:
   - Install [Gemini CLI](https://geminicli.com/docs/get-started).
   - Install the [Nano Banana extension](https://github.com/gemini-cli-extensions/nanobanana).
   - Install `webp` (e.g., `brew install webp`).

2. **Download the Skill**:
   Download the `.skill` file from the releases.

3. **Install**:
   ```bash
   gemini skills install blog-image-automator.skill --scope user
   ```

4. **Reload**:
   Run `/skills reload` in your active Gemini session.

## Usage

Simply ask Gemini CLI to generate an image for a specific post:

> "Generate a header image for the blog post about 'Optimizing Go Binaries' using the blog-image-automator skill."

## How it Works
1. The skill searches your root directory for a style guide (e.g., `BLOG_IMAGE_STYLE.md`).
2. It analyzes your blog post topic to find suitable technical metaphors.
3. It calls Nano Banana to generate a 1:1 square image.
4. It optimizes the image to WebP and moves it to your images folder.
5. It updates your templates to use the new asset.

## Creating Your Style Guide
For best results, create a `BLOG_IMAGE_STYLE.md` in your project root with rules for:
- **Protagonists** (e.g., "Use a Gopher for Go topics").
- **Color Palette** (e.g., "Saturated electric pastels").
- **Texture** (e.g., "Heavy stipple-grain").
- **Composition** (e.g., "3/4 isometric perspective").
