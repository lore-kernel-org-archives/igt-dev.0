Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86FE2606A32D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WuKNgK6N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43DFD10FDE3;
	Tue,  8 Dec 2026 20:19:30 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE0F810FDF4
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:43 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55e6eed6e76so4000961cf.1
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:16:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761003; x=1797365803;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ElJlwSaGhLZSNnKUwhkdO2NXf7dUqmRMtU3vM1uq3pk=;
 b=WuKNgK6NsmkLy6c259KJVhRcP9rw/FHGDLn0n/sw/UzXBABcurW0lL87xJUvApqRh1
 oi5nwsGOMadkLyx0esNN3NW774+l8CHYUH+l/BMh089SkPXa4iLlW0OtrCXBtaJzHHEf
 ZHpMMTu2b3SNFhbL1kNoh4NKmRlWrz3gTFPV6rFB5h1z8rG0gzZ/8Cva3vPrBJYuS/LU
 GPWYo7UBUyiTySvumhtWGYARquKhVmhpixiwIbkp8i/kIt5AwSnNdw71X31GbUwtzH3d
 /AH+Cjo386v1PjCjnamSzPd97zsCz8/poGl9pq5eqHsRdpGi+9WkmWGEW2KwMsNk1K5P
 7fxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761003; x=1797365803;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ElJlwSaGhLZSNnKUwhkdO2NXf7dUqmRMtU3vM1uq3pk=;
 b=i2R/SMLwvRRGem0s07UQ4MZObkFz13f5rE2sQuEhWbllRnh42x25Qgw3RtknzwcF0R
 9JybgS59bBEsKS9RtcYV/SSevkAum06hzyDJEOr/+okB7g6+Ww94imQBLBdulsmKZrpc
 +quDElS+yCcv9uoawlq2icrwTHYr/fE7yK7PUTja9VKlldFL7dJ6P/cfiB9N1LQtIzrm
 yNhpy67P9Aos+PkQ9KR9SFHbKljGV/XFWhnEcSCejk+6evId579fJ8+nuU952uz35LaE
 nHEKWD08kDObCBMCWEOAW+rsRssfqU0tWDNNMQjMpz7WzZqU2aC63sJPLZFa+/PUWVoQ
 C9+Q==
X-Gm-Message-State: APuU4Z+5miVO6JS01eZxjmXCfYosHznt2f81Bv/cFfWVYCDOWoX4lmDT
 xZA1lNt97oCfo46l6WsUMCqrO5iPDaZUeOqIYrnI/WuUd8ZQk6TVv+2RaUJT3TxJ6royhxWe9Ja
 ZrgaIvjYteIVK27E7N57eMwo3uQ16jBwDOLhP81qThL3z4Jh1qjzfsK2QOjSBKvsI7NBmbjKlsS
 eqPJZr9xI265wVv/dJtjSAYRvwbiXKBXbm1kKnU7Ixsx77pxlKvYRhkfAL
X-Received: from qtpa13.prod.google.com ([2002:ac8:720d:0:b0:536:6542:9ba1])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:1dcc:b0:55d:3473:cf11 with SMTP id
 d75a77b69052e-55e7da93cf1mr2558361cf.74.1796761002351; 
 Tue, 08 Dec 2026 12:16:42 -0800 (PST)
Date: Tue,  8 Dec 2026 15:16:38 -0500
In-Reply-To: <20261208201639.12380-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208201639.12380-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208201639.12380-2-gildekel@google.com>
Subject: [PATCH i-g-t v5 1/2] lib/igt_kms: Skip non-scanout connectors
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>, 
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

igt_output_is_connected() trusts connector status and mode count alone,
assuming every DRM_MODE_CONNECTED connector with modes is a scanout
display. That breaks when a driver exposes a non-scanout connector, such
as a writeback connector or a non-scanout DRM_MODE_CONNECTOR_VIRTUAL
endpoint alongside physical outputs: generic KMS tests select that
connector and fail their first modeset with -EINVAL because no
destination buffer is attached. For example, Qualcomm's downstream msm
SDE driver exposes its writeback output as an always-connected VIRTUAL
connector alongside physical eDP and DP connectors.

