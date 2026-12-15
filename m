Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D644F606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P+mubMpF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8EB2E10E5DA;
	Tue, 15 Dec 2026 04:33:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4928910E5D7
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 04:31:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797309070; x=1828845070;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=0YinRlXFmsydnmdppt3SzPlxfxZmPd/IluVbkXYrl4w=;
 b=P+mubMpFQWGpSpffdr87+pRzSNfLnZC4uYlPUehMpZGJMTMf9NWm5ID0
 FRo1E7RopCUN4COuB/IMsL1H/9yetZo+W924sE9aVTiKoWk2Bt+09bklX
 8JjZ7TNL1CtXozws2TanI60+qtTFCdiiyZnl3K68x5j8NV05GKlUQf+Fv
 L9iaJAUS/B9Fc+ITcB9ptKcSBPwRF7+jW8KF+pkTPbpFlPWw3n4xNKNls
 bE+HxI+O+PGqdN9Q1nojGTro05Cy9U0+ydGyA+eJ3K12WRULogfNA9UpE
 7R35WG1fpU6jw8GS4g1F4R0FAK9Y3FR6Xt5HJkJvNfmA3VXYfLqa6CKDm Q==;
X-CSE-ConnectionGUID: yG+qLiXuQauRmsJzMJR/Hg==
X-CSE-MsgGUID: 7D0jhguiQhuMznUk256QRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6371668"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6371668"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:31:10 -0800
X-CSE-ConnectionGUID: 5ZabczNqQkeOOeSJvKc0Og==
X-CSE-MsgGUID: vVUhJj0/S9SiM1tZLp2G8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="17053243"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:31:09 -0800
From: Pawel Sikora <pawel.sikora@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t v1 1/1] docs: move from MkDocs to Zensical
Date: Tue, 15 Dec 2026 05:30:49 +0100
Message-ID: <20261215043054.363429-2-pawel.sikora@intel.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261215043054.363429-1-pawel.sikora@intel.com>
References: <20261215043054.363429-1-pawel.sikora@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As MkDocs is in maintenance phase and is moving to Zensical, this patch
provides a transition to support Zensical in IGT docs.

Additionally, support for API reference build using the standalone cdoc
command, which supports Zensical framework, is added.

Removing mkdocs.yml, as it is not needed, zensical.toml and cdoc.toml
are replacing it.

Signed-off-by: Pawel Sikora <pawel.sikora@intel.com>
---
 .gitlab-ci.yml             |  11 +-
 cdoc.toml                  |  42 ++++++++
 docs/lib-intro.md          |  23 ++++
 docs/requirements-docs.txt |   6 +-
 mkdocs.yml                 | 178 -------------------------------
 zensical.toml              | 209 +++++++++++++++++++++++++++++++++++++
 6 files changed, 283 insertions(+), 186 deletions(-)
 create mode 100644 cdoc.toml
 create mode 100644 docs/lib-intro.md
 delete mode 100644 mkdocs.yml
 create mode 100644 zensical.toml

diff --git a/.gitlab-ci.yml b/.gitlab-ci.yml
index 34daba4d5..98ea8c143 100644
--- a/.gitlab-ci.yml
+++ b/.gitlab-ci.yml
@@ -77,12 +77,13 @@ build:tests-fedora:
     - meson setup --prefix=/opt/igt $MESON_OPTIONS build
     - pip install -r docs/requirements-docs.txt
     - ninja -C build -j${FDO_CI_CONCURRENT:-4} || ninja -C build -j 1
-    - ninja -C build -j${FDO_CI_CONCURRENT:-4} igt-gpu-tools-doc
-    - mkdocs build
+    - cdoc generate --config zensical.toml --cdoc-config cdoc.toml --output .build/igt-docs
+    - zensical build -f .build/igt-docs/zensical.toml
     - DESTDIR="$PWD/installdir" ninja -C build install
   artifacts:
     paths:
       - build
+      - .build
       - site
       - installdir
 
