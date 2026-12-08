Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF6C606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nYT0SOm5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5712710E128;
	Tue,  8 Dec 2026 20:21:27 +0000 (UTC)
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15BE310FDF9
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:16:45 +0000 (UTC)
Received: by mail-yw1-f197.google.com with SMTP id
 00721157ae682-8b0bf2140b7so4869837b3.3
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:16:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761004; x=1797365804;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=triP0IZT5SYc1EnaSRX2hdKTTOLHmsXjV/bG3eqlT9A=;
 b=nYT0SOm5V/h9pbq9e5uMD+QF5JfCHSxpmBxWdn67rHNLPItZOGrXXVkX+yDg4rnSrk
 LxydQzW7T4XDSS16nXPbbB/+iMd7EJz7W0nInTIaazCdPsavON8bGul9SSpI7rt5p50H
 7gWLep4DtawuYhePJZ0ns0IOYjssHPGqrN4dhm7bc+ElsjmhJxO6B1zSVbnVtnigo/Fh
 uUDxcD3nPXSYiSw2S5gTpoKKquVeBJQzBCsYRtPQAfnr5P2C1TOFn7trxHsrwJ2qYUtw
 3ttTSUuxIZyd6TWGDbOUxeH5OtYWYSRLiVgVN8yJwHT8RIfePNN0vbGtV9jwYvOD1Fad
 qkew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761004; x=1797365804;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=triP0IZT5SYc1EnaSRX2hdKTTOLHmsXjV/bG3eqlT9A=;
 b=qdWSVNoib/uWVlL12zxqM0Vd3Aqw4VrHsl3roz8PShF3kWS82paF0JIulm61VnyfmG
 zXf6I9gS4VqKXPFxw+/zzrVg0TZtZgb5uQDQ1nKVjP/7ksRBMBbURGHbs+l9nyaE7TBo
 bFqPKr4pLM58CWCbaA0TIRxPPL2Kju1DcmAcO/4u3f+vDm8LawQS7ewSWo7PvjmPBLNg
 jKXo6Nm94gz68ixilUyDuhUrlAD9oci2UdN+B/o63KDlqkGZW7pv04Hh3vRSCtjUk+nG
 QYasXSlWhftkS1qj8Qh319Hg7WRJerhTf781pjF8B11udihBldw/ScMnefC7keKvwRmX
 UEDg==
X-Gm-Message-State: AB4q+uGNI9Qo9DqYrW9H9tT8eVI+rjEw7JyJWjlOm40vXvt2mR1O8D4Z
 x6vTCkkSIKTv7kQKYGS/pt3q7M0Yt7veSSrZazUiIcyB8iaoiAHURmo/pGiQGTszE4VVcd7RXDj
 oOvGRvlqsJw2jLdTZLrVgNbzrGXAY7iAcY7Rg3lWvsZLNXTDtpIhq7y7UEGVm9JxypknuaEvEhx
 JLO4dHuUufDp80fCYur1HCxmkA40wmQPlPXpGf7DiaOXsjht/y4w6ugNIv
X-Received: from ywbfl17.prod.google.com
 ([2002:a05:690c:3391:b0:8ab:3506:f904])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:298:b0:8b4:ccfc:e38a with SMTP id
 00721157ae682-8b735a366e4mr1941637b3.25.1796761003539; 
 Tue, 08 Dec 2026 12:16:43 -0800 (PST)
Date: Tue,  8 Dec 2026 15:16:39 -0500
In-Reply-To: <20261208201639.12380-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208201639.12380-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208201639.12380-3-gildekel@google.com>
Subject: [PATCH i-g-t v5 2/2] tests/kms_setmode: Skip non-scanout sinks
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

Unlike tests that iterate igt_display_t outputs via
igt_output_is_connected(), kms_setmode enumerates raw drmModeRes
connector combinations directly on a legacy DRM fd. On drivers that
expose writeback or non-scanout VIRTUAL connectors alongside physical
displays, kms_setmode pairs those connectors with CRTCs and fails its
legacy modeset combinations.

