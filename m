Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 714FB606A692
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kIFme/P7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 266181138BD;
	Fri, 18 Dec 2026 16:45:41 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D951D1138BB
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:31 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94b03c45677so438931185a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612211; x=1798217011;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9L/eVb2rpTpCQe2RseVJQ3af8ooNeUGXDFkIpcDbKNE=;
 b=kIFme/P7HT73FWYOhL9ZHTlv4Sota/yzknX+cIdbngatUkMGqGuNoCYi2Sti6upH6C
 3YbQQhrdzVV55JThEKDGVJaNsoxcdyNxLuNX/7ogKByQ3vSNqpiDF8o3CC7OtML/Nj40
 rMhmDDALZyRP1QMOREEqu/fv6mJLAzzRVyPO8fK1Eyggz7vadLML56/zJIn6G01LymgZ
 S4NQNKSdNw9cOfJY/bLK6vQpkn0cTfiLo4LdzRdbbFy833lMGXrpqgVC9fHc8BKzr6hs
 ZACiMPRXzxzPsPsKUBuoTVDJasbZUMb503mIbToRBTjNvOxzvNhXMnW5Uwv2EzZVgUH8
 F9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612211; x=1798217011;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9L/eVb2rpTpCQe2RseVJQ3af8ooNeUGXDFkIpcDbKNE=;
 b=GYHAoKb14nOE/P0ZCafoknArAgagfPNCAMOxvufHQLeukB5VGoaLPvK2gsGz9bUJCO
 IhabdMM5b7CXoK/ARyXKl1lAvSxd3xGcoAloc/YpPRGzfhqub1lNKPlzMysfBoPS86Ks
 y+WHTEjYEjDEXP/lDUFCUzbYTcqS2tZSRU0cqAG/Qd+E32o/vKjJvpD5MYT9f+OFkjGV
 v2GIDvivQIFNUU8acUoGiP3SdsEkW0ICRX8Fd/PVRsYngtNczBps9aPRymMRkJCj13gT
 RARN8Zzft2j7HEEtrt/54fWYVtOoac7Tiktgx8zShtpyEpNFuqVHKpocbREFLAKkCYOe
 uCtg==
X-Gm-Message-State: AB4q+uEWFJJaflH1kg6GPfv1EnejwdHg/teeZs2zTgOPFtYkhXgQX89f
 iwy2aFTIeVzBwRP8EqhfWD3xBvGdqec9NF0ugJKnVYVb/YmGVqJL2GF1GLySaZEWv0wY7FsWMV7
 ka1ebFEQylAttGje468pjzhhXPJXiUP6zBFb8NK7+q5h0Rl3Px1zb1+b9WPmFFaRbNRojPlnR+J
 YpEOGPy3fyRhN4KIqcBDwS1TLJVf6kDycxHdOE2wDVOYDhl3FrK3a2lkNLegUMfXrz8MQ=
X-Received: from qknry33.prod.google.com
 ([2002:a05:620a:9161:b0:94e:1868:b281])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:40c6:b0:94a:7cd6:a0cf with SMTP id
 af79cd13be357-94f1346392bmr1132332485a.81.1797612210589; 
 Fri, 18 Dec 2026 08:43:30 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:22 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-5-markyacoub@google.com>
Subject: [PATCH i-g-t 4/5] tests/intel/kms_mst: Skip MST subsets that cannot
 be set up
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Kunal Joshi <kunal1.joshi@intel.com>, Suraj Kandpal <suraj.kandpal@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>, Swati Sharma <swati2.sharma@intel.com>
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

mst_suspend_read_crc() runs every non-empty output subset inside a
single dynamic subtest. Previously, an igt_require() failure on the
widest subset (for example on a SoC with fewer DP-capable CRTCs than
MST sinks) aborted the dynamic subtest as SKIP even after smaller
subsets passed.

