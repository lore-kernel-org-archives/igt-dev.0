Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F91606A329
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 09:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LsTapcKD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63FF911329E;
	Fri, 11 Dec 2026 09:33:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68FAE11329F
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 09:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796981567; x=1828517567;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=E2qs74/Qxs4cBuAxmvljEIvy/MCXpP/udaQ3jpxcg1E=;
 b=LsTapcKD2ah7VKl/Vhx/ArmMsEimSO40zRc/iUZFRgXQfrXq/oB/dupV
 ZNjrFXuJSeY9M9To2+mxjO6fF692zcYuNzecdyMblR2IlrvzsOnvUBk5O
 n2/f0UFw0/9uXSu/N26mTAUv9jLbtXbJFjYUOroik2gZXrmFqOjqHF2Y5
 OpvoRAdcAl3PT15uYYyWa9tR4HEYuTlRClprCgWw6lA4Xo916Xo+njJw9
 YtgWRS6/xMLqe9rWcPH87+yjyBNSOigWoVQi9UY5OLqbmocywzYYCfq2b
 YLB+K5QnQOUHgFWkV4ukWSs5+qH1GN8l+La9fL/VjAI94XJ394DaHCB3d Q==;
X-CSE-ConnectionGUID: umCF7JKgTkSdNRIGe3W85g==
X-CSE-MsgGUID: iIrE3TDcRqyp4jcR7uD/mQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5901186"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5901186"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:32:43 -0800
X-CSE-ConnectionGUID: pHgUNflwRlWM0oy7woa8Aw==
X-CSE-MsgGUID: oBKztRL6RaSA4UuKM7zEeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16032743"
Received: from hgirotra-desk.iind.intel.com ([10.190.216.57])
 by orviesa001.jf.intel.com with ESMTP; 11 Dec 2026 01:32:43 -0800
From: himanshu.girotra@intel.com
To: igt-dev@lists.freedesktop.org
Cc: francois.dugast@intel.com
Subject: [PATCH i-g-t] tests/intel/xe_exec_mix_modes: Initialize spin_arg
Date: Fri, 11 Dec 2026 15:02:41 +0530
Message-ID: <20261211093241.313177-1-himanshu.girotra@intel.com>
X-Mailer: git-send-email 2.53.0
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

From: Himanshu Girotra <himanshu.girotra@intel.com>

spin_arg is only assigned for the spinner-interrupted dma-fence case.
Otherwise stack garbage is passed to the nested run_job() as
dma_fence_job_spin, which then calls xe_spin_end() on it and crashes
with SIGSEGV in exec-simple-batch-store-dma-fence and
exec-spinner-interrupted-lr.

Fixes: a76192a56eb9 ("tests/intel/xe_exec_mix_modes: Remove absolute duration value")
Signed-off-by: Himanshu Girotra <himanshu.girotra@intel.com>
---
 tests/intel/xe_exec_mix_modes.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
index adef8ff2a..e1d649a6c 100644
--- a/tests/intel/xe_exec_mix_modes.c
+++ b/tests/intel/xe_exec_mix_modes.c
@@ -159,7 +159,7 @@ run_job(int fd, struct drm_xe_engine_class_instance *hwe,
 		igt_gettime(&tv);
 		for (int i = 0; i < NUM_INTERRUPTING_JOBS; i++)
 		{
-			struct xe_spin *spin_arg;
+			struct xe_spin *spin_arg = NULL;
 
 			if (job_type == SPINNER_INTERRUPTED &&
 			    engine_execution_mode == EXEC_MODE_DMA_FENCE &&
-- 
2.53.0

