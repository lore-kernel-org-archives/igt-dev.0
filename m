Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2433606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ka+dfofU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75F8810E708;
	Fri,  4 Dec 2026 17:43:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 23BBF1130E8
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796406029; x=1827942029;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=e5P+CajPcl8STvZHiTsaciNwO+zJXM09F/iMmVMQrRY=;
 b=ka+dfofUIc1eI65tz0R74P6idpz98uSq4fWkMGo1VDj7WjATkIDxIny2
 5SvkWPll67K2rcX8XsW6AnZKx+eVc8vjviuzFRXlmu/lqz7vUgHYZv46k
 ct7umxrDDJZCLFSvnAhD4RxzeKYiZSn4tlAWWfcZmIBkgVWEqsICxaBOK
 O/9QHFu9EeTB0gmmJ3WBtp0+cJE+CZFbv6BZ9hWtvRFONO5AjR7MWMoVt
 Pg8WrRr8I60CcWikw7nPxNk/81Zz93XJvCkf+jUmxiQDN+rVdsrnZJQiJ
 14ZdyNEXuixU+YxCtHZ3gxrBs8JFiDV3loKmj1mIN76mjTsHbuV0rowbC Q==;
X-CSE-ConnectionGUID: QAOM7JkaQ0yvZ5ungDb52Q==
X-CSE-MsgGUID: kkuau7M3SPCj9BubNigyjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5405680"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5405680"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:29 -0800
X-CSE-ConnectionGUID: 05VYx9orT/2xB7p1nHTgpg==
X-CSE-MsgGUID: LQpnamYdT8S4GIPXJjqjAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14035410"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:27 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>,
 =?UTF-8?q?Juha-Pekka=20Heikkil=C3=A4?= <juhapekka.heikkila@gmail.com>,
 Jani Nikula <jani.nikula@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH i-g-t v11 2/9] tests/kms_async_flips: set bitmask for
 available hardware pipes
Date: Fri,  4 Dec 2026 18:40:09 +0100
Message-ID: <20261204174016.1914923-3-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261204174016.1914923-1-michal.grzelak@linux.intel.com>
References: <20261204174016.1914923-1-michal.grzelak@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mapping from hardware pipe into CRTC is needed when testing suspend
since we need to run test on at least first and last pipe. Currently
there is a direct mapping between CRTC and hardware pipe but this will
break after introduction of pipe reordering.

Compute bitmask of all available CRTCs. While doing it also compute
first and last pipe. Recompute the bitmask on each test since testing
first and last pipe will only be needed in suspend-resume scenario.

Skip testing CRTCs that map to unavailable pipes. Currently this is a
no-op but this will change after limiting suspend tests to first and
last pipe.

v10->v11
- use bitmask instead of bools' array (Jani)

v9->v10
- clear array of available pipes before each recomputation (J-P)

v7->v8
- add patch

Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 tests/kms_async_flips.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/tests/kms_async_flips.c b/tests/kms_async_flips.c
index 8884efd8ba..3312c2188a 100644
--- a/tests/kms_async_flips.c
+++ b/tests/kms_async_flips.c
@@ -140,6 +140,7 @@ typedef struct {
 	bool flip_pending;
 	igt_crtc_t *crtc;
 	bool alternate_sync_async;
+	uint32_t crtc_index_mask;
 	bool suspend_resume;
 	bool hang;
 	bool dpms;
@@ -288,10 +289,31 @@ static void require_overlay_flip_support(data_t *data)
 		      "Async flip for overlay planes not supported\n");
 }
 
+static uint32_t get_crtc_index_mask(data_t *data)
+{
+	uint32_t crtc_index_mask = 0;
+	igt_crtc_t *first_pipe_crtc = NULL;
+	igt_crtc_t *last_pipe_crtc = NULL;
+	igt_crtc_t *crtc;
+
+	for_each_crtc(&data->display, crtc) {
+		if (!first_pipe_crtc || crtc->hardware_pipe < first_pipe_crtc->hardware_pipe)
+			first_pipe_crtc = crtc;
+		if (!last_pipe_crtc || crtc->hardware_pipe > last_pipe_crtc->hardware_pipe)
+			last_pipe_crtc = crtc;
+
+		crtc_index_mask |= 1 << crtc->crtc_index;
+	}
+
+	return crtc_index_mask;
+}
+
 static void test_init(data_t *data)
 {
 	drmModeModeInfo *mode;
 
+	data->crtc_index_mask = get_crtc_index_mask(data);
+
 	igt_display_reset(&data->display);
 	igt_display_commit(&data->display);
 
@@ -892,6 +914,9 @@ static void run_test(data_t *data, void (*test)(data_t *))
 
 			test_init(data);
 
+			if (!(data->crtc_index_mask & 1 << crtc->crtc_index))
+				continue;
+
 			if (data->linear_modifier)
 				data->modifier = DRM_FORMAT_MOD_LINEAR;
 			else
-- 
2.45.2

