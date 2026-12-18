Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAB5C606A6A3
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QNCrXDNh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FC5E10E5C4;
	Fri, 18 Dec 2026 16:48:50 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ADAFE1138BB
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:26 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94cf0da7f56so511278285a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612206; x=1798217006;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=h7OkMF8q6wOYjKzLG37qLgd7TjRtL0y4r2a7c6agz0Q=;
 b=QNCrXDNhOWvYrHOX0geDGSWKQp8OKXet4g2x+KOXi9FagC9TEgV1FNCwcwasiDjD05
 gWIp1xclZxHwFiAoiWCJnaaiqQ74Kdu1ZDGNlpfECWEhh9NX94HhIZygU23Tn2ZtYJdT
 g0GXa6sANCt97+xTyTtY4+UavNITk+4iQFHKGL8uF51NQEIMtKMMvPrWPy9dKvPd2gH9
 K76lWGZ2Zfk27npJh7vuh1amn0UFr8rld0S4iYKUm+qd9Ui+Lu8I6/306ng6hfcFPUP9
 GKd2gDc2z6DcxWNLZDlLtq6dtCPR4xduPi3jA0kcliz0rlKcUtCjKT0kDHUaufPxlmql
 I6TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612206; x=1798217006;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h7OkMF8q6wOYjKzLG37qLgd7TjRtL0y4r2a7c6agz0Q=;
 b=j8vELlUAhhGIz+mBnLT35gTNCyq3q2cRhiacaEzkw9zWbgfNLpNZa8h3orYqXaYhPR
 cRKxXAOdknF7BxRWa2nS5BxCbJxMxLX0Myc3zTGMG7PJpYyIw5AKGFQswEDh1dCgrc+F
 CUeKOz3eqmpD+j6iUiM9gt7GQeJeuRGzXqSaPKLndRl51x98ntvelP3GTfFJ8CYKZqvF
 NcYsJ8y4T3Hl6m1IH7+4lpxFGdFioiDesVAzqKYWnstcIF5kVtw99s5RAC5BISWEhQD9
 YdpHc7Qc8jwaMhKHJ3nmEckDCZPFlESj1Klfz+mYoqqOLiQeLkc+7hbzE8OuFh+3VWOO
 x7zw==
X-Gm-Message-State: AB4q+uGd7fY/rCkrPyWMlp7D9hhw7CpCK+XzNz3bWV0PEEFxbXrhghRY
 wjquV6WGkt3Dn84GZIGJicz91485IovGJAzU+7gzZP04p39PYukfRN5pC2VyRlAW5w60gdnJBlD
 TwLvDpODJpXIbHL1+7pUhSTf2n38sZxdz4TWtY0Dmi+LbC41VUfnastESmFgZTQZnM1f2wpdVYN
 9FnpWbl4pxCMqKEJBUzqpo5HOoT6C7EUWfI+8YJ9NZzCyVEExiiotvIkx83JLLdpHltj0=
