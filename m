Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94664606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:02:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=qLD0gP9N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48B0810F0C5;
	Thu, 17 Dec 2026 22:01:57 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B98D710F09B
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544667;
 bh=wOqevz6QiWl3ebN0T0Ft1SfVjrDtANukcBJO6xeWI+M=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=qLD0gP9NrHesdjpNSBEV0+0GEhyju5lRAWb1v8VvthLxD/m4DuLMCmbrDeyIEoahy
 NBw3OGNzNkTDtHguwrHSNfF6q81Xye1M2jMzY1/v5L+08Vm5oYJrhbKfF212kIZrdl
 4nD+y1yMNSL6IOlniA0eEidAmNlDy3tqXEpg05cME4njADhjhxJ3jNDBOtHlGxxvNr
 ykYlx+JQneIhDndgV/0fXjSywY0DSrRjxQSw+asFSYgblN0FsH/qE5k/XlNn1npJm4
 sG1Ds8j93ujbt3+S+jLQaqkVfO3twrqFc2WbggFQbyegi+HEmezsSZPBtg9vwUH5Xe
 BRlsHShSqL1LQ==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 6EB5C17E1072;
 Thu, 17 Dec 2026 22:57:47 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 5/7] lib/igt_fb: use a temporary framebuffer for FNV1A
 hash computing
Date: Thu, 17 Dec 2026 16:54:33 -0500
Message-ID: <20261217215722.171879-6-simon.zeni@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217215722.171879-1-simon.zeni@collabora.com>
References: <20261217215722.171879-1-simon.zeni@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Zeni <simon.zeni@collabora.com>

The function originally accepts framebuffers only in the DRM_FORMAT_XRGB8888 or
DRM_FORMAT_XRGB2101010 format to compute the fnv1a hash of its content.

This change introduces a temporary framebuffer to convert a provided framebuffer in another format
into a DRM_FORMAT_XRGB8888 framebuffer before computing its hash.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 lib/igt_fb.c | 45 ++++++++++++++++++++++++++++++---------------
 1 file changed, 30 insertions(+), 15 deletions(-)

diff --git a/lib/igt_fb.c b/lib/igt_fb.c
index 5242d4961..cb50b3a4d 100644
--- a/lib/igt_fb.c
+++ b/lib/igt_fb.c
@@ -5283,16 +5283,27 @@ int igt_fb_get_fnv1a_crc(struct igt_fb *fb, igt_crc_t *crc)
 	uint32_t hash;
 	void *map;
 	char *ptr;
-	int x, y, cpp = igt_drm_format_to_bpp(fb->drm_format) / 8;
-	uint32_t stride = fb->strides[0];
-
-	if (fb->num_planes != 1)
-		return -EINVAL;
+	int x, y, cpp;
+	uint32_t stride;
+	igt_fb_t tmp_fb, *current;
+
+	if (fb->drm_format != DRM_FORMAT_XRGB8888 && fb->drm_format != DRM_FORMAT_XRGB2101010) {
+		unsigned int fb_id;
+		fb_id = igt_create_fb_with_bo_size(fb->fd, fb->width, fb->height,
+						   DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR,
+						   fb->color_encoding, fb->color_range,
+						   &tmp_fb, 0, 0);
+		igt_require(fb_id > 0);
+
+		current = &tmp_fb;
+	} else {
+		current = fb;
+	}
 
-	if (fb->drm_format != DRM_FORMAT_XRGB8888 && fb->drm_format != DRM_FORMAT_XRGB2101010)
-		return -EINVAL;
+	cpp = igt_drm_format_to_bpp(current->drm_format) / 8;
+	stride = current->strides[0];
 
-	ptr = igt_fb_map_buffer(fb->fd, fb);
+	ptr = igt_fb_map_buffer(current->fd, current);
 	igt_assert(ptr);
 	map = ptr;
 
@@ -5303,22 +5314,22 @@ int igt_fb_get_fnv1a_crc(struct igt_fb *fb, igt_crc_t *crc)
 	 */
 	line = malloc(stride);
 	if (!line) {
-		munmap(map, fb->size);
+		munmap(map, current->size);
 		return -ENOMEM;
 	}
 
 	hash = FNV1a_OFFSET_BIAS;
 
-	for (y = 0; y < fb->height; y++, ptr += stride) {
+	for (y = 0; y < current->height; y++, ptr += stride) {
 
-		igt_memcpy_from_wc(line, ptr, fb->width * cpp);
+		igt_memcpy_from_wc(line, ptr, current->width * cpp);
 
-		for (x = 0; x < fb->width; x++) {
+		for (x = 0; x < current->width; x++) {
 			uint32_t pixel = le32_to_cpu(line[x]);
 
-			if (fb->drm_format == DRM_FORMAT_XRGB8888)
+			if (current->drm_format == DRM_FORMAT_XRGB8888)
 				pixel &= 0x00ffffff;
-			else if (fb->drm_format == DRM_FORMAT_XRGB2101010)
+			else if (current->drm_format == DRM_FORMAT_XRGB2101010)
 				pixel &= 0x3fffffff;
 
 			hash ^= pixel;
@@ -5330,7 +5341,11 @@ int igt_fb_get_fnv1a_crc(struct igt_fb *fb, igt_crc_t *crc)
 	crc->crc[0] = hash;
 
 	free(line);
-	igt_fb_unmap_buffer(fb, map);
+	igt_fb_unmap_buffer(current, map);
+
+	if (current->fb_id == tmp_fb.fb_id)
+		igt_remove_fb(tmp_fb.fd, &tmp_fb);
+
 
 	return 0;
 }
-- 
2.53.0