Initialize a temporary igt_display_t once in kms_setmode's fixture to
record output->non_scanout_sink for each connector ID, drop
DRM_CLIENT_CAP_ATOMIC afterwards so legacy setcrtc behavior is
preserved, and skip non-scanout connectors in get_connectors(). Note
that igt_display_require() also requires DRM_CAP_VBLANK_HIGH_CRTC and
runs igt_enable_connectors() (forcing disconnected VGA connectors on).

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
    - Note DRM_CAP_VBLANK_HIGH_CRTC and VGA forcing side effects of
      igt_display_require() in commit message (Mark).
    - Collect Reviewed-by from Mark Yacoub; rebase on master.
    v4:
    - No code changes; rebased on master and expanded Cc list.
    v3:
    - Split out from patch 1/2 into its own patch (Jani).
    - Match connectors by KMS connector ID via for_each_output().

 tests/kms_setmode.c | 37 +++++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/tests/kms_setmode.c b/tests/kms_setmode.c
index 702261581..cc1b6edc7 100644
--- a/tests/kms_setmode.c
+++ b/tests/kms_setmode.c
@@ -92,6 +92,7 @@
 
 static int drm_fd;
 static drmModeRes *drm_resources;
+static bool *non_scanout_sink;
 static int filter_test_id;
 static bool dry_run;
 static bool extended = false;
@@ -895,6 +896,9 @@ static int get_connectors(drmModeRes *resources, int *connector_idxs,
 		igt_assert_lt(connector_idx, resources->count_connectors);
 		connector_id = resources->connectors[connector_idx];
 
+		if (non_scanout_sink[connector_idx])
+			goto err;
+
 		if (get_one_connector(resources, connector_id, &cconfs[i]) < 0)
 			goto err;
 
@@ -1047,6 +1051,36 @@ static void restore_cpu_deep_sleep_at_exit(int sig)
 	igt_pm_enable_cpu_deep_sleep();
 }
 
+/*
+ * kms_setmode enumerates connectors directly on a legacy fd; run
+ * igt_display_require() once in the fixture to classify non-scanout
+ * sinks, then drop DRM_CLIENT_CAP_ATOMIC again.
+ */
+static void find_non_scanout_sinks(void)
+{
+	igt_display_t display;
+	igt_output_t *output;
+
+	non_scanout_sink = calloc(drm_resources->count_connectors,
+				  sizeof(*non_scanout_sink));
+	igt_assert(non_scanout_sink);
+	if (dry_run || !drm_resources->count_connectors ||
+	    !drm_resources->count_crtcs)
+		return;
+
+	igt_display_require(&display, drm_fd);
+	for (int i = 0; i < drm_resources->count_connectors; i++) {
+		for_each_output(&display, output) {
+			if (output->id == drm_resources->connectors[i]) {
+				non_scanout_sink[i] = output->non_scanout_sink;
+				break;
+			}
+		}
+	}
+	igt_display_fini(&display);
+	drmSetClientCap(drm_fd, DRM_CLIENT_CAP_ATOMIC, 0);
+}
+
 static int opt_handler(int opt, int opt_index, void *data)
 {
 	switch (opt) {
@@ -1103,6 +1137,8 @@ int igt_main_args("det:", NULL, help_str, opt_handler, NULL)
 		drm_resources = drmModeGetResources(drm_fd);
 		igt_require(drm_resources);
 
+		find_non_scanout_sinks();
+
 		max_dotclock = igt_get_max_dotclock(drm_fd);
 	}
 
@@ -1143,6 +1179,7 @@ int igt_main_args("det:", NULL, help_str, opt_handler, NULL)
 	}
 
 	igt_fixture() {
+		free(non_scanout_sink);
 		drmModeFreeResources(drm_resources);
 		drm_close_driver(drm_fd);
 	}
-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

