Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508DB606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bk43rmue
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05BD710F9D2;
	Mon, 21 Dec 2026 19:35:10 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9B8DC10F9D2
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 19:32:45 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94e82c0d587so819914485a.3
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 11:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797881564; x=1798486364;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sqjB8FatytFHMqu/zdJf3oE4ixjFwQvfCIRJerRxqeM=;
 b=bk43rmueEtFzaIgTYD9haVlqnGbhTQbGY+/0A6FV+gZERE4bpvblMYq+SAdNw6Z73A
 EcszUmYL5/i3QIn9G+IwtzAtaYstAwUZrPm6vaBnbWjRDvLD/oSpoNsTJwQ0+G55p+NY
 +VC1ZnNr+LJCX8X1b++idd4cY1c39eZoAVwJma7aIDQ+ravdG5w77q3/aSm2SJvPvuEr
 yjYtHLEe+r0TA6KxZXRSEDE9Q1msjMe3yi1bs01Lzl9lWu86RKyIotPA2ECZBVaOqJ4w
 L6ZPSx/5xKgFxEC1EIdnvwYjJ4709BUxt5trC2aQ0xc7b4DV7YBjKiTc13XcpqdcZbBN
 lx3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881564; x=1798486364;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sqjB8FatytFHMqu/zdJf3oE4ixjFwQvfCIRJerRxqeM=;
 b=0/bgRJJDsGevn1E37pT+c8AEVDYRWjqgtOYGnium9iBXuVliMFmzx012DNO0GccgVX
 U8u6M5R5mMCZsFFbbzyuKI/JlgMGhHC0DXSoyjTZrul3TplEPlN6Zuu/EcGdkavdzXP1
 qMg3JmOsaiXy5FXB1lY0GcuQNNckTmT9oDf9uCsubKCcIlA2ykslTk6LGlRXJqdIi+jS
 08OP/zBmhg9wUB+74VnCgUpcJd5Rqv2vKsPU/ZR6jvisHciabMnHsv5iec1qX3kRd4Ek
 XX0/T60IYbkcYQ7mC/wV8SnewcdX+hOLPBvBBoQ1wkeJwwN1CwIyoyOSTisMGW7xvQiw
 DlaQ==
X-Gm-Message-State: AB4q+uFCsTY88ZTjiWSifievlsJRL0Pn0MTmb4wq4bhRKIm5+CHi073q
 J87CbzJYHhcyIysDp49evb5LDAXZkqM4jshW5iM33UsdJM6Bhszi+Y0IHoZG3bDaKpRLvICJ125
 NehkbBwtpkrWnfwHW5I7VeaJ/zAI1k7UoTSOd+jhBGJV5von88gdHi7K4x/BJjOWxY6a6+l5euy
 avkS65IlkcY4gLsNhO4qX27uIKdQzotFg50bFFutHu+zoY1swkL32jdeAL7q2SC7mU9AQ=
X-Received: from qkla21.prod.google.com ([2002:a05:620a:1255:b0:94a:5789:fed2])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4711:b0:94a:70bf:23a4 with SMTP id
 af79cd13be357-951dd5b7034mr1575256985a.50.1797881564079; 
 Mon, 21 Dec 2026 11:32:44 -0800 (PST)
Date: Mon, 21 Dec 2026 14:32:39 -0500
In-Reply-To: <20261221193242.518241-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221193242.518241-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221193242.518241-3-markyacoub@google.com>
Subject: [PATCH i-g-t v2 2/4] tests/intel/kms_mst: Drop kms_joiner_helper
 dependency
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, jani.nikula@intel.com, kunal1.joshi@intel.com, 
 suraj.kandpal@intel.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kms_mst currently pulls in tests/intel/kms_joiner_helper.c to assign
pipes and pick non-joiner modes, which ties the test to Intel-only
helpers.

Drop the kms_joiner_helper dependency so kms_mst can run on any DRM
driver:
- Refresh cached connector state before each subset, skip if an MST
  output disconnected, assign CRTCs with a generic for_each_crtc()
  helper, and validate pipe/output combinations with
  intel_pipe_output_combo_valid() (which skips the Intel bigjoiner
  checks on non-Intel drivers).
