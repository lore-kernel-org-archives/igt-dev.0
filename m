Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8C8606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cugcE1Xi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2B70D112FFA;
	Thu, 10 Dec 2026 23:27:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9914C112FDF
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944759; x=1828480759;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=Ua1fXLYZE1L0jrOJmlJl6VTgO+68qVUjcQYHFnMcWbI=;
 b=cugcE1XigGHXLdwUAw+ibuX2BzZ4mpvCjXDGP/hewXEJaq/3twS+g8Hs
 tOH3voG3ma8HfrPoQrzlwUho7x3GhsQqEHm8qZKcHLObvXGdOqcXkstym
 tjsRJVE76LLtFUWJvhzBz3yhEhIQgF2QG1gOpnGokI5jjG0tCegV9fu/S
 VK0Nf/H+bH3DwFDNE7oPWAznm3w6ZisqxLywrfxluveetQmB/ZlfWSljO
 4xy2Sm3ldMrsBZ69xnTwMDhYM3k3C44DjkTEXOZbXvQr8hUyAQrYZ4AAR
 AKuRBmF3+KCSiVTbsOvHP06NMqRxl+KEE2JZ4eKSHzAHYESt1QxwpAY9a A==;
X-CSE-ConnectionGUID: GnrVxEEkSoOOluq6mvycYg==
X-CSE-MsgGUID: oXduG1iiQD2hoyYXUZxKvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981362"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981362"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: +s2YEOQhSiSr4kSlj4qjmw==
X-CSE-MsgGUID: Nwpi+qBJQ4acEHm8CsU2gQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671941"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 8/8] tests/intel/xe_oa: Add an all OA units variant to the
 unbind/rebind test
Date: Thu, 10 Dec 2026 15:19:04 -0800
Message-ID: <20261210231855.363995-18-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Open a stream with a mmapped OA buffer on every OA unit, so that unbind
quiesces streams on all GTs and OA units at once, and run all checks on
each of them.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2: Traverse all streams for unbind_stream_check_live() (Shekhar)
---
 tests/intel/xe_oa.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index 9f4879919df7..240992df359b 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -2867,6 +2867,7 @@ static bool mem_is_zero(const void *vaddr, size_t len)
 #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
 #define UNBIND_STREAM_DISABLED		(1 << 1)
 #define UNBIND_EXEC_QUEUE		(1 << 2)
+#define UNBIND_ALL_UNITS		(1 << 3)
 
 #define UNBIND_MAX_STREAMS	16
 
@@ -3164,6 +3165,7 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 	struct unbind_stream *primary = &streams[0];
 	const struct drm_xe_engine_class_instance *hwe = NULL;
 	bool disabled = flags & UNBIND_STREAM_DISABLED;
+	const struct drm_xe_oa_unit *oau;
 	uint32_t vm, exec_q = 0;
 	int ret, i;
 
@@ -3178,16 +3180,28 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 
 	unbind_num_streams = 0;
 	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags, exec_q, hwe);
+	if (flags & UNBIND_ALL_UNITS) {
+		for_each_oa_unit(oau) {
+			if (oau->oa_unit_id == oau0->oa_unit_id)
+				continue;
+			igt_assert_lt(unbind_num_streams, UNBIND_MAX_STREAMS);
+			unbind_stream_open(&streams[unbind_num_streams++], oau, flags, 0, NULL);
+		}
+	}
 	igt_debug("Opened %d OA stream(s)\n", unbind_num_streams);
 
 	/*
 	 * A disabled stream produces no OA data, so a reader and a poller stay blocked on it
 	 * until unbind kills the stream
 	 */
-	if (disabled)
+	if (disabled) {
+		/* The waiters only support a single stream */
+		igt_assert_eq(unbind_num_streams, 1);
 		unbind_waiters_start(primary);
-	else
-		unbind_stream_check_live(primary);
+	} else {
+		for (i = 0; i < unbind_num_streams; i++)
+			unbind_stream_check_live(&streams[i]);
+	}
 
 	/* Guard against a wedged unbind/bind */
 	igt_set_timeout(60, "xe unbind timed out (wedged?)");
@@ -5725,6 +5739,7 @@ int igt_main_args("b:td", long_options, help_str, opt_handler, NULL)
 			{ "open", 0 },
 			{ "disabled", UNBIND_STREAM_DISABLED },
 			{ "exec-queue", UNBIND_EXEC_QUEUE },
+			{ "all-units", UNBIND_ALL_UNITS },
 		};
 
 		for (int i = 0; i < ARRAY_SIZE(unbind_variants); i++) {
-- 
2.55.0

