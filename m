Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5371606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TJ0y7hX/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7EAF110EE93;
	Fri, 11 Dec 2026 19:25:33 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAC4510EEA9
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:12:30 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2c0e6653so232814985a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016350; x=1797621150;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4akI6Jz3YhPapewj/7k15hoj6Ajt3hPAVrhAeaCOH8Q=;
 b=TJ0y7hX/DHbTIFCEQTW4nJPQcQnVUegbJj6m+33jCBTqIgSaAvVQosGPgypM9caE9A
 vYvPlfqJVJB5mZ9NcRZYUeJIjFs/6Rs/Pt6J/avKFqglNygStdcWFTluC9+Apr6WvxCv
 yKb934aQEpc+0UNes4M1pYJ5skGDGUGGvIV84fHMidhqTS83e1wJtmEBzI6o0P/2kEFy
 /QEqxCJ7YDbSowSY3/gZqAALJb32qJ5K1fcJtteU9VAfog2fW0F9e2KZyf91A/fb2Odq
 FSywrPZIqqjxcg1FdbgfLNyFd/SDFmyZvDijAlLfmTJneVXcehP9hTA1DZVc27DH1tQV
 Htzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016350; x=1797621150;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4akI6Jz3YhPapewj/7k15hoj6Ajt3hPAVrhAeaCOH8Q=;
 b=nqqayYaFuR6N/LhyLB66T7yPdevy+7F3JOQhWScFDuphZWRY3vZkGs5DGMv8gG0PtS
 5KpCFiMs4tHhb9e7gwq/OLUPExJE1PZKyVIeLokMYQKhDNW3zOExtas0wJIsvD5KBKFx
 WFSO5uewWUlZjvG0P7uwcX+RZGXdXcUmh8kSsyH6MV03cao/lTfSGyvgGo8xGFCfh9MM
 pqmjsHb9faDU6tZeBOFQVe9JcUzhhX/LYZaFCFbRDCCXCXPAmvI1HE61BcIxb0jB/z0P
 uxU4luZYbIaj9rlywD8vJ1OdTZ++xxxoEAqr2SeEWtrUa3Jl7BbB3zERCG/S+mNjghgI
 k5Bw==
X-Gm-Message-State: APuU4Z+9ts1IJVD0P/ymTyxHPyZpEh+J+u/l86C3H9ZIOay8SxCcSCib
 apy5aTIUHYNNtDH3vpfKb517a1/ytUmhEWbVf+bTgGm2tI3TKTtJ99SEVTBpPkB4ZpLsZJ1MPVs
 cr1uR8YAAGSisW3BZkPCyLpwxVIJvAcY/zFfNsewpOqyjmbFGECB6/vZuu0UAbw0kix5xMz68rp
 X5Z5M8iMtqX/DTZmLrcJ1zHC7x28tNel2FL3yinGW4zDv1Ii1Ql2/Eq56lZpEqlSswhRE=
X-Received: from qkca25-n2.prod.google.com
 ([2002:a05:620a:a799:20b0:94a:d091:a227])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:3704:b0:945:fe1c:82bf with SMTP id
 af79cd13be357-94ae6dcafb5mr601159785a.61.1797016349561; 
 Fri, 11 Dec 2026 11:12:29 -0800 (PST)
Date: Fri, 11 Dec 2026 14:12:25 -0500
In-Reply-To: <20261211191227.2494278-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191227.2494278-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191227.2494278-3-markyacoub@google.com>
Subject: [PATCH i-g-t v3 2/4] lib/igt_kms: Add igt_assign_crtcs_for_outputs()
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
assignment of connected outputs to distinct CRTCs using
igt_crtc_connector_valid(), without mutating pending display state.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_kms.c | 90 +++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h |  3 ++
 2 files changed, 93 insertions(+)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..37823e28f 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -3806,6 +3806,96 @@ igt_output_t *igt_get_single_output_for_crtc(igt_crtc_t *crtc)
 	return NULL;
 }
 
+struct crtc_assign_ctx {
+	igt_display_t *display;
+	igt_output_t **connected;
+	int n_connected;
+	int target;
+	igt_output_t *cur_outputs[IGT_MAX_PIPES];
+	igt_crtc_t *cur_crtcs[IGT_MAX_PIPES];
+	igt_output_t **best_outputs;
+	igt_crtc_t **best_crtcs;
+	int best_count;
+};
+
+static bool assign_crtcs_rec(struct crtc_assign_ctx *ctx, int idx,
+			     int n_assigned, uint32_t used_crtc_mask)
+{
+	igt_crtc_t *crtc;
+
+	if (n_assigned > ctx->best_count) {
+		ctx->best_count = n_assigned;
+		memcpy(ctx->best_outputs, ctx->cur_outputs,
+		       n_assigned * sizeof(*ctx->best_outputs));
+		memcpy(ctx->best_crtcs, ctx->cur_crtcs,
+		       n_assigned * sizeof(*ctx->best_crtcs));
+		if (n_assigned == ctx->target)
+			return true;
+	}
+
+	if (idx == ctx->n_connected ||
+	    n_assigned + (ctx->n_connected - idx) <= ctx->best_count)
+		return false;
+
+	for_each_crtc(ctx->display, crtc) {
+		uint32_t bit = 1u << crtc->crtc_index;
+
+		if (used_crtc_mask & bit)
+			continue;
+		if (!igt_crtc_connector_valid(crtc, ctx->connected[idx]))
+			continue;
+
+		ctx->cur_outputs[n_assigned] = ctx->connected[idx];
+		ctx->cur_crtcs[n_assigned] = crtc;
+		if (assign_crtcs_rec(ctx, idx + 1, n_assigned + 1,
+				     used_crtc_mask | bit))
+			return true;
+	}
+
+	return assign_crtcs_rec(ctx, idx + 1, n_assigned, used_crtc_mask);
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
+	struct crtc_assign_ctx ctx = {
+		.display = display,
+		.best_outputs = outputs,
+		.best_crtcs = crtcs,
+	};
+	igt_output_t *output;
+
+	if (!display->n_outputs || max_pairs <= 0)
+		return 0;
+
+	ctx.connected = calloc(display->n_outputs, sizeof(*ctx.connected));
+	igt_assert(ctx.connected);
+
+	for_each_connected_output(display, output)
+		ctx.connected[ctx.n_connected++] = output;
+
+	ctx.target = min(ctx.n_connected, igt_display_n_crtcs(display));
+	ctx.target = min(ctx.target, max_pairs);
+	assign_crtcs_rec(&ctx, 0, 0, 0);
+
+	free(ctx.connected);
+	return ctx.best_count;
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