Refresh all display outputs before each subset so destroyed connectors
do not poison atomic commits, and skip visibly if an active MST sink
disconnects across suspend. Skip individual subsets that cannot be set
up, while still requiring at least one multi-stream subset to run
whenever enough CRTCs exist for multi-stream.

Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_mst.c | 120 +++++++++++++++++++++++++++++++-----------
 1 file changed, 88 insertions(+), 32 deletions(-)

diff --git a/tests/intel/kms_mst.c b/tests/intel/kms_mst.c
index fcbbe1238..ea56726a3 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/intel/kms_mst.c
@@ -108,7 +108,7 @@ static void log_crc_for_outputs(igt_output_t **outputs, int num_outputs,
 	}
 }
 
-static void select_non_joiner_modes(int drm_fd, igt_output_t **outputs,
+static bool select_non_joiner_modes(int drm_fd, igt_output_t **outputs,
 				    int num_outputs)
 {
 	int max_dotclock = igt_get_max_dotclock(drm_fd);
@@ -121,14 +121,18 @@ static void select_non_joiner_modes(int drm_fd, igt_output_t **outputs,
 		igt_output_t *output = outputs[i];
 		drmModeModeInfo non_joiner_mode;
 
-		igt_require_f(intel_max_hdisplay_non_joiner_mode_found(drm_fd,
-									       output->config.connector,
-									       max_dotclock,
-									       &non_joiner_mode),
-			      "No non-joiner mode found for %s\n",
-			      output->name);
+		if (!intel_max_hdisplay_non_joiner_mode_found(drm_fd,
+							      output->config.connector,
+							      max_dotclock,
+							      &non_joiner_mode)) {
+			igt_info("No non-joiner mode found for %s\n",
+				 output->name);
+			return false;
+		}
 		igt_output_override_mode(output, &non_joiner_mode);
 	}
+
+	return true;
 }
 
 static void create_fbs_for_outputs(int drm_fd, igt_output_t **outputs,
@@ -195,12 +199,29 @@ static bool fit_modes_with_primary_fb(igt_display_t *display,
 	return fitted;
 }
 
-static void run_mst_subset_and_verify(igt_display_t *display,
-				      igt_output_t **active_outputs,
-				      int num_active,
-				      int n_crtcs,
-				      uint32_t master_pipes_mask,
-				      uint32_t valid_pipes_mask)
+enum subset_result {
+	SUBSET_NO_CRTC,	/* not enough CRTCs can drive these outputs */
+	SUBSET_NO_FIT,	/* enough CRTCs, but no assignment or mode combination fits */
+	SUBSET_RAN,
+};
+
+static void require_outputs_connected(igt_output_t **outputs, int num_outputs)
+{
+	int i;
+
+	for (i = 0; i < num_outputs; i++)
+		igt_require_f(igt_output_is_connected(outputs[i]),
+			      "MST output %s disconnected (topology changed?)\n",
+			      outputs[i]->name);
+}
+
+static enum subset_result
+run_mst_subset_and_verify(igt_display_t *display,
+			  igt_output_t **active_outputs,
+			  int num_active,
+			  int n_crtcs,
+			  uint32_t master_pipes_mask,
+			  uint32_t valid_pipes_mask)
 {
 	igt_crc_t pre_crcs[MAX_MST_OUTPUT];
 	igt_crc_t post_crcs[MAX_MST_OUTPUT];
@@ -208,23 +229,42 @@ static void run_mst_subset_and_verify(igt_display_t *display,
 	uint32_t used_pipes_mask = 0;
 	enum igt_suspend_test stest = SUSPEND_TEST_NONE;
 	int drm_fd = display->drm_fd;
+	igt_output_t *output;
 	int i;
 
-	igt_require_f(num_active <= n_crtcs,
-		      "Not enough crtcs for MST subset\n");
-
-	igt_require(igt_assign_pipes_for_outputs(drm_fd,
-						 active_outputs,
-						 num_active,
-						 n_crtcs,
-						 &used_pipes_mask,
-						 master_pipes_mask,
-						 valid_pipes_mask));
+	/*
+	 * MST connectors can go away, e.g. across the previous suspend. Refresh
+	 * all outputs so a destroyed connector is not left in the next commit.
+	 */
+	for_each_output(display, output)
+		igt_output_refresh(output);
+	require_outputs_connected(active_outputs, num_active);
+
+	if (num_active > n_crtcs ||
+	    !igt_assign_pipes_for_outputs(drm_fd, active_outputs, num_active,
+					  n_crtcs, &used_pipes_mask,
+					  master_pipes_mask,
+					  valid_pipes_mask)) {
+		unsigned int crtcs = 0;
+
+		require_outputs_connected(active_outputs, num_active);
+		for (i = 0; i < num_active; i++)
+			crtcs |= active_outputs[i]->config.valid_crtc_index_mask;
+
+		igt_info("MST subset of %d outputs: no valid CRTC assignment, skipping\n",
+			 num_active);
+		return igt_hweight(crtcs) >= num_active ? SUBSET_NO_FIT :
+							  SUBSET_NO_CRTC;
+	}
 
-	select_non_joiner_modes(drm_fd, active_outputs, num_active);
+	if (!select_non_joiner_modes(drm_fd, active_outputs, num_active))
+		return SUBSET_NO_FIT;
 
-	igt_require_f(fit_modes_with_primary_fb(display, active_outputs, num_active),
-		      "Unable to fit modes in bw\n");
+	if (!fit_modes_with_primary_fb(display, active_outputs, num_active)) {
+		igt_info("MST subset of %d outputs: unable to fit modes in bw, skipping\n",
+			 num_active);
+		return SUBSET_NO_FIT;
+	}
 
 	create_fbs_for_outputs(drm_fd, active_outputs, num_active, fbs);
 
@@ -261,6 +301,8 @@ static void run_mst_subset_and_verify(igt_display_t *display,
 		igt_plane_set_fb(primary, NULL);
 		igt_remove_fb(drm_fd, &fbs[i]);
 	}
+
+	return SUBSET_RAN;
 }
 
 static int discover_mst_roots(igt_display_t *display,
@@ -329,9 +371,12 @@ static void mst_suspend_read_crc(igt_display_t *display)
 
 	for (i = 0; i < num_roots; i++) {
 		igt_dynamic_f("mst-root-%d", roots[i].root_id) {
+			bool ran_any = false, ran_multi = false;
+			bool multi_unfit = false;
 			int mask;
 
 			for (mask = 1; mask < (1 << roots[i].num_mst); mask++) {
+				enum subset_result res;
 				int bit, idx = 0;
 
 				for (bit = 0; bit < roots[i].num_mst; bit++) {
@@ -351,13 +396,24 @@ static void mst_suspend_read_crc(igt_display_t *display)
 
 				igt_display_reset(display);
 
-				run_mst_subset_and_verify(display,
-							  active_outputs,
-							  num_active,
-							  n_crtcs,
-							  master_pipes_mask,
-							  valid_pipes_mask);
+				res = run_mst_subset_and_verify(display,
+								active_outputs,
+								num_active,
+								n_crtcs,
+								master_pipes_mask,
+								valid_pipes_mask);
+				if (res == SUBSET_RAN) {
+					ran_any = true;
+					ran_multi |= num_active > 1;
+				} else if (res == SUBSET_NO_FIT && num_active > 1) {
+					multi_unfit = true;
+				}
 			}
+			igt_require_f(ran_any,
+				      "No MST output subset could be set up\n");
+			/* Don't pass on single streams alone when multi-stream had CRTCs. */
+			igt_require_f(ran_multi || !multi_unfit,
+				      "No multi-stream MST subset could be set up\n");
 		}
 	}
 }
-- 
2.98.0.rc1.299.g237ac43ce3-goog

