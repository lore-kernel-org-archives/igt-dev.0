Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF31606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 30 Nov 2026 23:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XQigX6Hu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABC7010E295;
	Mon, 30 Nov 2026 23:26:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6BA110E6B0
 for <igt-dev@lists.freedesktop.org>; Mon, 30 Nov 2026 23:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796081143; x=1827617143;
 h=from:to:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=DVMrSa9oZVIJsgoWcZ0MrNXQAeMehKpXo2MlAXhi57A=;
 b=XQigX6HuR6kKOPL3HI23OFWMKJimCRWNGde7TuZmNksSNhnAhiQKTOAh
 FZpnb2KsHwP6w86DXwNegWcUVaX0QiR0fJwfhoasUw5VnBBoRKve/mAYW
 8bta/3b145XlFeX8+84BYWReYuCa6tJFvEuvfHkCwNWD/v50punTOwI6s
 +XZuoUIji2CKc6/fQJ0IHwU49AOAtWaAo3TxvJKUUDQVKlPO5xs+fZq+P
 hjdDYt5RxvlMra1xY5hgBg6KtNo0Hife8eV319mdpZslMm41mB+xdSm8T
 LvYSHxq308YYW3gkqbTmEx4XYNiNm2hpl/P4Frc6jcNfmVcMcxgwVQdfo A==;
X-CSE-ConnectionGUID: 3Ll5Vq0ZRF2UBW25jDdYRA==
X-CSE-MsgGUID: y0b7ttrNRDCr6zuKV0UWjw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4953507"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208,146";a="4953507"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:25:43 -0800
X-CSE-ConnectionGUID: 4+bzGxPDTqufdxBP7ky//Q==
X-CSE-MsgGUID: Ee+95B7tRC2uAUjgY6LyjQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208,146";a="12863223"
Received: from mjruhl-vm.amr.corp.intel.com ([10.11.186.166])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 15:25:43 -0800
From: "Michael J. Ruhl" <michael.j.ruhl@intel.com>
To: rodrigo.vivi@intel.com, igt-dev@lists.freedesktop.org,
 frank.scarbrough@intel.com, david.e.box@linux.intel.com
Subject: [PATCH i-g-t v3 0/2] Support PMT for BMG and CRI devices
Date: Mon, 30 Nov 2026 15:25:31 -0800
Message-ID: <20261130232532.1921503-4-michael.j.ruhl@intel.com>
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

BMG and CRI devices have PMT functionality.

Provide tests to exercise that functionality.

--
v2:
  - moved data file check to first patch
  - moved crashlog trigger compile to first patch

v3:
  - use environment variable to control trigger tests

Michael J. Ruhl (2):
  test/intel/xe_pmt: Add testing for BMG PMT features
  test/intel/xe_pmt: Support CRI PMT

 tests/intel/xe_pmt.c | 651 +++++++++++++++++++++++++++++++++++++++++++
 tests/meson.build    |   1 +
 2 files changed, 652 insertions(+)
 create mode 100644 tests/intel/xe_pmt.c

-- 
2.43.0

