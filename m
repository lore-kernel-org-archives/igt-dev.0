Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85895606A333
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:47:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KjWCCwZc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 406A910E5BB;
	Mon,  7 Dec 2026 16:47:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44F9810F4B5
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796661995; x=1828197995;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=qx9t5n99CadwOKX5VjQoSHcOqmyqjGuvgZaJEPrJ2pk=;
 b=KjWCCwZcSLmHxmrewX/fB1RbxaILaMRkb9IKN0+eiWs6NXsDUldZNE16
 fuP1Y68bJ8UyqoH90lf8tqme4GYPp/T2DuOKaD77WG1yGSzFJmydVKlvZ
 9JXWuCzI9lSOsVjTXrMsWCwFjBaw4FZbGF3AAmkrp92DUHvHPPRGZ8IZn
 jNcPQv3oMG6KzHwPIwAO83cztniB+aEHhxM8T2SDOjB0xv3/WPfxBPB8a
 mtB5+lqaIh/JLITMpNdRHkuIdNpyfS+ne3K0U/ubxUhdhzPKR9lP8DAQh
 ONmkaSALchAm1KC8od4A0Yv2OAlhjpQsSClFpvyYaqY2wbLrfS3gZbz26 g==;
X-CSE-ConnectionGUID: BIExFvUKSZWkDtRhjwFOMg==
X-CSE-MsgGUID: EP8zT3SaSiWRda6L7XOTEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598150"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598150"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:35 -0800
X-CSE-ConnectionGUID: wQYal7CTSNaIPI+B2kV2wA==
X-CSE-MsgGUID: viT3t5ABTdaxxZX04HNuLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208259"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:33 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Subject: [PATCH 0/8] tests/intel/xe_exec_sip: introduce out-of-band
 exception tests
Date: Mon, 07 Dec 2026 17:44:31 +0100
Message-Id: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHDiFmsC/yWMQQrCMBREr1L+2kBSbQWvIhKSdGq/ixjyWwmU3
 t1El2+Y93YSZIbQrdsp48PC71jBnDoKi4tPKJ4qU6/70fT6qgosCoIVTrbgnJQeZgczmukyeKp
 aypi5/JL3x59l8y+EtXXawzuB8tnFsLRpS0LH8QWYwAqwigAAAA==
X-Change-ID: 20261207-xe_exec_sip_xe3p-05fae161d45b
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Dominik Grzegorzek <dominik.grzegorzek@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1743;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=UAy1h7mqgiLPXfEeQAtv2TkoiRmHiw3U/9GTIFKLtDk=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJxRN8f3L/G7NOiKcg117rwYLVX8X17epZ2V
 Mg9Zb7A5KSJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbicQAKCRAjYrKT3hD9
 13giDACAhE1FysW4CcENsdglTCQk7s0Qw/Y0fKVXyuzx+7h70wgmuOqY8q3kMg4sQbANsqvoaQ8
 cNsP1T0RwW6qU2+Njtc17W55pCxWlMbTfXxM2OFJa+7aojyrWl0U6TfI8qF859AHHOZ1UWpyLRQ
 gWL1xINUniY/2EUsSrEpKXAwVbrpt4ONGghRCF6n2ngQvpf6nE0Vcr4sYMmFaW/phvwMwFabDVm
 515tco91QazjSOO7sIkkpyhHtyKWekWp+hiQoKNUoLkD3M+iljjtcuBu74j/wLTTMar9xS/wKrl
 ilAs8sbwCFJRK3XJWgkZaiurg1ZZIbLHjsCimyE+KX8EdbbWwGN/fHxqaNu0vVvHaK6jHqrshHO
 gMcm8Zil6h2NN4/4k9T9Zs8at6pdvYfn+AldlW/TiJC0NMMypsyT5duioq2o07+q6/MSGyTM7zO
 g7vK/OCZhVtpufiPqvE7aChwOuoQbPz5eKhnJajJRxhKIn7gb0EhhuYEC0BP5jrF050PA=
X-Developer-Key: i=andrzej.hajda@intel.com; a=openpgp;
 fpr=FCA8443134DDBF5DE17F034D2362B293DE10FDD7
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

With xe3p platform we can detect out-of-band registry access.
The patchset contains also few library changes, some of them are required
by the test some are just cleaning patches.
See details in patch descriptions.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
Andrzej Hajda (7):
      scripts/generate_iga64_codes: add custom IGA64 flags support
      lib/gpgpu_shader: calculate maximum number of concurrent threads
      lib/gpgpu_shader: replace igt_require with igt_assert in emit_iga64_code
      lib/gpgpu_shader: remove explicit suppress breakpoint param
      tests/intel/xe_exec_sip: simplify illegal assembly
      tests/intel/xe_exec_sip: add out-of-band exception tests
      tests/intel/xe_exec_sip: refactor code for future tests

Dominik Grzegorzek (1):
      lib/gpgpu_shader: allow to set exceptions per context

 lib/gpgpu_fill.c                            |   4 +-
 lib/gpgpu_shader.c                          |  34 +++----
 lib/gpgpu_shader.c.gen.iga64_codes.c        |  48 +++++-----
 lib/gpgpu_shader.h                          |   4 +-
 lib/gpu_cmds.c                              |   4 +-
 lib/gpu_cmds.h                              |   2 +-
 lib/meson.build                             |   2 +-
 scripts/generate_iga64_codes                |   3 +-
 tests/intel/xe_cw_post_sync.c               |   4 +-
 tests/intel/xe_exec_sip.c                   | 133 ++++++++++++++++++++++------
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c |  30 +++++++
 11 files changed, 188 insertions(+), 80 deletions(-)
---
base-commit: c329f54d35b8824e14f5a5f6ae51df751c47c667
change-id: 20261207-xe_exec_sip_xe3p-05fae161d45b

Best regards,
--  
Andrzej Hajda <andrzej.hajda@intel.com>

