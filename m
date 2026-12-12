Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8EE606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NT+toT/P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B709910EAD6;
	Sat, 12 Dec 2026 00:24:44 +0000 (UTC)
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BC2C10EF7F
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:19:26 +0000 (UTC)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55ea074cb4fso11837801cf.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:19:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034765; x=1797639565;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9YattjGvAKG84v+d1hK8Amge2wpV0/AWY3NHFMT+99w=;
 b=NT+toT/Pez4UZeUsjnNx6P1GncS1T1d4DfltqPYfTU5IilAfNx4USjAquE8k/sZAUB
 dBL072H/kN7ZqUYCGS3Lre9SEzSUBjbpveRp9fTM9VuGDaYBHtysU2ldIls3/LQXD5O8
 wRy0rW0mWpQPVR3/Sre1eVrmUYJFh4p+Tp1yqOsDZJN7L0uOsSru0JMVUk7yYbwzygcs
 kCHizTSIfZjUEDRukA83ynTZ/ABBvfI5PGIcBJdS0BkuxX5GBVshp++CTgLecKmh+FEw
 NBCBEKgKn1A13tPyhRp8A6iMp117iu6BBlEGhBsEL2FgkHE000a3iVFzAcoq88WZS49m
 a/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034765; x=1797639565;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YattjGvAKG84v+d1hK8Amge2wpV0/AWY3NHFMT+99w=;
 b=yzB6P9eEnS+zsXd5QeHVuFZuGnivzEkyH54XWBPVGerL1OE5rhoJIaTXvChyp94d1S
 IB9aE5UogvcUcW8WmBeA0J2ryHXvl/nPNfB69rckFGGcpBpY5OWosFfhVfei1sM1jHSC
 PBbF4yfRi0q4kG0ReY3q6c4nVY3QcMffXo7h9jYpmsXhWFKXR2X6OeuFw9ka3nLO6bTU
 6ORZI4PnApXSkec7KhP/z0WDOchLOcV7CPxXkjt7T1J3z87OnjQ5j7FjO3emnqnb89Be
 xRs8rZGT+x9J9RO4U9e/P/IQXAlx3qGYrLu/iZtEB/md6JSiyQppJTz5Zgk9Q3++vw61
 w9AQ==
X-Gm-Message-State: APuU4Z+3/5qbxYNUmJf9GB9vUJhHMFdSu6OWtncuRl3WmHXxRLEVAkRr
 hxFsKBA94GCIQ01xRtLgujMY6FTEiQq6xvjS+KhxccJjPx8CpTLw/7ZtO4780qKxBgfzEWe0LsP
 lSmO+bpWB4gh4c4bNYL+yk4Bn50wxVDPGclM/hh6JCIOzYhflL0oK0AbdQ2PwaFWzxJzYw8CyRW
 IZjVc0qfYDXeXyTBSCzUsVEw9Ejq7qCYb0yzYaTYY/JWoNqn0rDAMhBGAvHROqzk1Hf8M=
X-Received: from qvbec20.prod.google.com ([2002:ad4:4e74:0:b0:91e:fe23:63bf])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:3d1:b0:536:6902:db00 with SMTP id
 d75a77b69052e-55e990ffcd3mr67051531cf.68.1797034764923; 
 Fri, 11 Dec 2026 16:19:24 -0800 (PST)
Date: Fri, 11 Dec 2026 19:19:20 -0500
In-Reply-To: <20261212001922.4111813-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001922.4111813-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212001922.4111813-3-markyacoub@google.com>
Subject: [PATCH i-g-t v4 2/4] lib/igt_kms: Add igt_assign_crtcs_for_outputs()
 helper
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, karthik.b.s@intel.com, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, juhapekka.heikkila@gmail.com, 
 Mark Yacoub <markyacoub@google.com>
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

Multi-display tests that drive connected outputs simultaneously need a
1:1 CRTC-to-output assignment that respects each connector's
valid_crtc_index_mask. Existing __igt_output_crtc_populate() can assign
the same external output to multiple CRTCs for single-pipe loops, and
sequential igt_next_crtc() assignment fails on asymmetric routing masks
or when connected outputs exceed the CRTC count.

