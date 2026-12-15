Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9FE606A324
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gExryhjH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 23B7210E185;
	Tue, 15 Dec 2026 19:50:09 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 311B210ED7B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:43:52 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94b075c37beso188629885a.1
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363831; x=1797968631;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ldfWu3F7vJ3Kelbof7NIDvkh0baVopSCYlOWm00HrXM=;
 b=gExryhjHtNwkNzDzpqHaJk+c/mvEozuTzzIBmQB18Uk3i1Bvf0Nj4tLU3Q+QmkOHAw
 GxXPYjsLQIwzfQifvD7PoR0r1W0fIJg+n0KLTJYu96Em2NHBarXfUt+WQnfsfSBgLS+3
 oETYQtKz6tWU8rcGHtiPB5NhCj0fQpdCavBTZepgwiVEXCNi8BO3PSK2KE1BryCeoald
 aFqzpQrXJfDKyphnlsi8n3iwOpq+SNicYbPq1l8vOneJqeKnW6QvsCcirO33WWAqnmN3
 v/laXua5X1ICwS40NUUD79hpNl46lYdX91Vla5jbqWnVG0bZ7+cReNFIvRZ0aXeTxh63
 h+Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363831; x=1797968631;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ldfWu3F7vJ3Kelbof7NIDvkh0baVopSCYlOWm00HrXM=;
 b=zA36/XBrnKw5fFnz8C1tGoiP8AkQEuMP9idRHag8czpwmDYH2HgIyZB1mR8PDM12Qz
 u4cpAU7hwxbgaNhbMDe0a4mEeZLqGAB1UV9tw+gQfs/pI5vucl9sy8co7SO+4G7swxtR
 tMl4AuLsPseB94nrbFki588T3ArO/zjmo/o4bPSHgR5pnZVGT/sD7/LR7FPszlDO8Cq4
 z7UL+UFZ9DPhVQjP3Nk66rcUXrFqWAtHUL+wvj7OwnAiB1UZN6DVZ5tD9Ck9FJGGBW0N
 /FxLAN0UwwjJGczdZxo5btbYAwBT74qjkpMHQj6OZdw6eHRG8L1YRrDGqPtBjWmqUbAh
 1Clw==
X-Gm-Message-State: AB4q+uErssh4Mx6Xwf+4V52uweeV1DeqnmGbAV+eBpadTlOVpUpu6D0I
 lIoitvZp1smNtgdH1ADo82Y2750dl2Rjn7VaoDWm8RmW0KTmbvyLCq3ggwJCwE1pqOU5w8wY540
 IOqxtaCz3EnRhLjA8DrBtF51YMckh7opIZlejXDqcoxzyYiQkzwlUf6o9sUEaOuL35WBgBUakt2
 nWI5tjut2+GT8/jpu0yEtwmPz2vztO1Yd70fSMi7o2dl4m9l3RhcPY5gBLz+ZnEBH5aNI=
X-Received: from qknwg5.prod.google.com ([2002:a05:620a:5685:b0:94a:d154:4a1c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4554:b0:94b:fe90:86aa with SMTP id
 af79cd13be357-94d4762f322mr35090885a.14.1797363830665; 
 Tue, 15 Dec 2026 11:43:50 -0800 (PST)
Date: Tue, 15 Dec 2026 14:43:47 -0500
In-Reply-To: <20261215194349.1047045-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215194349.1047045-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194349.1047045-2-markyacoub@google.com>
Subject: [PATCH i-g-t v5 1/3] lib/igt_kms: Add igt_assign_crtcs_for_outputs()
 helper
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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

v5:
- Add _Static_assert(IGT_MAX_PIPES <= 32, ...) for visited_mask.
- Check !display->n_crtcs in the early return guard.

v4:
- Replace factorial backtracking with Kuhn augmenting-path matching
  (O(V * E), zero heap allocation).

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Brett Brotherton <bbrotherton@google.com>
---
 lib/igt_kms.c | 77 +++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h |  3 ++
 2 files changed, 80 insertions(+)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..dfb478232 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -3806,6 +3806,83 @@ igt_output_t *igt_get_single_output_for_crtc(igt_crtc_t *crtc)
 	return NULL;
 }
 
+static bool match_output_to_crtc(igt_display_t *display,
+				 igt_output_t *output,
+				 igt_output_t **crtc_owner,
+				 uint32_t *visited_mask)
+{
+	igt_crtc_t *crtc;
+
+	_Static_assert(IGT_MAX_PIPES <= 32,
+		       "visited_mask requires IGT_MAX_PIPES <= 32");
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
+	if (!display->n_outputs || !display->n_crtcs || max_pairs <= 0)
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

