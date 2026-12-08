Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E108606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SZAYbO1b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 16C2B10E56D;
	Tue,  8 Dec 2026 21:50:39 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47AB810FE97
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:47:40 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d32f54d21so5092071cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796766459; x=1797371259;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=EMVd+8tMkEpojVTUpu43ffxToJEYItrmgtpGTr63VBs=;
 b=SZAYbO1bkAh9+T1GTMfKWzJYFHvmfKFrLQwhcJRP2N7EZe+mIC+EzLpxSncyyMzXwQ
 NlwLOtG/FD1GqSFyfJEBIXhwxQbirUso0UEq5Gn4Ra0ov2Biv4GHY2+51XxujEGgfCfF
 MqBLrB44j2djNNH4eT0H0t4I/C4PQzSy+seN2qiiLK8RMojVc9e3CvwaGvajEBoOulYk
 f/F4aXz7j/B+D10QoHWp+lLDC6HwkU5UQhpylALnDs4Br3ElwQRLtMp+rQZwVOjqWesN
 FgvhYSy2gE733sfBbifgfJ2WkBtQTSszTnY9oS3y74wrsQZaiQRwvG9o8O98CMfIX5H4
 G/cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796766459; x=1797371259;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EMVd+8tMkEpojVTUpu43ffxToJEYItrmgtpGTr63VBs=;
 b=MZ/wDLa7R2efvpMDRLY1qhTgPLCcBmNKTBWT/WX8Xm62G5cGCUVvJ5wcplElLDEIGQ
 E1Ql444XY9WgF8V+834U8ugdF2j/zECd72yYKiKbNJcO2nxLWqr1nEFOkC8MaIU94QkZ
 ztSb53zcknOHQXYu5CUcTcWbKcZUKY3NSyLAEmjpnvmYFMxHQcvqhnRB/DxQmCk5eABL
 4x7jOhidCABQaHEGJlLGYMR1EvItH+qVyHiFg4T4Z9wGB1ddC2McGgjc4xj70vSFg9xk
 LF6t6ky2zoUYqqkUYlKuhh8LEZUqNPLDFf5YSuPs+76fLFjZ+zAMQu8HxmAxCUwF9j9I
 xjFQ==
X-Gm-Message-State: APuU4Z+C0L4H33de19KqzHIud88LMJ3GmoGFDr1LpDopBPyEXZsT7PLS
 2OznMyZ3c12JQ+RMVMbGNtiFdLg8IGRqySVBZKjyHsOfWaFiDyOtRib+FM5Z07Aei2PpHlDr0K3
 rzLcTQINA/9YCqtkTMPcmJ6zUqbl7EGjRJYw0RLaY5kEFMwI9oucMUtdT+mw0pl+0TFtDduHden
 NpYtvqdW8zlGrnKBCbaMVe1JyiuPmZxcGTEx4j6N0HfnqjdAEtw4XHVq0A+ZqqHC2Vrow=
X-Received: from qtmr16.prod.google.com ([2002:ac8:4250:0:b0:530:ea7d:fe41])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:58c4:b0:535:a5f9:752e with SMTP id
 d75a77b69052e-55e7daa317dmr5625431cf.77.1796766458993; 
 Tue, 08 Dec 2026 13:47:38 -0800 (PST)
Date: Tue,  8 Dec 2026 16:47:35 -0500
In-Reply-To: <20261208214736.2122879-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208214736.2122879-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214736.2122879-4-markyacoub@google.com>
Subject: [PATCH i-g-t v4 3/3] tests/kms_plane_multiple: Clamp n_planes to
 crtc->n_planes
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In test_plane_position(), n_planes defaults to DEFAULT_N_PLANES (3)
without clamping to crtc->n_planes. On a 2-plane CRTC (such as primary
plus cursor), the plane-count probe reaches 3, causing prepare_planes()
to read and write index 2 out of bounds on the heap arrays sized to
crtc->n_planes.

Also require at least 2 planes in both test_plane_position() and
test_plane_position_2_display(). With fewer than 2 planes,
prepare_planes() divides by zero in rand() % (crtc->n_planes - 1), and
test_plane_position_2_display() passes 2 to prepare_planes().

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>
---
 tests/kms_plane_multiple.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index 921bcf49f..44f6447c0 100644
--- a/tests/kms_plane_multiple.c
+++ b/tests/kms_plane_multiple.c
@@ -454,8 +454,11 @@ static void
 test_plane_position(data_t *data, igt_crtc_t *crtc, igt_output_t *output,
 		    uint64_t modifier)
 {
-	int n_planes = opt.all_planes ?
-			crtc->n_planes : DEFAULT_N_PLANES;
+	int n_planes = crtc->n_planes;
+
+	igt_require(n_planes >= 2);
+	if (!opt.all_planes)
+		n_planes = min(n_planes, DEFAULT_N_PLANES);
 
 	if (!opt.user_seed)
 		opt.seed = time(NULL);
@@ -507,6 +510,7 @@ static void test_plane_position_2_display(data_t *data, igt_crtc_t *crtc1,
 	igt_info("Testing with seed %u\n", opt.seed);
 
 	n_planes = min(crtc1->n_planes, crtc2->n_planes);
+	igt_require(n_planes >= 2);
 	if (!opt.all_planes)
 		n_planes = min(n_planes, DEFAULT_N_PLANES);
 
-- 
2.56.1.987.g2ec0ab4260-goog

