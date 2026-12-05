Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF677606A33F
	for <igt-dev@archiver.kernel.org>; Sat,  5 Dec 2026 04:07:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XU1xTiEE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7F5810E206;
	Sat,  5 Dec 2026 04:07:03 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DDB910E206
 for <igt-dev@lists.freedesktop.org>; Sat,  5 Dec 2026 04:03:18 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-946038e22f5so344856385a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 04 Dec 2026 20:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796443397; x=1797048197;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bKjb9m0fYefi/mcvS3cHvADkwMMcrTXnUJo+EcN733s=;
 b=XU1xTiEEUDFmC3Y/gHUs/qFQnjN4MihNgf3kRKVQclX84LUyR0aXoZdqs3o32QzQr4
 Wdw0tR+sE7MAB9Snt0BtKdGAF6lSaIJnu8v7RNV9xj35GlpdGWiRhl2Hsz7LVa6/78Sq
 aLQo4MvUizZZPZquXo+rNFnD/pqEFtCG5JzF48Q0kWWlmuh8HJ1aU6Oxu3fw0wBiNc0B
 nvMi2XOVFxcOrMhpG0gbM2O7uIzMWZJgVU/oL6P+bp6U5njDSC2wcu+0SaJ6rnLkorTo
 fn3E+Np1BsYDYzOPy3jQVCnGBKz51NmRXHgG+YcN2EyrjBXF9PeSd6fPU3OWgkI+ucro
 RvJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796443397; x=1797048197;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bKjb9m0fYefi/mcvS3cHvADkwMMcrTXnUJo+EcN733s=;
 b=n/pQKFH/GmoQDLoXTRlY1akoCODrrpnfT6n2CLKwimomYq1dEuyivKjNS2A6wu1IsR
 y4uOuCCdHOAnVbIh0+4YeeNaUUrcmfads3+bxVPL+ZS29iTvdtq0COpLbVRw1iKrOP1f
 vqIiOSQ+QH9wX+xU2cyqixtqzn9Pt2QlIaf/+2b8DN+kVmXiWxpRX+W8BPblNRpNNaCz
 TTwgcv4/vK7s4WIczXMOlkZf5JOBm+ftmxQqAf2yLSHszZRPFNhALxTfP2bpepqmcOU0
 ERWt94/TyjFovcGGUvHHAgZH8IClV6rphIdIvrQsZRtG6sqYH7ITggBvG61m7dThY5VC
 yzlA==
X-Gm-Message-State: APuU4Z/iB0vTpxzpejq8tsPL71RK+/g5ny6yP2BoP7PXaJeH5wQjJwaz
 Pd82E6C7wOBNqTcLBSHWrWchmFlR8HWxAZU/q4iFq5MMv1Pg0Uk3WsEqo8zAxeYso67vAv1mZzg
 owgZ+vTIdwWy0a4rp41UCQKXkHVChCTHz4UpAQuGgYj6MnBuc3opyhYJPtbEQjyN34qYds2kqqn
 RJHHinIaYdg/F/w0g4BeeklK1GEe1Cx2Ohp+nl38yXQOoLZerwZ3xgj7hD
X-Received: from qknyf5.prod.google.com ([2002:a05:620a:3bc5:b0:93f:2194:e3a7])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6c0a:b0:94a:889:5a33 with SMTP id
 af79cd13be357-94a827c22cbmr641662985a.30.1796443396980; 
 Fri, 04 Dec 2026 20:03:16 -0800 (PST)
Date: Fri,  4 Dec 2026 23:03:12 -0500
In-Reply-To: <20261205040312.350521-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205040312.350521-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205040312.350521-3-gildekel@google.com>
Subject: [PATCH i-g-t v4 2/2] tests/kms_setmode: Skip non-scanout sinks
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
preserved, and skip non-scanout connectors in get_connectors().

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
Assisted-by: Claude:claude-fable-5.2
Signed-off-by: Gil Dekel <gildekel@google.com>
---

Notes:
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

