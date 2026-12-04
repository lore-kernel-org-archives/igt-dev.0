Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2682606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 17:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HevgqUP5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0AEC1130BE;
	Fri,  4 Dec 2026 17:44:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E8127112EE1
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 17:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796406031; x=1827942031;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ldp3lXmNX0hGRe8Cn01egcbBue/nNjteug6+GQUlPNE=;
 b=HevgqUP5u0CVNA3E6c6w0kTBMNai1Pqi/aZkn/w/cprkeaPdU0SpcmJd
 5WaYuk0UUGJDQryCLsy5L4lEiZ45V+RvDYpruUL1l2wbXWUAlW1nzSlSp
 Pya74KKr/hvBek+Uz1z+PMLzWSTti7YQS3bj+Ys9gNd8Yw3W6QAmveOCB
 kf3NF9Ff62HgHqn8Madpd28l1i9chbQVjNWsPnc6NMh+Kl/mwYxgvh6RV
 J2ck3tTjZggd40NqbNUBzVKKsTXsZ8KIrJ11nSucLn5UbEVvE0kO5nZCe
 TabXVCEleRok6Em1TXF5IhDt4ZeQyWQtwD+aiiNjWSmNxi76YhX0SOTuT w==;
X-CSE-ConnectionGUID: +dek/vx7R4WCCBgSNdNIwg==
X-CSE-MsgGUID: zQwGvhQZSp2H/FBAffG24g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5405682"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5405682"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:31 -0800
X-CSE-ConnectionGUID: HB24WRJKTiKQANsXqf1hsw==
X-CSE-MsgGUID: s1YTOka9RhGtyhqhX2PsqA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14035417"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:40:29 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Karthik B S <karthik.b.s@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>,
 =?UTF-8?q?Juha-Pekka=20Heikkil=C3=A4?= <juhapekka.heikkila@gmail.com>,
 Jani Nikula <jani.nikula@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH i-g-t v11 3/9] tests/kms_async_flips: limit #pipes tested
 during suspend
Date: Fri,  4 Dec 2026 18:40:10 +0100
Message-ID: <20261204174016.1914923-4-michal.grzelak@linux.intel.com>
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

Test suspend on first and last pipe by default.

Alternatively test could be run on first and last CRTC; but due to pipe
reordering, this would result in using arbitrary pipes. Thus set first
and last pipe as the only available in suspend resume case.

v10->v11
- use bitmask instead of bools' array (Jani)

v7->v8
- use pipe mask (Jani)

v6->v7
- use hardware pipe instead of CRTC (J-P, Jani)

v5->v6
- describe how pipe reordering affects the test (Jani)

v3->v4
- use crtc instead of display->crtcs (Thasleem)
- use proper logic operator (Thasleem)

v2->v3
- add missing S-O-B

Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 tests/kms_async_flips.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/tests/kms_async_flips.c b/tests/kms_async_flips.c
index 3312c2188a..29f7b5dcbe 100644
--- a/tests/kms_async_flips.c
+++ b/tests/kms_async_flips.c
@@ -305,6 +305,10 @@ static uint32_t get_crtc_index_mask(data_t *data)
 		crtc_index_mask |= 1 << crtc->crtc_index;
 	}
 
+	if (data->suspend_resume && first_pipe_crtc)
+		crtc_index_mask = 1 << first_pipe_crtc->crtc_index |
+				  1 << last_pipe_crtc->crtc_index;
+
 	return crtc_index_mask;
 }
 
@@ -1222,8 +1226,8 @@ int igt_main()
 
 	igt_describe("Verify the async flip functionality after suspend and resume cycle");
 	igt_subtest_with_dynamic("async-flip-suspend-resume") {
-		test_init_ops(&data);
 		data.suspend_resume = true;
+		test_init_ops(&data);
 		run_test(&data, test_async_flip);
 		data.suspend_resume = false;
 	}
-- 
2.45.2

