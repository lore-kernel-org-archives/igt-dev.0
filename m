Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DC7C606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 06:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BMpjlphY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8EBD10E198;
	Fri,  4 Dec 2026 06:26:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0C49610E18B
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 06:25:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796365551; x=1827901551;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=T3X7fda/xGuAo6GbDijweJ8vBBEjqqA42GtXtY7UuKI=;
 b=BMpjlphYBvWrKVqeJryrRLwXTLxpkZ3UNv71ut3LJNFYrX5HOa+TaBaj
 b9xi2N8MM0Dh3CbCOKwkNoUQUbF8uQXfuAulPA+FP/xM2la+8dbsQAcEi
 3qBLdmuDtMFSZzshjNPf8aR3wccOzCbdZuXUD5WiSm8bQHNW9Cg0SVM1r
 YxFCig5fH9BH7ezGmzCbbRzwdfERYekP8B3yGhg+R//5Emfbh76H/f3xj
 oD6pyeaUc+84o0aIExTI8JWsJ4LLgB27HDPyTULwt0CDCsEFWlSNk8Igj
 F1qPkPifbiFbBjKEC49WUISPStAtFZhMGVF4b1ZQkIMUJiPJ7K30X9zzX w==;
X-CSE-ConnectionGUID: r1I9X7wlQDCEoE2DwbV4Nw==
X-CSE-MsgGUID: w0eoVOAoTfOF2akCK8xO9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5227935"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5227935"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:25:50 -0800
X-CSE-ConnectionGUID: kasivhBmSTSxpROspq6Veg==
X-CSE-MsgGUID: dVYVnE2GTZqbuVx7MFz2yw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14067670"
Received: from karthik-x299-aorus-gaming-3-pro.iind.intel.com ([10.190.238.68])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 22:25:48 -0800
From: Karthik B S <karthik.b.s@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: swati2.sharma@intel.com, sowmiya.s@intel.com, ankit.k.nautiyal@intel.com,
 Karthik B S <karthik.b.s@intel.com>
Subject: [PATCH i-g-t] tests/intel/kms_dsc: Force single pipe for non-joiner
 subtests
Date: Fri,  4 Dec 2026 11:52:14 +0530
Message-ID: <20261204062214.2932066-1-karthik.b.s@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Non-joiner subtests pick a mode based on max dotclock and hdisplay, but
the kernel can still fall back to joiner, e.g. on MTL 3840x2160@144
(1304900 kHz) exceeds the single pipe limit once DSC bubbles are added.
This fails on the last pipe, as joiner isn't supported there.

Force a single pipe via debugfs for non-joiner subtests, so the kernel
prunes such modes, and reset it for joiner subtests as a failed or
skipped subtest skips test_cleanup(). Also re-read the connector after
igt_output_set_crtc(), as it frees the old one.

Fixes: 86679142531b ("tests/intel/kms_dsc: Add force dsc and joiner variants")
Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16368
Signed-off-by: Karthik B S <karthik.b.s@intel.com>
---
 tests/intel/kms_dsc.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/tests/intel/kms_dsc.c b/tests/intel/kms_dsc.c
index a9e4d976b..1ad142ed9 100644
--- a/tests/intel/kms_dsc.c
+++ b/tests/intel/kms_dsc.c
@@ -207,7 +207,22 @@ static void update_display(data_t *data, uint32_t test_type)
 		force_dsc_fractional_bpp_enable(data->drm_fd, data->output);
 	}
 
+	/*
+	 * Non-joiner: the kernel can still fall back to joiner for a mode
+	 * below the max dotclock (e.g. due to DSC bubbles), which fails on
+	 * the last pipe. Force a single pipe so that such modes are pruned.
+	 *
+	 * Joiner: reset to default, as a failed or skipped subtest doesn't
+	 * reach test_cleanup().
+	 */
+	if (igt_has_force_joiner_debugfs(data->drm_fd, output->name))
+		kmstest_force_connector_joiner(data->drm_fd, connector,
+					       data->force_joined_pipes == JOINED_PIPES_DEFAULT ?
+					       JOINED_PIPES_NONE : JOINED_PIPES_DEFAULT);
+
+	/* Refreshes the output, connector modes are updated after this */
 	igt_output_set_crtc(output, data->crtc);
+	connector = output->config.connector;
 	primary = igt_output_get_plane_type(output, DRM_PLANE_TYPE_PRIMARY);
 
 	igt_skip_on(!igt_plane_has_format_mod(primary, data->plane_format,
-- 
2.43.0

