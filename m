Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0D4C606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AGfJJamU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52F7A10EB3F;
	Tue,  8 Dec 2026 20:56:33 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC98C10FE1A
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:53:36 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-947a607ec40so30430585a.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:53:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763216; x=1797368016;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nma9ZSBzAZtGh++VMgraDLC3rw+YuqBulZxonpxIWRI=;
 b=AGfJJamU6tDibt6wZCpRxHwpRCIi81x1AOojAoy6DakOAtuISjuzpGP3jmdOmLjTrQ
 6HjGUsabxGfI3cJ7OF6HQ7nroiO+56B5mJuQl6I89sjEWK7sJ21QkyzffOEd9znigc82
 bXJaIkZLEZPoyzAyquiPkdYvKEr5VcbZtdoB01SQIqoW7a9308MQnFSx+/5AGUjqcDMt
 SJ7aXjmik7LmWyNeKEI+thDa2pAc0DOYIRM+NHT1xUZyc6Fzv+YqpX3Tu+1ozJ3swUWN
 4ti4VM4NRj5g4cONMB7NBq5HD0jszOhuecdF92L49hOgXNoazn+lERX4XNIfsO1haySu
 tGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763216; x=1797368016;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nma9ZSBzAZtGh++VMgraDLC3rw+YuqBulZxonpxIWRI=;
 b=j1wLO+Aad4oTPD71iLV7TDONYa/4RBJE1i6Ge71qZeXtBnL+S+dUk8cLk4Qjt5Chsb
 FYSf1ou8qN4cVlMTYaeOvwOFEsnf0GUDfVsrbMiX/5uv0JZGV2U49WePyZfcA4pz8113
 CFZQ/zAbrEwkCEJaPdZ84LiNvyhZ30LbiK0z8IgTNCygvAFwrOe8g3ngsyew+H1phYFV
 W0fb3CtC1h1ti6OHDChUK9H1wWydZDlZWyL0m1AHbZFNp7fUs3WlEAZ1MbojYVqc3jAt
 f1fgfDshPv7sQk0483EuIM+AjSiPnDxKveiCN3KPb6WS+Ll37HbPgY63gfBJOvePT1hO
 KPxg==
X-Gm-Message-State: APuU4Z/rY/eUnMjTfHNsLgnvcXO252RwEdrICv1jxUXW33kYeiB2HtaA
 yo8AS+MLeAMNFUGuMuwiAoDL6k5qG62dv3SupKNNvpEMuWQvaKO6wXgnY3+zezrgHK5NqXPA9et
 X5rCwWBncp5zm5r+Yqe4LSOibdzTC1D7phnFnqv5KAH5I0NAlXV7phZFVUbkfSTOSrnUbfZvJ5F
 uISnj+eL18RPDov5Qk/wGPrjLZGevbMc+utbQ4BySyPdJlU2+t6X1Nwvp1cL7+34hG8Qo=
X-Received: from qkbbs7.prod.google.com ([2002:a05:620a:4707:b0:93f:37c1:8e79])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:40d4:b0:949:74d8:470e with SMTP id
 af79cd13be357-94ac2e642camr129856685a.5.1796763215343; 
 Tue, 08 Dec 2026 12:53:35 -0800 (PST)
Date: Tue,  8 Dec 2026 15:53:32 -0500
In-Reply-To: <20261208205332.1619583-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208202830.1358079-1-markyacoub@google.com>
 <20261208205332.1619583-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208205332.1619583-4-markyacoub@google.com>
Subject: [PATCH i-g-t v2 3/3] tests/kms_plane_multiple: Clamp n_planes to
 crtc->n_planes
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
---
 tests/kms_plane_multiple.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
index 021e10ed6..494a3fb38 100644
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

