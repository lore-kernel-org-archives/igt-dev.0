Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0EF4606A323
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=GkZJdNUX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8418811341C;
	Thu, 17 Dec 2026 22:00:56 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 937E310F0B4
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544666;
 bh=Jf+UjvmiMXJzNyfc32mkJN0gBOC9dxsSshbraFwW76I=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=GkZJdNUXfqr0MQSYJ3OHC3M4fegDuSF6m+445kjs2c1QlR+X26L4cFFs7kt7doWLX
 R+CN01G0maAcg/+G+x/+K/Vwe6RQxNGmCXXLtCq5sr/0PVzi8+3UsghwMiOT4oO/Hy
 cGosQQjiBayRD+ayeLRbgEcc87eOlPtTsVYibOn5gvwhWpxdpTKHf2UEkKjdrMKtUm
 u8p9k77Si+Qw+6oBkpJp5kAOhYarrFWfoCvlzu5406t5aKdFp/gE+Q+asL4UVvrv22
 cu33ZnVDWcx1hehKxeNKIqZCCufc0I+0KiJalG3EweaOilI4Ig/jj3lLZ01u65kzyk
 ss3C3VTCDxVIw==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id DBE0517E0EA9;
 Thu, 17 Dec 2026 22:57:45 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 3/7] tests/kms_writeback: remove unused fourcc_color
 argument from writeback_sequence function
Date: Thu, 17 Dec 2026 16:54:31 -0500
Message-ID: <20261217215722.171879-4-simon.zeni@collabora.com>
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

With the previous commit moving away from hardcoded colours, the `fourcc_color` argument of the
function is not used anymore. This patches reuses the DRM format from the output_fb argument in
the only use left and cleans up the argument from the function.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 tests/kms_writeback.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index 3c686a82f..0bb17a0a2 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -306,7 +306,7 @@ static void get_and_wait_out_fence(igt_output_t *output)
 
 static void writeback_sequence(igt_output_t *output, igt_plane_t *plane,
 			       igt_fb_t *in_fb, igt_fb_t *out_fbs[],
-			       int n_commits, uint32_t fourcc_color)
+			       int n_commits)
 {
 	int i = 0;
 
@@ -379,33 +379,32 @@ static void writeback_sequence(igt_output_t *output, igt_plane_t *plane,
 }
 
 static void writeback_check_output(igt_output_t *output, igt_plane_t *plane,
-				   igt_fb_t *input_fb, igt_fb_t *output_fb,
-				   uint32_t fourcc_color)
+				   igt_fb_t *input_fb, igt_fb_t *output_fb)
 {
 	igt_fb_t *out_fbs[2] = { 0 };
 	igt_fb_t second_out_fb;
 	unsigned int fb_id;
 
 	/* One commit, with a writeback. */
-	writeback_sequence(output, plane, input_fb, &output_fb, 1, fourcc_color);
+	writeback_sequence(output, plane, input_fb, &output_fb, 1);
 
 	/* Two commits, the second with no writeback */
 	out_fbs[0] = output_fb;
-	writeback_sequence(output, plane, input_fb, out_fbs, 2, fourcc_color);
+	writeback_sequence(output, plane, input_fb, out_fbs, 2);
 
 	/* Two commits, both with writeback */
 	out_fbs[1] = output_fb;
-	writeback_sequence(output, plane, input_fb, out_fbs, 2, fourcc_color);
+	writeback_sequence(output, plane, input_fb, out_fbs, 2);
 
 	fb_id = igt_create_fb(output_fb->fd, output_fb->width, output_fb->height,
-			      fourcc_color,
+			      output_fb->drm_format,
 			      igt_fb_mod_to_tiling(0),
 			      &second_out_fb);
 	igt_require(fb_id > 0);
 
 	/* Two commits, with different writeback buffers */
 	out_fbs[1] = &second_out_fb;
-	writeback_sequence(output, plane, input_fb, out_fbs, 2, fourcc_color);
+	writeback_sequence(output, plane, input_fb, out_fbs, 2);
 
 	igt_remove_fb(output_fb->fd, &second_out_fb);
 }
@@ -685,7 +684,7 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 				      &output_fb);
 		igt_require(fb_id > 0);
 
-		writeback_check_output(output, plane, &input_fb, &output_fb, DRM_FORMAT_XRGB8888);
+		writeback_check_output(output, plane, &input_fb, &output_fb);
 
 		igt_remove_fb(display.drm_fd, &output_fb);
 	}
@@ -702,7 +701,7 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 				      &output_fb);
 		igt_require(fb_id > 0);
 
-		writeback_check_output(output, plane, &input_fb_10bit, &output_fb, DRM_FORMAT_XRGB2101010);
+		writeback_check_output(output, plane, &input_fb_10bit, &output_fb);
 
 		igt_remove_fb(display.drm_fd, &output_fb);
 	}
-- 
2.53.0

