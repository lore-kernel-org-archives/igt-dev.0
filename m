Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C8A606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 09:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N/oynSJ6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0580410F869;
	Tue,  8 Dec 2026 09:08:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 37C0E10F869
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 09:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796720855; x=1828256855;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=z0QkSEJtJpMyDXRPhvB7fc++a339Q5ebhIdd4qqbuLU=;
 b=N/oynSJ6V2Kz97bQvmQCCa/gQu+W9DzQne9pQPBMOChIulMfpMsSkiBF
 +ApHHE91uX1gtbgqL12j18xJZFOMY5QlyoFJoZHUtRIzXkQISbj56jwqe
 Lv2Wbj5uW1Q3qXfX4CogMJG732OlHOKrGDLi1PJl4thwJ/T455YqVJbmB
 Q2gcu3HMnLAOqQX9k4gOR/XpaDLndqfVyg8Fm45owjxIw+O0fR3GuXVP3
 lUmc6Dmqn+0kK2YJB8CddgMOabT7GtUUf8XX4ReyJ/Dud8l119HuwW3QS
 ESHSSXvEUgTGq3OHEGa9BIxTlqRmy9CKFIswWWwHCtRCY9MNQbBrvG13o w==;
X-CSE-ConnectionGUID: L6rSSDBjQ1C3REBhoZRXVw==
X-CSE-MsgGUID: PQShJhIwR3KTZsYV6oO+yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5511665"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5511665"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:07:34 -0800
X-CSE-ConnectionGUID: VYnt+4gsSQqBNhXpAyo4Dg==
X-CSE-MsgGUID: AOHxHr7IQcGvnIQDXq4jmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14728312"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by orviesa005.jf.intel.com with ESMTP; 08 Dec 2026 01:07:33 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH i-g-t] tests/kms_async_flips: Add test for unchanged planes in
 an atomic async flip
Date: Tue,  8 Dec 2026 14:32:16 +0530
Message-Id: <20261208090216.2515934-1-arun.r.murthy@intel.com>
X-Mailer: git-send-email 2.25.1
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Userspace may list planes other than the one being flipped in an atomic
async flip commit, with the properties they already have. Such planes
don't change anything, so they must not make the async flip fail.

Add unchanged-planes-atomic, which async flips the primary plane while
listing the overlay plane again with the same fb and properties, and
expects the flip to succeed. Then check that a real property change on the
overlay plane (alpha) is still rejected with -EINVAL, and that a sync
commit right after the async flip works.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
 tests/kms_async_flips.c | 63 +++++++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/tests/kms_async_flips.c b/tests/kms_async_flips.c
index ef4b28eb5..a5c96b3e5 100644
--- a/tests/kms_async_flips.c
+++ b/tests/kms_async_flips.c
@@ -92,6 +92,9 @@
  * SUBTEST: async-flip-dpms
  * Description: Verify the async flip functionality with dpms cycle
  *
+ * SUBTEST: unchanged-planes-atomic
+ * Description: Verify that planes with no change listed in an atomic async flip do not make it fail
+ *
  * SUBTEST: overlay-atomic
  * Description: Verify overlay planes with async flips in atomic API
  *
@@ -648,6 +651,57 @@ static void test_cursor(data_t *data)
 	igt_remove_fb(data->drm_fd, &cursor_fb);
 }
 
+static void test_unchanged_planes(data_t *data)
+{
+	int ret;
+	int flags = DRM_MODE_PAGE_FLIP_EVENT;
+
+	igt_display_commit2(&data->display, COMMIT_ATOMIC);
+
+	/* Sync flip with both planes first, so both have a committed fb */
+	igt_plane_set_fb(data->plane, &data->bufs[1]);
+	igt_plane_set_fb(data->plane_overlay, &data->bufs_overlay[0]);
+	ret = igt_display_try_commit_atomic(&data->display, flags, data);
+	igt_require_f(!ret, "Overlay plane not supported\n");
+	wait_flip_event(data);
+
+	/* The first async flip is allowed to change anything, burn it */
+	flags |= DRM_MODE_PAGE_FLIP_ASYNC;
+	igt_plane_set_fb(data->plane, &data->bufs[0]);
+	ret = igt_display_try_commit_atomic(&data->display, flags, data);
+	igt_assert_eq(ret, 0);
+	wait_flip_event(data);
+
+	/*
+	 * Async flip the primary plane, and list the overlay plane again with
+	 * the very same fb and properties. Nothing changes on it, so the core
+	 * should drop it and the flip must go through.
+	 */
+	igt_plane_set_fb(data->plane, &data->bufs[1]);
+	igt_plane_set_fb(data->plane_overlay, &data->bufs_overlay[0]);
+	ret = igt_display_try_commit_atomic(&data->display, flags, data);
+	igt_assert_f(ret == 0,
+		     "Async flip with an unchanged plane listed failed: %d\n", ret);
+	wait_flip_event(data);
+
+	/* A plane that really changes a property must still be rejected */
+	igt_require(igt_plane_has_prop(data->plane_overlay, IGT_PLANE_ALPHA));
+	igt_plane_set_fb(data->plane, &data->bufs[0]);
+	igt_plane_set_fb(data->plane_overlay, &data->bufs_overlay[0]);
+	igt_plane_set_prop_value(data->plane_overlay, IGT_PLANE_ALPHA, 0x8000);
+	ret = igt_display_try_commit_atomic(&data->display, flags, data);
+	igt_assert_eq(ret, -EINVAL);
+	igt_plane_set_prop_value(data->plane_overlay, IGT_PLANE_ALPHA, 0xffff);
+
+	/* A sync commit right after must work as usual */
+	flags &= ~DRM_MODE_PAGE_FLIP_ASYNC;
+	igt_plane_set_fb(data->plane, &data->bufs[0]);
+	igt_plane_set_fb(data->plane_overlay, &data->bufs_overlay[1]);
+	ret = igt_display_try_commit_atomic(&data->display, flags, data);
+	igt_assert_eq(ret, 0);
+	wait_flip_event(data);
+}
+
 static void test_invalid(data_t *data)
 {
 	int ret, width, height;
@@ -1109,6 +1163,15 @@ int igt_main()
 			run_test(&data, test_async_flip);
 		}
 
+		igt_describe("Verify that planes with no change listed in an atomic async flip "
+			     "do not make it fail");
+		igt_subtest_with_dynamic("unchanged-planes-atomic") {
+			test_init_ops(&data);
+			data.atomic_path = true;
+			data.overlay_path = true;
+			run_test(&data, test_unchanged_planes);
+		}
+
 		igt_describe("Verify overlay planes with async flips in atomic API");
 		igt_subtest_with_dynamic("overlay-atomic") {
 			test_init_ops(&data);
-- 
2.25.1