Add igt_assign_crtcs_for_outputs() to compute a maximum-cardinality 1:1
assignment of connected outputs to distinct CRTCs using a polynomial
O(V * E) Kuhn augmenting-path bipartite matcher over
igt_crtc_connector_valid(), without mutating pending display state.

v4:
- Replace factorial backtracking with Kuhn augmenting-path matching
  (O(V * E), zero heap allocation).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_kms.c | 74 +++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h |  3 +++
 2 files changed, 77 insertions(+)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..5d7f1a822 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -3806,6 +3806,80 @@ igt_output_t *igt_get_single_output_for_crtc(igt_crtc_t *crtc)
 	return NULL;
 }
 
+static bool match_output_to_crtc(igt_display_t *display,
+				 igt_output_t *output,
+				 igt_output_t **crtc_owner,
+				 uint32_t *visited_mask)
+{
+	igt_crtc_t *crtc;
+
+	for_each_crtc(display, crtc) {
+		uint32_t bit = 1u << crtc->crtc_index;
+
+		if (*visited_mask & bit)
+			continue;
+		if (!igt_crtc_connector_valid(crtc, output))
+			continue;
+
+		*visited_mask |= bit;
+		if (!crtc_owner[crtc->crtc_index] ||
+		    match_output_to_crtc(display, crtc_owner[crtc->crtc_index],
+					 crtc_owner, visited_mask)) {
+			crtc_owner[crtc->crtc_index] = output;
+			return true;
+		}
+	}
+
+	return false;
+}
+
+/**
+ * igt_assign_crtcs_for_outputs:
+ * @display: a pointer to an #igt_display_t structure
+ * @outputs: caller-provided array of at least @max_pairs #igt_output_t pointers
+ * @crtcs: caller-provided array of at least @max_pairs #igt_crtc_t pointers
+ * @max_pairs: maximum number of output/CRTC pairs to assign
+ *
+ * Find a maximum-cardinality 1:1 assignment of connected outputs to distinct
+ * CRTCs respecting each connector's valid CRTC mask, up to @max_pairs.
+ * Does not modify pending display state.
+ *
+ * Returns: Number of assigned output/CRTC pairs written to @outputs and @crtcs.
+ */
+int igt_assign_crtcs_for_outputs(igt_display_t *display,
+				 igt_output_t **outputs,
+				 igt_crtc_t **crtcs, int max_pairs)
+{
+	igt_output_t *crtc_owner[IGT_MAX_PIPES] = { NULL };
+	igt_output_t *output;
+	igt_crtc_t *crtc;
+	int n_pairs = 0;
+
+	if (!display->n_outputs || max_pairs <= 0)
+		return 0;
+
+	for_each_connected_output(display, output) {
+		uint32_t visited_mask = 0;
+
+		if (match_output_to_crtc(display, output, crtc_owner,
+					 &visited_mask)) {
+			if (++n_pairs == max_pairs)
+				break;
+		}
+	}
+
+	n_pairs = 0;
+	for_each_crtc(display, crtc) {
+		if (crtc_owner[crtc->crtc_index]) {
+			outputs[n_pairs] = crtc_owner[crtc->crtc_index];
+			crtcs[n_pairs] = crtc;
+			n_pairs++;
+		}
+	}
+
+	return n_pairs;
+}
+
 static igt_output_t *igt_crtc_get_output(igt_crtc_t *crtc)
 {
 	igt_display_t *display = crtc->display;
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 4e4005665..483c0a5d2 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -587,6 +587,9 @@ int  igt_display_drop_events(igt_display_t *display);
 void igt_display_require_output(igt_display_t *display);
 void igt_display_require_output_on_crtc(igt_crtc_t *crtc);
 int igt_display_n_crtcs(igt_display_t *display);
+int igt_assign_crtcs_for_outputs(igt_display_t *display,
+				 igt_output_t **outputs,
+				 igt_crtc_t **crtcs, int max_pairs);
 
 const char *igt_crtc_name(igt_crtc_t *crtc);
 
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

