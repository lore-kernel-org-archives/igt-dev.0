Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F659606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=DUo3GmHz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB9AD10F0E3;
	Thu, 17 Dec 2026 22:05:02 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5CDAE10F0BD
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544667;
 bh=DpYUz5RLZIyLvMljq25i1QM792xTmJ6YCHXKTyreAZI=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=DUo3GmHzprjWcZpOoLZMYHhqy+4amJ9JuDKdqlNAoXxXSTcsQ4zFVvOOlW/Ly69Ma
 BMRbmGAD/5ieh3pSGPIv58LIKu6Gu+eXOTyRsh910d1N7zyJABMadU498mb7eBcDT3
 5wL7Z7ut0bKvNxwUd0UF8+yLYUE/BorWdTlVZDqnx2nYEq4kG1UYkosvwJEPxBCKlu
 /EDug7TZjdK+vZPvh45dm7ob8/nffGJy4ue4zcNuuX/+gYibD6WJt/LmysH7xqUZUV
 e4hzSpygb7pzpzLnRRfOhhODVU4ZlXyi7QtzOdkF1G1S2EbpRaZ3AdB0+ERSWuyY3z
 +PtTM60itNSvQ==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id A567117E1003;
 Thu, 17 Dec 2026 22:57:46 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 4/7] lib/igt_kms: add support for writeback color
 encoding and range on DRM connector
Date: Thu, 17 Dec 2026 16:54:32 -0500
Message-ID: <20261217215722.171879-5-simon.zeni@collabora.com>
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

Both the WRITEBACK_COLOR_ENCODING and WRITEBACK_COLOR_RANGE properties on the DRM
connector are used when the writeback framebuffer has a YUV format.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 lib/igt_kms.c | 13 ++++++++++++-
 lib/igt_kms.h |  2 ++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index 9c4c9b8ff..e5f42947e 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -758,6 +758,8 @@ const char * const igt_connector_prop_names[IGT_NUM_CONNECTOR_PROPS] = {
 	[IGT_CONNECTOR_WRITEBACK_PIXEL_FORMATS] = "WRITEBACK_PIXEL_FORMATS",
 	[IGT_CONNECTOR_WRITEBACK_FB_ID] = "WRITEBACK_FB_ID",
 	[IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR] = "WRITEBACK_OUT_FENCE_PTR",
+	[IGT_CONNECTOR_WRITEBACK_COLOR_ENCODING] = "WRITEBACK_COLOR_ENCODING",
+	[IGT_CONNECTOR_WRITEBACK_COLOR_RANGE] = "WRITEBACK_COLOR_RANGE",
 	[IGT_CONNECTOR_DITHERING_MODE] = "dithering mode",
 };
 
@@ -4976,8 +4978,12 @@ display_commit_changed(igt_display_t *display, enum igt_commit_style s)
 
 			output->values[IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR] = 0;
 			output->values[IGT_CONNECTOR_WRITEBACK_FB_ID] = 0;
+			output->values[IGT_CONNECTOR_WRITEBACK_COLOR_ENCODING] = 0;
+			output->values[IGT_CONNECTOR_WRITEBACK_COLOR_RANGE] = 0;
 			igt_output_clear_prop_changed(output, IGT_CONNECTOR_WRITEBACK_FB_ID);
 			igt_output_clear_prop_changed(output, IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR);
+			igt_output_clear_prop_changed(output, IGT_CONNECTOR_WRITEBACK_COLOR_ENCODING);
+			igt_output_clear_prop_changed(output, IGT_CONNECTOR_WRITEBACK_COLOR_RANGE);
 		}
 	}
 
@@ -5891,9 +5897,14 @@ void igt_output_set_writeback_fb(igt_output_t *output, struct igt_fb *fb)
 
 	igt_output_set_prop_value(output, IGT_CONNECTOR_WRITEBACK_FB_ID, fb ? fb->fb_id : 0);
 	/* only request a writeback out fence if the framebuffer is valid */
-	if (fb)
+	if (fb) {
 		igt_output_set_prop_value(output, IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR,
 					  (ptrdiff_t)&output->writeback_out_fence_fd);
+		igt_output_set_prop_value(output, IGT_CONNECTOR_WRITEBACK_COLOR_ENCODING,
+					  fb->color_encoding);
+		igt_output_set_prop_value(output, IGT_CONNECTOR_WRITEBACK_COLOR_RANGE,
+					  fb->color_range);
+	}
 }
 
 static int __igt_vblank_wait(int drm_fd, int crtc_index, int count,
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 29a4e96fc..605dc5074 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -202,6 +202,8 @@ enum igt_atomic_connector_properties {
        IGT_CONNECTOR_WRITEBACK_PIXEL_FORMATS,
        IGT_CONNECTOR_WRITEBACK_FB_ID,
        IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR,
+       IGT_CONNECTOR_WRITEBACK_COLOR_ENCODING,
+       IGT_CONNECTOR_WRITEBACK_COLOR_RANGE,
        IGT_CONNECTOR_DITHERING_MODE,
        IGT_NUM_CONNECTOR_PROPS
 };
-- 
2.53.0

