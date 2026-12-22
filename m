Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B66A606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 10:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gpmnRO4H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D31010E3AE;
	Tue, 22 Dec 2026 10:55:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1AEFE10E3AE
 for <igt-dev@lists.freedesktop.org>; Tue, 22 Dec 2026 10:54:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797936880; x=1829472880;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=OwD20sKfZ1cw6k6x7GAWOR/8tY/sul81zWeQLYKQO9U=;
 b=gpmnRO4HK3NtgFy9MAC1Bl82D7J8qqouYANkusPEzPDD3YSIT1txXMgF
 WijTI6rMmtH6qJZwxVMHU9ZNcXGBNXTivZG53qlWnhHliP4pC+j9K6SRU
 mRlCfw4V1o1H4Ave7+3MHlMQdjOZeaRBgL2HKxx/L+fI8NFDZqYUfbFBI
 Hh3IV13m0mGl7eqixrz2RcmHA/3IQ7EKkB8kE7AY0dMeGJuSMd+5ujEJ5
 8/tlZec6LsvCUJSmkvTtt3OaIeDdlxhXimRt3H/DwMSytaZY4wBo94vwB
 Vk6Pn1U/gJ33Kpzatfti9KhdFvxtFI/sGUiglJgNXALL/0q4uMpZMOg1L g==;
X-CSE-ConnectionGUID: yYhlHzHeSR+qmLcPgLJpCA==
X-CSE-MsgGUID: u3slkxOJRhWQIVDwpalLAw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6642734"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6642734"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:39 -0800
X-CSE-ConnectionGUID: pyhZrNAaTAKTWdqnSXUfng==
X-CSE-MsgGUID: NZtwHKGqTM+mOvJucQNj3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="15851824"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:54:39 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t 0/9] tests/intel/xe_sriov_vgpu_profiles: Add tests for
 VGPU profiles
Date: Tue, 22 Dec 2026 11:54:25 +0100
Message-ID: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds tests for the SR-IOV VGPU profiles feature of the Xe PF
driver: profiles imported as a binary blob (sriov/profiles_import), and
selected as a provisioning mode (sriov/provisioning_mode) to enable VFs
provisioned as defined by the profile.

Patches:
 1: lib/igt_sysfs_choice: enlarge the limits, so the provisioning modes list
    fits the maximum of 64 profiles
 2: lib/xe/xe_sriov_vgpu_blob: builder of the profiles blob, including
    intentionally malformed blobs for negative tests
 3: lib/xe/xe_sriov_vgpu_profiles: debugfs helpers (import, info, modes)
 4-8: tests: import and invalid blobs/limits, provisioning, profile selection
    and lifecycle, selection failures
 9: tests: cache the valid profile sizes, to shorten the runtime (optional,
    nothing depends on it)

Marcin Bernatowicz (9):
  lib/igt_sysfs_choice: Increase limits to fit many VGPU profiles
  lib/xe/xe_sriov_vgpu_blob: Add VGPU profiles blob builder
  lib/xe/xe_sriov_vgpu_profiles: Add PF VGPU profiles debugfs helpers
  tests/intel/xe_sriov_vgpu_profiles: Add VGPU profiles import tests
  tests/intel/xe_sriov_vgpu_profiles: Add invalid blobs and limits tests
  tests/intel/xe_sriov_vgpu_profiles: Add VGPU profile provisioning test
  tests/intel/xe_sriov_vgpu_profiles: Add profile selection and
    lifecycle tests
  tests/intel/xe_sriov_vgpu_profiles: Add profile selection failure
    tests
  tests/intel/xe_sriov_vgpu_profiles: Cache valid profile sizes

 lib/igt_sysfs_choice.c               |    3 -
 lib/igt_sysfs_choice.h               |    8 +-
 lib/meson.build                      |    2 +
 lib/xe/xe_sriov_vgpu_blob.c          |  227 ++++
 lib/xe/xe_sriov_vgpu_blob.h          |  151 +++
 lib/xe/xe_sriov_vgpu_profiles.c      |  289 ++++++
 lib/xe/xe_sriov_vgpu_profiles.h      |   38 +
 tests/intel/xe_sriov_vgpu_profiles.c | 1442 ++++++++++++++++++++++++++
 tests/meson.build                    |    1 +
 9 files changed, 2156 insertions(+), 5 deletions(-)
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.c
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.h
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h
 create mode 100644 tests/intel/xe_sriov_vgpu_profiles.c

-- 
2.53.0