- Keep Intel non-joiner mode selection inline via lib/igt_kms.h
  helpers guarded by is_intel_device(). Leave the now-unused
  intel_max_hdisplay_non_joiner_mode_found() in kms_joiner_helper.c
  untouched for a follow-up cleanup.
- Switch active-output loops to for_each_connected_output() and
  igt_output_get_driving_crtc(), dropping unreachable post-suspend
  NULL checks and asserting both pre- and post-suspend CRC counts
  match the active subset size.
- Skip subsets that require more CRTCs than available so smaller
  subsets still run on 2-CRTC boards, while keeping igt_require_f()
  on post-assignment setup failures.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_mst.c | 274 ++++++++++++++++++++++++------------------
 tests/meson.build     |   4 +-
 2 files changed, 161 insertions(+), 117 deletions(-)

diff --git a/tests/intel/kms_mst.c b/tests/intel/kms_mst.c
index 8b04cd3cf..791f5b469 100644
--- a/tests/intel/kms_mst.c
+++ b/tests/intel/kms_mst.c
@@ -14,7 +14,6 @@
 #include "igt.h"
 #include "igt_sysfs.h"
 #include "kms_mst_helper.h"
-#include "kms_joiner_helper.h"
 #include <limits.h>
 
 /**
@@ -41,152 +40,212 @@ static void collect_single_crc(igt_crtc_t *crtc, igt_crc_t *crc)
 	igt_pipe_crc_free(pipe_crc);
 }
 
-static void collect_crc_for_active_outputs(igt_output_t **outputs,
-					   int num_outputs,
-					   igt_crc_t *crcs,
-					   bool post_suspend)
+static int collect_crc_for_active_outputs(igt_display_t *display,
+					  igt_crc_t *crcs)
 {
-	int i;
+	igt_output_t *output;
+	int idx = 0;
 
-	for (i = 0; i < num_outputs; i++) {
-		igt_output_t *output = outputs[i];
+	for_each_connected_output(display, output) {
 		igt_crtc_t *crtc = igt_output_get_driving_crtc(output);
 
-		if (post_suspend)
-			igt_require_f(crtc,
-				      "POST-SUSPEND: no driving CRTC for %s (topology changed?)\n",
-				      output->name);
-		else
-			igt_assert_f(crtc,
-				     "PRE-SUSPEND: no driving CRTC for %s (bad pipe assignment?)\n",
-				     output->name);
+		if (!crtc)
+			continue;
 
-		collect_single_crc(crtc, &crcs[i]);
+		igt_assert_lt(idx, MAX_MST_OUTPUT);
+		collect_single_crc(crtc, &crcs[idx++]);
 	}
+
+	return idx;
 }
 
-static void wait_for_vblanks(igt_output_t **outputs, int num_outputs,
-			     bool post_suspend)
+static void wait_for_vblanks(igt_display_t *display)
 {
-	int i;
+	igt_output_t *output;
 
-	for (i = 0; i < num_outputs; i++) {
-		igt_crtc_t *crtc = igt_output_get_driving_crtc(outputs[i]);
-
-		if (post_suspend)
-			igt_require_f(crtc,
-				      "POST-SUSPEND: no driving CRTC for %s during vblank wait (topology changed?)\n",
-				      outputs[i]->name);
-		else
-			igt_assert_f(crtc,
-				     "PRE-SUSPEND: no driving CRTC for %s during vblank wait (bad pipe assignment?)\n",
-				     outputs[i]->name);
-
-		igt_wait_for_vblank(crtc);
+	for_each_connected_output(display, output) {
+		igt_crtc_t *crtc = igt_output_get_driving_crtc(output);
+
+		if (crtc)
+			igt_wait_for_vblank(crtc);
 	}
 }
 
-static void log_crc_for_outputs(igt_output_t **outputs, int num_outputs,
+static void log_crc_for_outputs(igt_display_t *display,
 				igt_crc_t *crcs, const char *stage)
 {
-	int i;
+	igt_output_t *output;
+	int idx = 0;
 
-	for (i = 0; i < num_outputs; i++) {
-		igt_output_t *o = outputs[i];
-		drmModeModeInfo *m = igt_output_get_mode(o);
-		char *s = igt_crc_to_string(&crcs[i]);
-		igt_crtc_t *crtc = igt_output_get_driving_crtc(o);
+	for_each_connected_output(display, output) {
+		igt_crtc_t *crtc = igt_output_get_driving_crtc(output);
+		drmModeModeInfo *m;
+		char *s;
+
+		if (!crtc)
+			continue;
+
+		m = igt_output_get_mode(output);
+		s = igt_crc_to_string(&crcs[idx]);
 
 		igt_debug("[%d] %s: output %s -> crtc %s, CRC %s, mode %dx%d@%d\n",
-			  i, stage, o->name,
+			  idx, stage, output->name,
 			  igt_crtc_name(crtc),
 			  s,
 			  m ? m->hdisplay : -1,
 			  m ? m->vdisplay : -1,
 			  m ? m->vrefresh : 0);
 		free(s);
+		idx++;
 	}
 }
 
-static void select_non_joiner_modes(int drm_fd, igt_output_t **outputs,
-				    int num_outputs)
+static bool assign_crtcs_for_outputs(igt_display_t *display,
+				     igt_output_t **outputs,
+				     int num_outputs)
 {
-	int max_dotclock = igt_get_max_dotclock(drm_fd);
+	uint32_t used_crtcs = 0;
 	int i;
 
+	for (i = 0; i < num_outputs; i++) {
+		igt_output_t *output = outputs[i];
+		igt_crtc_t *crtc, *assigned = NULL;
+
+		igt_require_f(igt_output_is_connected(output),
+			      "MST output %s disconnected (topology changed?)\n",
+			      output->name);
+
+		for_each_crtc(display, crtc) {
+			if (used_crtcs & BIT(crtc->crtc_index))
+				continue;
+
+			if (!igt_crtc_connector_valid(crtc, output))
+				continue;
+
+			assigned = crtc;
+			break;
+		}
+
+		if (!assigned)
+			return false;
+
+		igt_output_set_crtc(output, assigned);
+		if (!igt_output_is_connected(output)) {
+			igt_output_set_crtc(output, NULL);
+			igt_skip("MST output %s disconnected (topology changed?)\n",
+				 output->name);
+		}
+		used_crtcs |= BIT(assigned->crtc_index);
+	}
+
+	return true;
+}
+
+static void select_non_joiner_modes(igt_display_t *display)
+{
+	int max_dotclock = igt_get_max_dotclock(display->drm_fd);
+	igt_output_t *output;
+
 	if (max_dotclock <= 0)
 		max_dotclock = INT_MAX;
 
-	for (i = 0; i < num_outputs; i++) {
-		igt_output_t *output = outputs[i];
-		drmModeModeInfo non_joiner_mode;
+	for_each_connected_output(display, output) {
+		drmModeModeInfo *mode, *best = NULL;
+
+		if (!igt_output_get_driving_crtc(output))
+			continue;
+
+		for_each_connector_mode(output, mode) {
+			if (igt_bigjoiner_possible(display->drm_fd, mode,
+						   max_dotclock))
+				continue;
+
+			if (!best || mode->hdisplay > best->hdisplay ||
+			    (mode->hdisplay == best->hdisplay &&
+			     mode->clock > best->clock))
+				best = mode;
+		}
 
-		igt_require_f(intel_max_hdisplay_non_joiner_mode_found(drm_fd,
-									       output->config.connector,
-									       max_dotclock,
-									       &non_joiner_mode),
-			      "No non-joiner mode found for %s\n",
+		igt_require_f(best, "No non-joiner mode found for %s\n",
 			      output->name);
-		igt_output_override_mode(output, &non_joiner_mode);
+		igt_output_override_mode(output, best);
 	}
 }
 
-static void create_fbs_for_outputs(int drm_fd, igt_output_t **outputs,
-				   int num_outputs, struct igt_fb *fbs)
+static void create_fbs_for_outputs(igt_display_t *display, struct igt_fb *fbs)
 {
-	int i;
+	igt_output_t *output;
+	int idx = 0;
 
-	for (i = 0; i < num_outputs; i++) {
-		igt_output_t *output = outputs[i];
-		drmModeModeInfo *mode = igt_output_get_mode(output);
+	for_each_connected_output(display, output) {
+		drmModeModeInfo *mode;
 		igt_plane_t *primary;
 
+		if (!igt_output_get_driving_crtc(output))
+			continue;
+
+		igt_assert_lt(idx, MAX_MST_OUTPUT);
+		mode = igt_output_get_mode(output);
 		igt_require_f(mode, "No mode available for output %s\n", output->name);
 
 		primary = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 
-		igt_create_color_fb(drm_fd,
+		igt_create_color_fb(display->drm_fd,
 				    mode->hdisplay, mode->vdisplay,
 				    DRM_FORMAT_XRGB8888,
 				    DRM_FORMAT_MOD_LINEAR,
 				    0.0, 1.0, 0.0,
-				    &fbs[i]);
-		igt_plane_set_fb(primary, &fbs[i]);
+				    &fbs[idx]);
+		igt_plane_set_fb(primary, &fbs[idx]);
+		idx++;
 	}
 }
 
-static void run_mst_subset_and_verify(igt_display_t *display,
+static void cleanup_fbs_for_outputs(igt_display_t *display, struct igt_fb *fbs)
+{
+	igt_output_t *output;
+	int idx = 0;
+
+	for_each_connected_output(display, output) {
+		igt_plane_t *primary;
+
+		if (!igt_output_get_driving_crtc(output))
+			continue;
+
+		primary = igt_output_get_plane_type(output,
+						    DRM_PLANE_TYPE_PRIMARY);
+		igt_plane_set_fb(primary, NULL);
+		igt_remove_fb(display->drm_fd, &fbs[idx++]);
+	}
+}
+
+static bool run_mst_subset_and_verify(igt_display_t *display,
 				      igt_output_t **active_outputs,
-				      int num_active,
-				      int n_crtcs,
-				      uint32_t master_pipes_mask,
-				      uint32_t valid_pipes_mask)
+				      int num_active)
 {
 	igt_crc_t pre_crcs[MAX_MST_OUTPUT];
 	igt_crc_t post_crcs[MAX_MST_OUTPUT];
 	struct igt_fb fbs[MAX_MST_OUTPUT];
-	uint32_t used_pipes_mask = 0;
 	enum igt_suspend_test stest = SUSPEND_TEST_NONE;
 	int drm_fd = display->drm_fd;
 	int i;
 
-	igt_require_f(num_active <= n_crtcs,
-		      "Not enough crtcs for MST subset\n");
+	if (!assign_crtcs_for_outputs(display, active_outputs, num_active)) {
+		igt_info("MST subset of %d outputs: no valid CRTC assignment, skipping\n",
+			 num_active);
+		return false;
+	}
 
-	igt_require(igt_assign_pipes_for_outputs(drm_fd,
-						 active_outputs,
-						 num_active,
-						 n_crtcs,
-						 &used_pipes_mask,
-						 master_pipes_mask,
-						 valid_pipes_mask));
+	if (is_intel_device(drm_fd))
+		select_non_joiner_modes(display);
 
-	select_non_joiner_modes(drm_fd, active_outputs, num_active);
+	igt_require_f(intel_pipe_output_combo_valid(display),
+		      "Invalid CRTC/output combination for MST subset\n");
 
 	igt_require_f(igt_fit_modes_in_bw(display),
-		      "Unable to fit modes in bw\n");
+		      "Unable to fit modes in bw for MST subset\n");
 
-	create_fbs_for_outputs(drm_fd, active_outputs, num_active, fbs);
+	create_fbs_for_outputs(display, fbs);
 
 	igt_display_commit2(display, COMMIT_ATOMIC);
 
@@ -194,33 +253,24 @@ static void run_mst_subset_and_verify(igt_display_t *display,
 	if (is_mtk_device(drm_fd))
 		stest = SUSPEND_TEST_DEVICES;
 
-	igt_info("MST subset: %d outputs, n_crtcs=%d\n",
-		 num_active, n_crtcs);
+	igt_info("MST subset: %d outputs\n", num_active);
 
-	wait_for_vblanks(active_outputs, num_active, false);
-	collect_crc_for_active_outputs(active_outputs,
-				       num_active,
-				       pre_crcs, false);
-	log_crc_for_outputs(active_outputs, num_active, pre_crcs, "PRE-SUSPEND");
+	wait_for_vblanks(display);
+	igt_assert_eq(collect_crc_for_active_outputs(display, pre_crcs), num_active);
+	log_crc_for_outputs(display, pre_crcs, "PRE-SUSPEND");
 
 	igt_system_suspend_autoresume(SUSPEND_STATE_MEM, stest);
-	wait_for_vblanks(active_outputs, num_active, true);
-	collect_crc_for_active_outputs(active_outputs,
-				       num_active,
-				       post_crcs, true);
-	log_crc_for_outputs(active_outputs, num_active, post_crcs, "POST-SUSPEND");
+	wait_for_vblanks(display);
+	igt_assert_eq(collect_crc_for_active_outputs(display, post_crcs), num_active);
+	log_crc_for_outputs(display, post_crcs, "POST-SUSPEND");
 
 	for (i = 0; i < num_active; i++)
 		igt_assert_crc_equal(&pre_crcs[i], &post_crcs[i]);
 
 	/* Detach FBs from planes and remove them to leave a clean state */
