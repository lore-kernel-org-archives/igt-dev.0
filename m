Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7C30606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:28:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lTvBT7Sb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98284112FDF;
	Thu, 10 Dec 2026 23:28:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3123610E070
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944749; x=1828480749;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=ATHy05x0pGC4TbcoOH+ecfcxXM62j+fFIGylmw4mDjs=;
 b=lTvBT7SbCwVmke4SiYnKGVmflBXBJEvskU9C6XSZAbXIvg/EpyhQ9qlC
 6oYR8xsH6VU2ivtUzQoQ3Ng8QKLb4gtg6YpqIuZnLVt/ayF0xs7xsh0Jl
 /1o9Tzu7rGmC6tusTCt7dz9C/Y0A17IyF5aB4Yd5jjTxe3KEWyu7HJvBG
 egM8p/dWV6ZISIhMSCCgQoXAAjJNU94v6vfIg9LtlUiN1gLNR3UrtByCZ
 pLBkIe8RE8VJdDRAXazKuZX9dNaHRbARvJKvHv2mynjmMGPbHqqZboGxj
 N/ALkeN0rF0eFxoARNVK+oPXeYEx669tkZE8Q0sqf4FQQra622AGRURyM w==;
X-CSE-ConnectionGUID: huhZxt4GSKGrijOwSA6k0Q==
X-CSE-MsgGUID: kPE2uyHPSViO+SOS7k6b3w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981354"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981354"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: J1iuuOo7TWGs1bI2TmdVug==
X-CSE-MsgGUID: A7ZsT0vDSaOAUw9B4t9jDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671917"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 0/8] Test unbinding PCI device while OA stream is open
Date: Thu, 10 Dec 2026 15:18:56 -0800
Message-ID: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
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

Unbinding PCI device with an open OA stream FD crashed the system with a NPD.
Test the kernel fix for quiescing OA on device removal.

v2:
- Assert expected values (Shekhar)

v3:
- Include review comments from v2.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Umesh Nerlige Ramappa (8):
  tests/intel/xe_oa: Move device setup and teardown into helpers
  tests/intel/xe_oa: Add unbind/rebind test with an open OA stream
  tests/intel/xe_oa: Check that a removed device can't open OA streams
  tests/intel/xe_oa: Check OA buffer mmaps across unbind
  tests/intel/xe_oa: Check vm_ops->access on OA buffer mmaps across
    unbind
  tests/intel/xe_oa: Check that blocked OA stream waiters are woken up
    on unbind
  tests/intel/xe_oa: Add an exec queue variant to the unbind/rebind test
  tests/intel/xe_oa: Add an all OA units variant to the unbind/rebind
    test

 tests/intel/xe_oa.c | 585 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 555 insertions(+), 30 deletions(-)

-- 
2.55.0

