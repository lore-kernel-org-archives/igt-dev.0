Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560C0606A686
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aqyJWAT0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0986010ED5C;
	Thu, 10 Dec 2026 15:47:42 +0000 (UTC)
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7399C112BF1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:46:21 +0000 (UTC)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99859876e19so426273241.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796917580; x=1797522380;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hVqip3PrpTOzai37Z1IQdnrE7/FN1wDKQ4NcRZpF83M=;
 b=aqyJWAT0vPrjuuv0129R8AJoyeIW6a0o0j1iyhMxvLvYgPwSGXEBOBvcVsdyuEy8XD
 cJ2YcDjtYj3pw08/v9ECp6MF+kP63hd6mH0CBxAKVeV5Snib0jELXvb9uUt48PEfX8e3
 g1Ga5S+O2E5wufn3JeS/Q2zDrVChjBJTt4DGitVpd3m7cpJRTVLuAG7mQex2BaQ5bAng
 85Jrnv2GkXW74GbxwzM8VNMRB2Yv/64HK5ojfYyS6me4WiXgwGkxpO1ZOMbXSAAX2Jn5
 mhMdoQ+3wxLGzNikCMyF3TLcHrAYCsj9HZLtLqOUs+Ty3Ew9ZS/nR1oggI+k8Een0lQb
 i0XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796917580; x=1797522380;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=hVqip3PrpTOzai37Z1IQdnrE7/FN1wDKQ4NcRZpF83M=;
 b=NYGYcX7eWrCo4tLAvLi65AzMGfsu9xxCF4RcOg8aAgLP2Ze/an1fEr0KOygJx5EJBL
 ocLrMQF54vyUX2jA44nnpnXPIdcFtbAsCP94IgXill/2Z0GHv1u0UB6jcBL3yLDhHsBW
 VzRuOWPNweFPXcu+AhGg1qG1eg00U+fmTvI03koh45Ci1risQswILX6Pkvwv2Xowv8K5
 7vRjHNNOXtf9cAz+WCPJ37U7sTY27epYCFg0w3vzt3UfiautKs+XZG66e8QtbWVFXPwm
 jiO6vu1mfN97NuB0eC+wQgG8HjSzu5UCUon787q6/A6bkrKekCSAQCQEDTLn+HsbPm5I
 iXJA==
X-Gm-Message-State: AB4q+uGblsf3e5WfauJmbvrCHfK/8pj5Ze8pqEPgub4nEtHt5g/u/ZCW
 AHrjJrJ7jT9q29hCFzDpSthfhvW6nNxAu/WsBx+L17mi4nI/PAm1pGigskHmcrf15xBSDzS2DZK
 Up8xeMpfXioq4HTlGbf2T9OqnXI9/O1SaOvV8h7baQWWnT2lyuYZ/K9y1ofjg3sjApTAsxo5DPa
 vhd9TjwI3pXzleHBN6EWPHfqBBDougE/JQM09ddZ5gh3xLzp0tPeo+sdpticQHFC0Swwk=
X-Received: from qvbiw9.prod.google.com ([2002:a05:6214:f29:b0:921:3237:5413])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id
 ada2fe7eead31-7db48ada915mr3163459137.3.1796917579962; 
 Thu, 10 Dec 2026 07:46:19 -0800 (PST)
Date: Thu, 10 Dec 2026 10:46:19 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210154619.1682993-1-markyacoub@google.com>
Subject: [PATCH i-g-t] tests/kms_colorop: Free sw_transform_fb after pixel
 comparison
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

colorop_plane_test() allocates sw_transform_fb on every executed subtest
to hold the software reference image, but never removes it. Running
multiple subtests in one invocation leaks a framebuffer and its backing
dumb buffer on each subtest.

Capture the compare_with_bracket() result, free sw_transform_fb with
igt_remove_fb(), and assert afterward so the buffer is released on both
passing and failing paths.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/kms_colorop.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/tests/kms_colorop.c b/tests/kms_colorop.c
index c50350030..211ccc7a3 100644
--- a/tests/kms_colorop.c
+++ b/tests/kms_colorop.c
@@ -305,6 +305,7 @@ static void colorop_plane_test(igt_display_t *display,
 {
 	igt_colorop_t *color_pipeline = NULL;
 	igt_fb_t sw_transform_fb;
+	bool match;
 	int res;
 
 	/* Skip before the costly fb creation and sw transform if no pipeline matches */
@@ -358,7 +359,9 @@ static void colorop_plane_test(igt_display_t *display,
 		igt_dump_fb(display, output_fb, ".", "output");
 
 	/* compare sw transformed and KMS transformed FBs */
-	igt_assert(compare_with_bracket(&sw_transform_fb, output_fb));
+	match = compare_with_bracket(&sw_transform_fb, output_fb);
+	igt_remove_fb(display->drm_fd, &sw_transform_fb);
+	igt_assert(match);
 
 	/* Test bypass transition if requested */
 	if (verify_bypass) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

