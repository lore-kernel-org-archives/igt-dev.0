Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D83606A336
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 05:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XOITNSb/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B5FC10E2DF;
	Tue, 22 Dec 2026 05:39:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5923610E2DF
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 05:38:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917915; x=1829453915;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=BTPeHZ5Ydmz7LxkV+taOBeN36t2gwO9Kld6RQA3rig8=;
 b=XOITNSb/dgYt8p1iXHOiRJeOgV8STy0ikQ2+fyCj4wDrhGhWR/I2rHOw
 ZrpYTdmO3wHtHdm0ySvpEwsgGwhIeathYlCKWBlW/gbNCczWroRyj/CUI
 9D/Jtxy8JdgLuz/J4jdrHINICuXuzn2lnK60l95s6yFmIC/v8siNIue2n
 6fShIKLLM2efVm7THfwRJpKUZH7DkEmSVejfq3D515fS7qqnORDNE7pKS
 P+/jdOvS2QW7jmuLi8DJvz1+xNJ/rWIa8FMKxTLMQyF66aj9viGfACuWG
 stCHeX7mJ3iROXmVnakEco5Wna351JylmP/FlovECEYVkJe141eBm3CyP w==;
X-CSE-ConnectionGUID: M+Ow6chyTXKSP7UzjpcW3g==
X-CSE-MsgGUID: Cs6iyKLXQFOGcuHfaZpkvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6917154"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6917154"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:35 -0800
X-CSE-ConnectionGUID: 0eVhemG5SQiJWTdbHvUDIA==
X-CSE-MsgGUID: JmtnBStZQ/eZz5Ia0rfD/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16720597"
Received: from linux-panther-lake-client-platform.iind.intel.com (HELO
 jeevan-X299-AORUS-Gaming-3-Pro.iind.intel.com) ([10.190.238.87])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:38:33 -0800
From: Jeevan B <jeevan.b@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com, karthik.b.s@intel.com, Jeevan B <jeevan.b@intel.com>
Subject: [PATCH 0/7] Add intel_display module support
Date: Tue, 22 Dec 2026 11:07:40 +0530
Message-ID: <20261222053751.1970193-1-jeevan.b@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Intel display support is moving out of i915 and xe into a separate
intel_display kernel module that both drivers depend on [1]. The display
module parameters (disable_display, enable_fbc, enable_psr, ...) then
belong to intel_display. A driver only warns about an unknown option, so
tests passing e.g. disable_display=1 to i915 or xe silently run with
display enabled. This series makes IGT handle that.

[1] https://patchwork.freedesktop.org/series/180420/

Signed-off-by: Jeevan B <jeevan.b@intel.com>

Jeevan B (7):
  lib/igt_sysfs: Don't bind fbcon without a framebuffer
  lib/igt_params: Fall back to intel_display module parameters
  lib/igt_kmod: Handle Intel display as a separate kernel module
  lib/igt_kmod: Pass display options of Intel kselftests to
    intel_display
  tests/intel/kms_display_module: Add tests for the intel_display module
  tests/intel/i915_module_load: Add intel_display module subtests
  tests/intel/xe_module_load: Add intel_display module subtests

 lib/igt_kmod.c                   | 457 ++++++++++++++++++++++-
 lib/igt_kmod.h                   |  12 +
 lib/igt_params.c                 |  83 ++++-
 lib/igt_params.h                 |   1 +
 lib/igt_sysfs.c                  |  28 ++
 tests/intel/i915_module_load.c   | 114 ++++++
 tests/intel/kms_display_module.c | 613 +++++++++++++++++++++++++++++++
 tests/intel/xe_module_load.c     | 106 ++++++
 tests/meson.build                |   1 +
 9 files changed, 1399 insertions(+), 16 deletions(-)
 create mode 100644 tests/intel/kms_display_module.c

-- 
2.43.0

