Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED01606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 14:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GnZ2ljy2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 017AB10FACF;
	Tue,  8 Dec 2026 14:35:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5B8710E656
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 14:34:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796740447; x=1828276447;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=KlpUGJA0dKV+25UfNmdW8XY3Z/hnnUfcMgcy17OA5uY=;
 b=GnZ2ljy21njfhfA0f8NGIm0U8+toKeSeE+YOCvBkNwgO02DxSuQJEwWU
 uR35YCgbF84MG8rwMg7UhkVFKGKW3NiXgNDJTwHqrZpK2s9ztJAYBTRuz
 VDe26XUbMbRTT3M3Bf2rugRClb9XNv/IAzNZEciYvnf6bmeaEh49uG6dR
 Hez2yY02qgE4GLdao8Fm4yQSqQX6G3USnkV3bTDnsV+orVuJCjfUZZtL/
 tvG/AB2AdvAgPcz2K2Ok6RQCQd5duoAAUrxs3E0mxUHZzDUfwpA+QWT2J
 04X8VqMyVato2nly4VrD0emCQxO0goVtxWW615h6rnQ9WssBVpXd5I1Wn A==;
X-CSE-ConnectionGUID: aUe134kNSV2hMZYw3gBsrg==
X-CSE-MsgGUID: U8rv7DsXT1edmN/jc/0TBA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5691839"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5691839"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:34:07 -0800
X-CSE-ConnectionGUID: 0wAB4jJIQG25g8u67286Sw==
X-CSE-MsgGUID: Ryjxwu3PR+iMs2S076ckKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15206305"
Received: from dut2116bmgfrd.iind.intel.com ([10.223.34.13])
 by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 06:34:07 -0800
From: nishit.sharma@intel.com
To: igt-dev@lists.freedesktop.org,
	tejas.upadhyay@intel.com
Cc: kamil.konieczny@linux.intel.com
Subject: [PATCH v1 0/2] Add targeted L2 correctable error tests
Date: Tue,  8 Dec 2026 14:34:03 +0000
Message-ID: <20261208143405.520269-1-nishit.sharma@intel.com>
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nishit Sharma <nishit.sharma@intel.com>

Add targeted L2 bank single-bit ECC injection coverage for compute
workloads using VRAM- and SRAM-backed buffers.

Verify that each injected correctable error increments the error counter,
the victim workload completes with intact data, and its execution queue
remains unbanned.

The first patch adds VRAM coverage; the second adds SRAM coverage.

Nishit Sharma (2):
  tests/intel/xe_err_injection: Add L2 correctable injection for VRAM
  tests/intel/xe_err_injection: Add L2 correctable injection coverage
    for SRAM

 tests/intel/xe_err_injection.c | 339 +++++++++++++++++++++++++++++++++
 1 file changed, 339 insertions(+)

-- 
2.43.0

