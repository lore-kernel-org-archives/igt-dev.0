Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8420A606B034
	for <igt-dev@archiver.kernel.org>; Tue, 29 Dec 2026 16:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QMchCtEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3482310F7DB;
	Tue, 29 Dec 2026 16:20:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6257510F7DB
 for <igt-dev@lists.freedesktop.org>; Tue, 29 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798561166; x=1830097166;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oZ3ex6UPM8KOOYZOkivCuYSkYZHPizOOmH0kXvCF0Ys=;
 b=QMchCtEG+KIgHeMVtcAYFymInp+iIXBXu4wQbpQITQtQpvTVRy2FXJwX
 U4DCvFNzrqlSblLVUBUPRDeA+JiFt37pwA7ELLkABT1tDjca1XRhXLq+C
 YjTboZrDgNpEM68tw4HUfF2Ya6paN8uUoFseI+c7ge2cAxfntHuTEl3nc
 wr7FHWTz7DG8boYT9yWPoJG7QgdGg+QW+7HC57aIP6RgRugqY6n/Qg9+d
 1TcsHNK4zD0dCnXaNMqrUShY9e3lGT+nxgqcrmP6gNkBMQBpCbqUHdeD+
 ATkL/tqwRdKrehZvR3UaXax0WcSlq8xzAdHl0O0a1nc4RpUWUWUWOTAmb A==;
X-CSE-ConnectionGUID: MO3HS/ryRzici2YE9nutdg==
X-CSE-MsgGUID: /7Lhel42SzmCagt76XKJ5g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407903"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7407903"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:26 -0800
X-CSE-ConnectionGUID: lEmE2z/ZQP+f4pYiQOwSSA==
X-CSE-MsgGUID: Z+++D9dYRE+A0Pt0g7elKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="22226756"
Received: from mbernato-desk2.igk.intel.com (HELO localhost) ([172.28.180.49])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 08:19:25 -0800
From: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Adam Miszczak <adam.miszczak@linux.intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
Subject: [PATCH i-g-t v2 0/9] tests/intel/xe_sriov_vgpu_profiles: Add tests
 for VGPU profiles
Date: Tue, 29 Dec 2026 17:19:10 +0100
Message-ID: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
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
X-Spam-Status: No, score=-13.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
 1: lib/igt_sysfs_choice: enlarge the limits, so the provisioning modes
    list fits the maximum of 64 profiles
 2: lib/xe/xe_sriov_vgpu_blob: builder of the profiles blob, including
    intentionally malformed blobs for negative tests
 3: lib/xe/xe_sriov_vgpu_profiles: debugfs helpers (import, info, modes)
 4-8: tests: import and invalid blobs/limits, provisioning, profile
    selection and lifecycle, selection failures
 9: tests: cache the valid profile sizes, to shorten the runtime (optional,
    nothing depends on it)

v2 (addressing the review from Piotr):
  - 2/9: generic omit mask in the profile definition replaces the OMIT_*
    flaws, so any KLV can be dropped; name and description can be
    encoded without the NUL; add_dwords() is safe for zero length
  - 3/9: raw import open/write/close helpers
  - 4/9: new import-multiple-writes and import-shared-file;
    optional-fields omits all optional KLVs; fixture requires the auto
    mode, dropped the redundant restore_auto_provisioning call
  - 5/9: name/description limit cases now reach the intended checks
    (-ENOTNAM, -EILSEQ, -E2BIG); missing-* for all required KLVs;
    failing second write() after valid data
  - 6/9: VRAM from the smallest per-tile quota (multi-tile); PF priority
    set to high; doorbells always checked; VF EQ/PT/priority checked
    after release; new VF probe test (normal scope)
  - 7/9: import opened before the profile was selected; selecting the
    same profile again; manual provisioning released on select; custom
    mode selected while a profile is active
  - 8/9: not fitting allocation; failing profile over an active one;
    lockdown test closes the file before asserting, expects -EPERM
  - 9/9: comment about the restore_defaults() side effect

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
 lib/xe/xe_sriov_vgpu_blob.c          |  240 ++++
 lib/xe/xe_sriov_vgpu_blob.h          |  187 +++
 lib/xe/xe_sriov_vgpu_profiles.c      |  342 +++++
 lib/xe/xe_sriov_vgpu_profiles.h      |   41 +
 tests/intel/xe_sriov_vgpu_profiles.c | 1885 ++++++++++++++++++++++++++
 tests/meson.build                    |    1 +
 9 files changed, 2704 insertions(+), 5 deletions(-)
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.c
 create mode 100644 lib/xe/xe_sriov_vgpu_blob.h
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
 create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h
 create mode 100644 tests/intel/xe_sriov_vgpu_profiles.c

-- 
2.53.0