-	for (i = 0; i < num_active; i++) {
-		igt_plane_t *primary =
-			igt_output_get_plane_type(active_outputs[i],
-						  DRM_PLANE_TYPE_PRIMARY);
-		igt_plane_set_fb(primary, NULL);
-		igt_remove_fb(drm_fd, &fbs[i]);
-	}
+	cleanup_fbs_for_outputs(display, fbs);
+
+	return true;
 }
 
 static int discover_mst_roots(igt_display_t *display,
@@ -273,22 +323,15 @@ static void mst_suspend_read_crc(igt_display_t *display)
 {
 	struct mst_root_info roots[IGT_MAX_PIPES];
 	igt_output_t *active_outputs[MAX_MST_OUTPUT];
-	uint32_t valid_pipes_mask = 0;
-	uint32_t master_pipes_mask;
-	int n_crtcs = igt_display_n_crtcs(display);
+	igt_output_t *output;
 	int num_roots, num_active, i;
-	igt_crtc_t *crtc;
-
-	for_each_crtc(display, crtc)
-		valid_pipes_mask |= BIT(crtc->hardware_pipe);
-
-	igt_set_all_master_pipes_for_platform(display, &master_pipes_mask);
 
 	num_roots = discover_mst_roots(display, roots);
 	igt_require_f(num_roots > 0, "No MST roots found\n");
 
 	for (i = 0; i < num_roots; i++) {
 		igt_dynamic_f("mst-root-%d", roots[i].root_id) {
+			bool ran_any = false;
 			int mask;
 
 			for (mask = 1; mask < (1 << roots[i].num_mst); mask++) {
@@ -309,15 +352,18 @@ static void mst_suspend_read_crc(igt_display_t *display)
 				if (!num_active)
 					continue;
 
+				/* Drop connectors the kernel removed across an earlier suspend */
+				for_each_output(display, output)
+					igt_output_refresh(output);
 				igt_display_reset(display);
 
-				run_mst_subset_and_verify(display,
-							  active_outputs,
-							  num_active,
-							  n_crtcs,
-							  master_pipes_mask,
-							  valid_pipes_mask);
+				ran_any |= run_mst_subset_and_verify(display,
+								     active_outputs,
+								     num_active);
 			}
+
+			igt_require_f(ran_any,
+				      "No MST output subset could be set up\n");
 		}
 	}
 }
diff --git a/tests/meson.build b/tests/meson.build
index da625999e..d525d17b2 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -415,9 +415,7 @@ extra_sources = {
           join_paths ('intel', 'kms_dsc_helper.c'),
           join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_joiner': [ join_paths ('intel', 'kms_joiner_helper.c') ],
-	'kms_mst': [
-           'kms_mst_helper.c',
-           join_paths ('intel', 'kms_joiner_helper.c') ],
+	'kms_mst': [ 'kms_mst_helper.c' ],
 	'kms_psr2_sf': [
           join_paths ('intel', 'kms_dsc_helper.c'),
           join_paths ('intel', 'kms_joiner_helper.c') ],
-- 
2.98.0.rc2.307.g244b56dba8-goog