@@ -246,9 +247,9 @@ pages:
   script:
     - ninja -C build -j${FDO_CI_CONCURRENT:-4} igt-gpu-tools-doc
     - pip install -r docs/requirements-docs.txt
-    - cp -r build/docs/reference/igt-gpu-tools/html/ docs/api_reference
-    - mkdocs build
-    - cp -r site public
+    - cdoc generate --config zensical.toml --cdoc-config cdoc.toml --output .build/igt-docs
+    - zensical build -f .build/igt-docs/zensical.toml
+    - cp -r .build/igt-docs/site public
   artifacts:
     paths:
       - public
diff --git a/cdoc.toml b/cdoc.toml
new file mode 100644
index 000000000..f53276f09
--- /dev/null
+++ b/cdoc.toml
@@ -0,0 +1,42 @@
+[cdoc]
+project_name = "igt-gpu-tools"
+version_file = "meson.build"
+
+# Parsing
+parser = "clang"
+clang_args = ["-Ilib", "-Itests", "-Iinclude"]
+
+# Documentation generation
+autodoc = true
+autodoc_output_dir = "api_reference"
+autodoc_nav_title = "API Reference"
+
+appendix_code_usages = false
+custom_index_pages = ["docs/api-intro.md"]
+
+# Rendering
+convert_rst = true
+convert_gtkdoc = true
+
+# Core API
+[[cdoc.sources]]
+root = "lib"
+nav_title = "Core API"
+output_dir = "api_reference/lib"
+custom_index_pages = ["docs/lib-intro.md"]
+
+# Tests API
+[[cdoc.sources]]
+root = "tests"
+nav_title = "Tests API"
+output_dir = "api_reference/tests"
+extensions = [".c"]
+custom_index_pages = ["docs/tests-intro.md"]
+
+[cdoc.sources.igt]
+group_by = [
+    "category",
+    "mega_feature",
+    "sub_category",
+    "functionality",
+]
diff --git a/docs/lib-intro.md b/docs/lib-intro.md
new file mode 100644
index 000000000..8de792b3b
--- /dev/null
+++ b/docs/lib-intro.md
@@ -0,0 +1,23 @@
+## About the Core Library
+
+The `lib/` directory contains the shared support libraries that all IGT tests
+are built on. These modules handle everything from opening DRM devices and
+managing framebuffers to submitting GPU workloads, reading debugfs/sysfs, and
+collecting pipe CRCs for display validation.
+
+### Key areas
+
+- **DRM & device management** — :file:`drmtest.c`, :file:`igt_device.c`,
+  :file:`igt_device_scan.c`, :file:`ioctl_wrappers.c`
+- **KMS & display** — :file:`igt_kms.c`, :file:`igt_fb.c`, :file:`igt_draw.c`,
+  :file:`igt_pipe_crc.c`, :file:`igt_chamelium.c`
+- **GEM & memory** — :file:`gem.c`, :file:`gem_context.c`,
+  :file:`intel_allocator.c`, :file:`intel_batchbuffer.c`, :file:`intel_bufops.c`
+- **Kernel interfaces** — :file:`igt_debugfs.c`, :file:`igt_sysfs.c`,
+  :file:`igt_kmod.c`, :file:`igt_gt.c`
+- **Utilities** — :file:`igt_aux.c`, :file:`igt_core.c`, :file:`igt_rand.c`,
+  :file:`igt_stats.c`, :file:`igt_collection.c`
+
+Use the **A–Z Symbol Index** below to jump to any function, struct, or macro.
+Individual module pages include full function signatures, parameter tables,
+and cross-referenced types.
diff --git a/docs/requirements-docs.txt b/docs/requirements-docs.txt
index 9a6e5f0be..94e747296 100644
--- a/docs/requirements-docs.txt
+++ b/docs/requirements-docs.txt
@@ -1,3 +1,3 @@
-mkdocs
-mkdocs-minify-plugin
-mkdocs-material
+zensical
+mdx-linkify
+mkdocs-cdoc>=2.0.0
diff --git a/mkdocs.yml b/mkdocs.yml
deleted file mode 100644
index 1819b7b6c..000000000
--- a/mkdocs.yml
+++ /dev/null
@@ -1,178 +0,0 @@
-# Project information
-site_name: "IGT GPU Tools"
-site_description: 'Documentation about IGT GPU Tools'
-site_author: 'IGT Team'
-site_url: 'https://drm.pages.freedesktop.org/igt-gpu-tools'
-docs_dir: 'docs'
-site_dir: 'site'
-# Repo information
-repo_name: 'igt-gpu-tools'
-repo_url: 'https://gitlab.freedesktop.org/drm/igt-gpu-tools'
-
-# Navigation bar
-nav:
-  - Overview:
-    - How to start: 'index.md'
-  - Installation:
-    - How to install: 'building.md'
-    - How to cross build: 'cross-building.md'
-  - Usage:
-    - How to run tests: 'running_tests.md'
-    - What HW/SW could be used: 'platforms.md'
-  - Code:
-    - How to use the code: 'api.md'
-    - How to track/submit changes: 'patchwork.md'
-  - External tools:
-    - Chamelium: 'chamelium.md'
-  - Contributing:
-    - How to contribute: 'CONTRIBUTING.md'
-    - How to document tests: 'test_documentation.md'
-    - How to categorize tests: 'test_categories.md'
-    - How to blocklist tests: 'blocklists.md'
-    - How to filter tests per platform: 'platform_filtering.md'
-    - How to get code coverage: 'code_coverage.md'
-    - How to port new IGT driver: 'new_driver.md'
-    - How to plan a new test: 'test_plan.md'
-    - How to build this documentation: 'how_to_build_docs.md'
-    - Maintainers: 'MAINTAINERS.md'
-  - Issues:
-    - How to view/report an issue: 'issues.md'
-  - CI:
-    - CI infrastructure: "ci_infrastructure.md"
-    - Links to CI for a specific HW platform:
-      - Intel GFX CI: https://intel-gfx-ci.01.org
-  - Download: 'download.md'
-  - API Reference: 'api_reference/index.html'
-  - News: 'NEWS.md'
-  - FAQ: 'faq.md'
-
-extra:
-  repo_icon: 'gitlab'
-
-# Theme
-theme:
-  name: material
-  palette:
-    - media: "(prefers-color-scheme: light)"
-      primary: custom
-      accent: blue
-      toggle:
-        icon: material/link
-        name: Switch to dark mode
-    - media: "(prefers-color-scheme: dark)"
-      scheme: slate
-      primary: black
-      accent: blue
-      toggle:
-        icon: material/toggle-switch-off
-        name: Switch to light mode
-  # Font configuration
-  font:
-    text: Inter
-    code: JetBrains Mono
-
-  # Logo and favicon
-  repo: fontawesome/brands/gitlab
-  # Features
-  features:
-    # Navigation
-    - navigation.instant
-    - navigation.instant.prefetch
-    - navigation.instant.progress
-    - navigation.tracking
-    - navigation.sections
-    - navigation.expand
-    - navigation.path
-    - navigation.prune
-    - navigation.indexes
-    - navigation.top
-    - navigation.footer
-    - navigation.tabs
-    - navigation.tabs.sticky
-
-    # Table of contents
-    - toc.follow
-    - toc.integrate
-
-    # Search
-    - search.suggest
-    - search.highlight
-    - search.share
-
-    # Header
-    - header.autohide
-
-    # Content
-    - content.action.edit
-    - content.action.view
-    - content.code.copy
-    - content.code.select
-    - content.code.annotate
-    - content.tabs.link
-    - content.tooltips
-
-# Plugins
-plugins:
-  - search
-  - minify:
-      minify_html: true
-      minify_js: true
-      minify_css: true
-      htmlmin_opts:
-        remove_comments: true
-
-extra_css:
-  - css/extra.css
-
-markdown_extensions:
-  - abbr
-  - admonition
-  - attr_list
-  - def_list
-  - footnotes
-  - md_in_html
-  - toc:
-      permalink: true
-      title: On this page
-
-  # Python Markdown Extensions
-  - pymdownx.arithmatex:
-      generic: true
-  - pymdownx.betterem:
-      smart_enable: all
-  - pymdownx.caret
-  - pymdownx.mark
-  - pymdownx.tilde
-  - pymdownx.critic
-  - pymdownx.details
-  - pymdownx.emoji:
-      emoji_index: !!python/name:material.extensions.emoji.twemoji
-      emoji_generator: !!python/name:material.extensions.emoji.to_svg
-  - pymdownx.highlight:
-      anchor_linenums: true
-      line_spans: __span
-      pygments_lang_class: true
-  - pymdownx.inlinehilite
-  - pymdownx.keys
-  - pymdownx.mark
-  - pymdownx.smartsymbols
-  - pymdownx.snippets:
-      auto_append:
-        - includes/abbreviations.md
-  - pymdownx.superfences:
-      custom_fences:
-        - name: mermaid
-          class: mermaid
-          format: !!python/name:pymdownx.superfences.fence_code_format
-  - pymdownx.tabbed:
-      alternate_style: true
-      combine_header_slug: true
-      slugify: !!python/object/apply:pymdownx.slugs.slugify
-        kwds:
-          case: lower
-  - pymdownx.tasklist:
-      custom_checkbox: true
-  - pymdownx.blocks.caption
-  - pymdownx.blocks.details
-
-copyright: 'Made by IGT GPU Developers . SPDX-License-Identifier: MIT'
diff --git a/zensical.toml b/zensical.toml
new file mode 100644
index 000000000..04ec7773e
--- /dev/null
+++ b/zensical.toml
@@ -0,0 +1,209 @@
+# Project information
+[project]
+site_name = "IGT GPU Tools"
+site_description = "Documentation about IGT GPU Tools"
+site_author = "IGT Team"
+site_url = "https://drm.pages.freedesktop.org/igt-gpu-tools"
+docs_dir = "docs"
+site_dir = "site"
+
+# Repository information
+repo_name = "igt-gpu-tools"
+repo_url = "https://gitlab.freedesktop.org/drm/igt-gpu-tools"
+
+copyright = "Made by IGT GPU Developers . SPDX-License-Identifier: MIT"
+
+extra_css = [
+    "css/extra.css",
+]
+
+# Navigation bar
+nav = [
+    { "Overview" = [
+        { "How to start" = "index.md" },
+    ] },
+    { "Installation" = [
+        { "How to install" = "building.md" },
+        { "How to cross build" = "cross-building.md" },
+    ] },
+    { "Usage" = [
+        { "How to run tests" = "running_tests.md" },
+        { "What HW/SW could be used" = "platforms.md" },
+    ] },
+    { "Code" = [
+        { "How to use the code" = "api.md" },
+        { "How to track/submit changes" = "patchwork.md" },
+    ] },
+    { "External tools" = [
+        { "Chamelium" = "chamelium.md" },
+    ] },
+    { "Contributing" = [
+        { "How to contribute" = "CONTRIBUTING.md" },
+        { "How to document tests" = "test_documentation.md" },
+        { "How to categorize tests" = "test_categories.md" },
+        { "How to blocklist tests" = "blocklists.md" },
+        { "How to get code coverage" = "code_coverage.md" },
+        { "How to port new IGT driver" = "new_driver.md" },
+        { "How to plan a new test" = "test_plan.md" },
+        { "How to build this documentation" = "how_to_build_docs.md" },
+        { "Maintainers" = "MAINTAINERS.md" },
+    ] },
+    { "Issues" = [
+        { "How to view/report an issue" = "issues.md" },
+    ] },
+    { "CI" = [
+        { "CI infrastructure" = "ci_infrastructure.md" },
+        { "Links to CI for a specific HW platform" = [
+            { "Intel GFX CI" = "https://intel-gfx-ci.01.org" },
+        ] },
+    ] },
+    { "Download" = "download.md" },
+    { "News" = "NEWS.md" },
+    { "FAQ" = "faq.md" },
+    { "API Reference" = [] },
+]
+
+# Extra configuration
+[project.extra]
+repo_icon = "gitlab"
+
+# Theme
+[project.theme]
+variant = "classic"
+
+features = [
+    # Navigation
+    "navigation.instant",
+    "navigation.instant.prefetch",
+    "navigation.instant.progress",
+    "navigation.tracking",
+    "navigation.sections",
+    "navigation.expand",
+    "navigation.path",
+    "navigation.prune",
+    "navigation.indexes",
+    "navigation.top",
+    "navigation.footer",
+    "navigation.tabs",
+    "navigation.tabs.sticky",
+
+    # Table of contents
+    "toc.follow",
+
+    # Search
+    "search.suggest",
+    "search.highlight",
+    "search.share",
+
+    # Header
+    "header.autohide",
+
+    # Content
+    "content.action.edit",
+    "content.action.view",
+    "content.code.copy",
+    "content.code.select",
+    "content.code.annotate",
+    "content.tabs.link",
+    "content.tooltips",
+]
+
+# Light mode
+[[project.theme.palette]]
+media = "(prefers-color-scheme: light)"
+scheme = "default"
+primary = "custom"
+accent = "blue"
+toggle.icon = "material/link"
+toggle.name = "Switch to dark mode"
+
+# Dark mode
+[[project.theme.palette]]
+media = "(prefers-color-scheme: dark)"
+scheme = "slate"
+primary = "black"
+accent = "blue"
+toggle.icon = "material/toggle-switch-off"
+toggle.name = "Switch to light mode"
+
+# Font configuration
+[project.theme.font]
+text = "Inter"
+code = "JetBrains Mono"
+
+# Repository icon
+[project.theme.icon]
+repo = "fontawesome/brands/gitlab"
+
+# Plugins
+[project.plugins.search]
+enabled = true
+
+[project.plugins.minify]
+enabled = true
+minify_html = true
+minify_js = true
+minify_css = true
+css_files = ["css/extra.css"]
+
+# Markdown extensions
+[project.markdown_extensions]
+pymdownx.magiclink = {}
+abbr = {}
+admonition = {}
+attr_list = {}
+def_list = {}
+footnotes = {}
+md_in_html = {}
+
+# Table of contents
+toc.permalink = true
+toc.title = "On this page"
+
+# Python Markdown Extensions
+pymdownx.arithmatex.generic = true
+pymdownx.betterem.smart_enable = "all"
+pymdownx.caret = {}
+pymdownx.mark = {}
+pymdownx.tilde = {}
+pymdownx.critic = {}
+pymdownx.details = {}
+pymdownx.inlinehilite = {}
+pymdownx.keys = {}
+pymdownx.smartsymbols = {}
+pymdownx.blocks.caption = {}
+pymdownx.blocks.details = {}
+
+# Emoji
+[project.markdown_extensions.pymdownx.emoji]
+emoji_index = "zensical.extensions.emoji.twemoji"
+emoji_generator = "zensical.extensions.emoji.to_svg"
+
+# Syntax highlighting
+[project.markdown_extensions.pymdownx.highlight]
+anchor_linenums = true
+line_spans = "__span"
+pygments_lang_class = true
+
+# Snippets
+[project.markdown_extensions.pymdownx.snippets]
+auto_append = [
+    "includes/abbreviations.md",
+]
+
+# SuperFences and Mermaid
+[project.markdown_extensions.pymdownx.superfences]
+custom_fences = [
+    { name = "mermaid", class = "mermaid", format = "pymdownx.superfences.fence_code_format" },
+]
+
+# Content tabs
+[project.markdown_extensions.pymdownx.tabbed]
+alternate_style = true
+combine_header_slug = true
+slugify.object = "pymdownx.slugs.slugify"
+slugify.kwds.case = "lower"
+
+# Task lists
+[project.markdown_extensions.pymdownx.tasklist]
+custom_checkbox = true
-- 
2.51.0