Commit 321448df7fc9 ("lib/igt_kms: Do not treat writeback and virtual
connectors as connected") skipped all virtual connectors:
https://lore.kernel.org/igt-dev/20260819190740.1392859-1-markyacoub@google.com/
That broke VKMS, which only exposes virtual connectors, and was
reverted:
https://lore.kernel.org/igt-dev/20260828-vkms_virtual_output_fix-v1-1-789718f4cb00@igalia.com/

In igt_display_reset_outputs(), classify each output via standard KMS
uAPI:
- DRM_MODE_CONNECTOR_WRITEBACK connectors, and any connector exposing
  WRITEBACK_FB_ID, are marked non_scanout_sink.
- Devices with only virtual connectors (VKMS, virtio-gpu, vmwgfx) skip
  probing (0 extra ioctls) and keep all virtual connectors as displays.
- Physical-only drivers (i915, xe, amdgpu, nouveau, upstream msm) also
  skip probing (0 extra ioctls).
- Only when a connected VIRTUAL connector coexists with physical
  connectors on the same device, test-commit (DRM_MODE_ATOMIC_TEST_ONLY)
  a linear XRGB8888 primary plane on each compatible CRTC once during
  igt_display_reset_outputs(), marking non_scanout_sink only if every
  CRTC rejects it. If atomic is unavailable or the caller is not DRM
  master (-EACCES), keep the connector.

igt_output_is_connected() skips outputs with non_scanout_sink set, while
writeback tests (kms_writeback, kms_colorop) walk for_each_output()
directly and still find writeback connectors. Note that
for_each_disconnected_output() is defined as !igt_output_is_connected(),
so non-scanout connectors now appear there as disconnected outputs
(e.g., kms_properties connector-properties-atomic runs on them without
a CRTC). Tests that walk raw drmModeRes directly via
kmstest_get_connector_config() (kms_flip, testdisplay, kms_3d) are left
for follow-up work.

Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Melissa Wen <mwen@igalia.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Alex Hung <alex.hung@amd.com>
Cc: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
Cc: Mark Yacoub <markyacoub@google.com>
Reviewed-by: Mark Yacoub <markyacoub@google.com>
Assisted-by: Claude:claude-fable-5.2
Signed-off-by: Gil Dekel <gildekel@google.com>
---

Notes:
    v5:
    - Drop redundant !mode check in virtual_output_can_scanout()
      (Mark).
    - Add inline comment explaining orig_ref save/restore (Mark).
    - Document for_each_disconnected_output() side effect and raw
      drmModeRes follow-up tests in commit message (Mark).
    - Collect Reviewed-by from Mark Yacoub; rebase on master.
    v4:
    - No code changes; rebased on master.
    - Reframed commit message around non-scanout connectors in general,
      with downstream msm SDE as an example; expanded Cc list.
    v3:
    - Split kms_setmode changes into patch 2/2 (Jani).
    - Use for_each_output() in igt_display_reset_outputs() (Jani).
    - Clarify driver motivation and zero-ioctl CI path in commit
      message (Jani).
    v2:
    - Replace custom libdrm dumb-buffer probing with an
      igt_display_t/igt_fb TEST_ONLY probe.

 lib/igt_kms.c | 87 +++++++++++++++++++++++++++++++++++++++++++++++++--
 lib/igt_kms.h |  8 +++--
 2 files changed, 89 insertions(+), 6 deletions(-)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index d554d42e9..b49d04574 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -2845,6 +2845,7 @@ void igt_display_reset(igt_display_t *display)
 
 static void igt_fill_plane_format_mod(igt_display_t *display, igt_plane_t *plane);
 static void igt_fill_display_format_mod(igt_display_t *display);
+static int igt_atomic_commit(igt_display_t *display, uint32_t flags, void *user_data);
 
 static bool igt_crtc_has_valid_output(igt_crtc_t *crtc)
 {
@@ -2905,6 +2906,54 @@ static void igt_handle_spurious_hpd(igt_display_t *display)
 	dump_connector_attrs();
 }
 
+static bool connector_type_is_physical(uint32_t connector_type)
+{
+	return connector_type != DRM_MODE_CONNECTOR_VIRTUAL &&
+	       connector_type != DRM_MODE_CONNECTOR_WRITEBACK;
+}
+
+/* Probe whether a VIRTUAL connector accepts a primary-plane scanout modeset. */
+static bool virtual_output_can_scanout(igt_display_t *display,
+				       igt_output_t *output)
+{
+	drmModeModeInfo *mode = igt_output_get_mode(output);
+	struct igt_fb fb;
+	igt_crtc_t *crtc;
+	int ret = -ENODEV;
+
+	if (!display->is_atomic ||
+	    igt_create_fb(display->drm_fd, mode->hdisplay, mode->vdisplay,
+			  DRM_FORMAT_XRGB8888, DRM_FORMAT_MOD_LINEAR, &fb) <= 0)
+		return true;
+
+	for_each_crtc(display, crtc) {
+		igt_plane_t *primary, *orig_ref;
+
+		if (!(output->config.valid_crtc_index_mask &
+		      (1 << crtc->crtc_index)))
+			continue;
+
+		igt_output_set_crtc(output, crtc);
+		primary = igt_output_get_plane_type(output,
+						    DRM_PLANE_TYPE_PRIMARY);
+		/* igt_plane_set_fb() moves the global plane ref; save to restore. */
+		orig_ref = primary->ref->ref;
+		igt_plane_set_fb(primary, &fb);
+		ret = igt_atomic_commit(display,
+					DRM_MODE_ATOMIC_TEST_ONLY |
+					DRM_MODE_ATOMIC_ALLOW_MODESET,
+					NULL);
+		igt_plane_set_fb(primary, NULL);
+		igt_plane_set_crtc(orig_ref, orig_ref->crtc);
+		igt_output_set_crtc(output, NULL);
+		if (!ret || ret == -EACCES)
+			break;
+	}
+
+	igt_remove_fb(display->drm_fd, &fb);
+	return !ret || ret == -EACCES;
+}
+
 /**
  * igt_display_reset_outputs:
  * @display: a pointer to an initialized #igt_display_t structure
@@ -2914,9 +2963,11 @@ static void igt_handle_spurious_hpd(igt_display_t *display)
  */
 void igt_display_reset_outputs(igt_display_t *display)
 {
+	igt_output_t *output;
 	igt_crtc_t *crtc;
 	int i;
 	drmModeRes *resources;
+	bool has_physical = false;
 
 	/* Clear any existing outputs*/
 	if (display->n_outputs) {
@@ -2943,9 +2994,10 @@ void igt_display_reset_outputs(igt_display_t *display)
 		     display->n_outputs);
 
 	for (i = 0; i < display->n_outputs; i++) {
-		igt_output_t *output = &display->outputs[i];
 		drmModeConnector *connector;
 
+		output = &display->outputs[i];
+
 		/*
 		 * We don't assign each output a pipe unless
 		 * a CRTC is set with igt_output_set_crtc().
@@ -2969,9 +3021,38 @@ void igt_display_reset_outputs(igt_display_t *display)
 	 * display. */
 	igt_display_reset(display);
 
-	for_each_crtc(display, crtc) {
-		igt_output_t *output;
+	/* Classify non-scanout sinks before igt_output_is_connected() below. */
+	for_each_output(display, output) {
+		drmModeConnector *c = output->config.connector;
 
+		if (c && connector_type_is_physical(c->connector_type)) {
+			has_physical = true;
+			break;
+		}
+	}
+
+	for_each_output(display, output) {
+		drmModeConnector *c = output->config.connector;
+
+		if (!c)
+			continue;
+
+		if (c->connector_type == DRM_MODE_CONNECTOR_WRITEBACK ||
+		    output->props[IGT_CONNECTOR_WRITEBACK_FB_ID]) {
+			output->non_scanout_sink = true;
+		} else if (c->connector_type == DRM_MODE_CONNECTOR_VIRTUAL &&
+			   has_physical &&
+			   c->connection == DRM_MODE_CONNECTED &&
+			   c->count_modes) {
+			output->non_scanout_sink =
+				!virtual_output_can_scanout(display, output);
+			if (output->non_scanout_sink)
+				igt_info("%s: not a scanout sink, not used as a display\n",
+					 output->name);
+		}
+	}
+
+	for_each_crtc(display, crtc) {
 		if (!igt_crtc_has_valid_output(crtc))
 			continue;
 
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 4e4005665..589187ab4 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -515,6 +515,7 @@ typedef struct {
 	struct kmstest_connector_config config;
 	char *name;
 	bool force_reprobe;
+	bool non_scanout_sink;
 	igt_crtc_t *pending_crtc;
 	bool use_override_mode;
 	drmModeModeInfo override_mode;
@@ -671,14 +672,15 @@ void igt_wait_for_vblank_ts_seq(igt_crtc_t *crtc, uint64_t *ts_ns, unsigned int
  * igt_output_is_connected:
  * @output: #igt_output_t to check.
  *
- * Returns: True if given @output's connection status is CONNECTED,
- * else False.
+ * Returns: True if given @output is a scanout sink whose connection
+ * status is CONNECTED, else False.
  */
 static inline bool igt_output_is_connected(igt_output_t *output)
 {
 	/* Something went wrong during probe? */
 	if (!output->config.connector ||
-	    !output->config.connector->count_modes)
+	    !output->config.connector->count_modes ||
+	    output->non_scanout_sink)
 		return false;
 
 	if (output->config.connector->connection == DRM_MODE_CONNECTED)
-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

