Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8193606A33E
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QyTz/xPJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 89D1210E16D;
	Mon, 21 Dec 2026 12:56:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35EE410E900
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857729; x=1829393729;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=6kkEQGbM2qmH1p6rvEqRWr61wr8VRYqcW71A2oNG8O4=;
 b=QyTz/xPJ+Bu++CLr7cmqqYF7HN9xhqh5pgS1RVvVH9Dp1AzdxOPTlp4H
 tdH5+d2VdIgQdP9/tXGU/cxbMrlbfUqG6zkJP2rrCzNrqNmKxlNXVgjxy
 nr6Cwb61pvfIgenHvsqZAIpjOqgvgEm3csPhngOZAk90IfbOVccmM58N8
 PkoimCu5/TyOLz5ZciOhHQ/yQO0Bm5kDSql0FRQPeOpEO/Bj6Ci/CgDes
 WnVaPHkvNoYayfKcFyhTbHvnDV9wHvIcfxawEdoJzFktKkdnN8jJ5w9Fm
 BHdf5ez8nBN4iBV9xsP62DTsIjFlL7X7vHNWL7sXF90A0TSgxq+tQd2Zf w==;
X-CSE-ConnectionGUID: ku11iLqMQnWDcBZmz5LYtw==
X-CSE-MsgGUID: Ipkj0SteTE+qwsJ9KqZQEw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947221"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947221"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:28 -0800
X-CSE-ConnectionGUID: obycDzg6TIWJoseRMw8YtQ==
X-CSE-MsgGUID: XZ4+ESg2T82LBa5sbrt2rA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510224"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:26 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 0/7] lib/intel/genxml: Verify instruction lengths at
 emit time
Date: Mon, 21 Dec 2026 13:55:06 +0100
Message-ID: <20261221125514.3986729-1-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When IGT emits a command from the wrong generation (for example, a
10-dword Gen12.5 3DSTATE_DEPTH_BUFFER on Xe2, which expects 8 dwords),
the mistake can lead to silent GPU hangs or simulator crashes.

This series adds lightweight runtime instruction-length verification
generated directly from the genxml XML definitions, along with the
rendercopy, packer, and decoder fixes uncovered along the way:

- Patches 1-2 fix existing rendercopy packet-length and null depth/stencil
  programming issues on Gen12 and Gen12.5.
- Patches 3-4 fix a generated packer overrun on commands whose 64-bit
  field starts at the last dword, and fix decoder length masks,
  truncation bounds, and strict per-gen dispatch.
- Patches 5-6 generate a compact per-generation length table, verify
  fixed-length commands in igt_genxml_emit(), and add a scoped
  igt_genxml_emit_var() helper for variable-length commands.
- Patch 7 adds CPU-only genxml unit tests under lib/tests/igt_genxml.c.

Jan Maslak (7):
  lib/rendercopy: Fix stencil buffer and WM_HZ_OP packet lengths
  lib/rendercopy: Set SURFTYPE_NULL and D32_FLOAT on null depth buffer
  lib/intel/genxml: Prevent pack overrun past declared command length
  lib/intel/genxml: Fix decoder length handling and per-gen dispatch
  lib/intel/genxml: Add runtime instruction length verifier
  lib/intel/genxml: Verify instruction length on emit
  lib/tests: Add unit tests for genxml length verification

 lib/intel/genxml/gen_decode_header.py |  71 +++--
 lib/intel/genxml/gen_pack_header.py   |  38 ++-
 lib/intel/genxml/gen_verify_table.py  | 193 ++++++++++++
 lib/intel/genxml/igt_genxml.h         | 111 ++++++-
 lib/intel/genxml/igt_genxml_decode.h  |  76 ++---
 lib/intel/genxml/igt_genxml_defs.h    |  14 +-
 lib/intel/genxml/igt_genxml_verify.c  | 167 ++++++++++
 lib/intel/genxml/igt_genxml_verify.h  |  69 +++++
 lib/intel/genxml/util.py              |  16 +
 lib/meson.build                       |  38 ++-
 lib/rendercopy_gen9.c                 | 157 +++++-----
 lib/tests/igt_genxml.c                | 419 ++++++++++++++++++++++++++
 lib/tests/meson.build                 |   7 +-
 13 files changed, 1205 insertions(+), 171 deletions(-)
 create mode 100644 lib/intel/genxml/gen_verify_table.py
 create mode 100644 lib/intel/genxml/igt_genxml_verify.c
 create mode 100644 lib/intel/genxml/igt_genxml_verify.h
 create mode 100644 lib/tests/igt_genxml.c

-- 
2.43.0