X-Received: from qknqk6.prod.google.com ([2002:a05:620a:8886:b0:94c:a8c4:bb3d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:630b:20b0:94a:e336:50ce with SMTP id
 af79cd13be357-9504ea65cf4mr376308885a.81.1797612205451; 
 Fri, 18 Dec 2026 08:43:25 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:20 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/5] tests/intel/kms_joiner_helper: Support non-Intel
 pipe assignment
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Kunal Joshi <kunal1.joshi@intel.com>, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Jani Nikula <jani.nikula@intel.com>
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

igt_assign_pipes_for_outputs() calls get_required_pipes(), which
returns -1 on non-Intel devices and makes pipe assignment fail
unconditionally on non-Intel drivers. Non-Intel platforms do not use
Intel pipe joiner, so each output needs one pipe.

Add bipartite single-pipe matching on non-Intel devices so outputs are
assigned to distinct CRTCs that each connector can drive, check
igt_crtc_connector_valid() on the Intel path as well, fail cleanly if
an output disconnects during CRTC binding, and unwind partial CRTC
assignments and pipe masks on failure.

Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_joiner_helper.c | 101 ++++++++++++++++++++++++++++----
 1 file changed, 91 insertions(+), 10 deletions(-)

diff --git a/tests/intel/kms_joiner_helper.c b/tests/intel/kms_joiner_helper.c
index 361680304..9e081df04 100644
--- a/tests/intel/kms_joiner_helper.c
+++ b/tests/intel/kms_joiner_helper.c
@@ -17,9 +17,6 @@ static int get_required_pipes(int drm_fd, igt_output_t *output)
 	int max_dotclock;
 	drmModeModeInfo mode;
 
-	if (!is_intel_device(drm_fd))
-		return -1;
-
 	max_dotclock = igt_get_max_dotclock(drm_fd);
 
 	is_ultra = ultrajoiner_mode_found(drm_fd,
@@ -49,18 +46,25 @@ static int get_required_pipes(int drm_fd, igt_output_t *output)
 static int find_consecutive_pipes(int n_pipes,
 				  uint32_t available_pipes_mask,
 				  uint32_t master_pipes_mask,
+				  igt_output_t *output,
 				  int count)
 {
 	int i = 0, pipe_idx = 0;
 	bool can_use;
 
 	for (int start = 0; start < n_pipes; start++) {
+		igt_crtc_t *crtc;
+
 		if (((start + count) - 1) >= n_pipes)
 			break;
 
 		if ((count > 1) && (!(BIT(start) & master_pipes_mask)))
 			continue;
 
+		crtc = igt_crtc_for_pipe(output->display, start);
+		if (!crtc || !igt_crtc_connector_valid(crtc, output))
+			continue;
+
 		can_use = true;
 		for (i = 0; i < count; i++) {
 			pipe_idx = start + i;
@@ -75,6 +79,33 @@ static int find_consecutive_pipes(int n_pipes,
 	return -1;
 }
 
+/*
+ * Augmenting-path step of a 1:1 output-to-pipe matching: find a free valid
+ * pipe for outputs[idx], moving earlier outputs to other pipes if needed.
+ * owner[pipe] holds the index of the output using that pipe, or -1.
+ */
+static bool match_output_to_pipe(igt_output_t **outputs, int idx, int n_pipes,
+				 uint32_t available_pipes_mask, int *owner,
+				 uint32_t *visited)
+{
+	for (int pipe = 0; pipe < n_pipes; pipe++) {
+		igt_crtc_t *crtc = igt_crtc_for_pipe(outputs[idx]->display, pipe);
+
+		if (!(BIT(pipe) & available_pipes_mask) || (*visited & BIT(pipe)) ||
+		    !crtc || !igt_crtc_connector_valid(crtc, outputs[idx]))
+			continue;
+
+		*visited |= BIT(pipe);
+		if (owner[pipe] < 0 ||
+		    match_output_to_pipe(outputs, owner[pipe], n_pipes,
+					 available_pipes_mask, owner, visited)) {
+			owner[pipe] = idx;
+			return true;
+		}
+	}
+	return false;
+}
+
 static enum hardware_pipe get_next_master_pipe(uint32_t pipe_mask)
 {
 	int i;
@@ -123,10 +154,12 @@ void igt_set_all_master_pipes_for_platform(igt_display_t *display, uint32_t *mas
  * @valid_pipes_mask: bitmask of valid (non-fused) pipes
  *
  * Assign pipes to outputs based on the number of required pipes.
- * This function will assign 1, 2, or 4 consecutive pipes to each output.
+ * On Intel this assigns 1, 2, or 4 consecutive pipes to each output; on other
+ * drivers it assigns one pipe per output that the connector can drive.
  * It will also mark the used pipes in the bitmask.
  *
- * Returns: true if all outputs can be assigned successfully; false otherwise.
+ * Returns: true if all outputs can be assigned successfully; false otherwise,
+ * leaving @used_pipes_mask unchanged.
  */
 bool igt_assign_pipes_for_outputs(int drm_fd,
 				  igt_output_t **outputs,
@@ -138,25 +171,63 @@ bool igt_assign_pipes_for_outputs(int drm_fd,
 {
 	int i = 0, idx  = 0, needed = 0, start = 0;
 	uint32_t available_pipes_mask = 0;
+	uint32_t orig_used_pipes_mask = *used_pipes_mask;
 	enum hardware_pipe mp = PIPE_NONE;
 	igt_output_t *out;
 
+	/* No joiner: one pipe per output, matched so asymmetric CRTC masks fit. */
+	if (!is_intel_device(drm_fd)) {
+		int owner[IGT_MAX_PIPES];
+
+		_Static_assert(IGT_MAX_PIPES <= 32,
+			       "visited mask requires IGT_MAX_PIPES <= 32");
+		igt_assert_lte(n_pipes, IGT_MAX_PIPES);
+		available_pipes_mask = (~(*used_pipes_mask)) & valid_pipes_mask;
+		for (i = 0; i < IGT_MAX_PIPES; i++)
+			owner[i] = -1;
+
+		for (idx = 0; idx < num_outputs; idx++) {
+			uint32_t visited = 0;
+
+			if (!match_output_to_pipe(outputs, idx, n_pipes,
+						  available_pipes_mask, owner,
+						  &visited)) {
+				igt_debug("Cannot allocate a pipe for output %s\n",
+					  outputs[idx]->name);
+				return false;
+			}
+		}
+
+		idx = num_outputs - 1;
+		for (start = 0; start < n_pipes; start++) {
+			if (owner[start] < 0)
+				continue;
+
+			out = outputs[owner[start]];
+			igt_info("Assigning pipe %s to output %s\n",
+				 kmstest_pipe_name(start), out->name);
+			igt_output_set_crtc(out, igt_crtc_for_pipe(out->display, start));
+			if (!igt_output_is_connected(out))
+				goto fail;
+			*used_pipes_mask |= BIT(start);
+		}
+		return true;
+	}
+
 	for (idx = 0; idx < num_outputs; idx++) {
 		igt_crtc_t *crtc;
 
 		out = outputs[idx];
 		needed = get_required_pipes(drm_fd, out);
-		if (needed < 0)
-			return false;
 
 		available_pipes_mask = (~(*used_pipes_mask)) & valid_pipes_mask;
 		start = find_consecutive_pipes(n_pipes, available_pipes_mask,
-				master_pipes_mask, needed);
+					       master_pipes_mask, out, needed);
 
 		if (start < 0) {
 			igt_debug("Cannot allocate %d consecutive pipes for output %s\n",
 					needed, out->name);
-			return false;
+			goto fail;
 		}
 
 		igt_info("Assigning %d pipes [start=%s..%s] to output %s\n",
@@ -172,17 +243,27 @@ bool igt_assign_pipes_for_outputs(int drm_fd,
 			if (mp == PIPE_NONE) {
 				igt_debug("Failed to confirm master pipe for %s\n",
 						out->name);
-				return false;
+				goto fail;
 			}
 			igt_debug("Using pipe %s as master.\n", igt_crtc_name(crtc));
 		}
 
 		igt_output_set_crtc(out, crtc);
+		/* set_crtc re-reads the connector; an MST output may be gone */
+		if (!igt_output_is_connected(out))
+			goto fail;
 
 		for (i = 0; i < needed; i++)
 			*used_pipes_mask |= BIT(start + i);
 	}
 	return true;
+
+fail:
+	/* Leave no output bound to a CRTC when the whole set cannot be assigned. */
+	for (i = 0; i <= idx; i++)
+		igt_output_set_crtc(outputs[i], NULL);
+	*used_pipes_mask = orig_used_pipes_mask;
+	return false;
 }
 
 /**
-- 
2.98.0.rc1.299.g237ac43ce3-goog

