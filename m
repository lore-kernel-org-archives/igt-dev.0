Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 516C9606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 04:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UDv9HMQ4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05A0810E5D7;
	Tue, 15 Dec 2026 04:32:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ACF2110E5D7
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 04:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797309064; x=1828845064;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=On9wpDzne0Agt33hOP6pgkcUPIl/qVd3/7PshfJqeoA=;
 b=UDv9HMQ4QfK2kDsiuycpfBm9MpFaTZwEe89pKsdCCKAy6KzhWlEwG40Q
 iqBwKiE7rtURTBjDtmiDaLCb9xmTZBEOgsbd/SvglYO/Hg3qoaGnlKL2d
 XJu7wiXsRoWxnsBG6WjRj5O5+o3OUdavPui0d2ITY9jQY/gu8nlCfzGXs
 fYYHDFSfVhobGUIo9hkcsYF70DWn0X6Nw4YbCDpY/1JO2DTXLmsvClEq7
 3P0J1NrI/cNCwyhs+2ZZmSik1Y5MDhEozhjF03OkxDuv0jGGUiIcbmIuU
 r0l41XNRJkS6cQaoUhCvf+2vcnVPDkSo+EmiE5Goow2C0+eP6yj9PTDiE g==;
X-CSE-ConnectionGUID: Pb7WiMIgSsGuv8FNm1Xnlw==
X-CSE-MsgGUID: t9W9nrecR4uRyxAH5fUs1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6371656"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6371656"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:31:04 -0800
X-CSE-ConnectionGUID: CRaBHY06T5SSX7c3kXZkbA==
X-CSE-MsgGUID: P4/QQYw/QUyzbybGHs+d3w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="17053233"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.244.51])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:31:03 -0800
From: Pawel Sikora <pawel.sikora@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t v1 0/1] docs: migrate from MkDocs to Zensical
Date: Tue, 15 Dec 2026 05:30:48 +0100
Message-ID: <20261215043054.363429-1-pawel.sikora@intel.com>
X-Mailer: git-send-email 2.51.0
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Following the announcement of the end of life of Material for MkDocs, 
I would like to propose migrating the IGT documentation infrastructure to Zensical.

As Zensical does not currently support the existing MkDocs plugin API, 
I have refactored Cdoc into a standalone documentation generation engine, 
independent of the underlying static site generator.
Link: https://github.com/pawelsikora/mkdocs-cdoc/tree/zensical

The new approach preserves C/C++ API documentation generation, 
IGT test categorization, cross-referencing and automatic navigation generation 
while maintaining backward compatibility with MkDocs.

This transition reduces our dependency on a specific documentation 
framework and provides a foundation for future improvements.

How to build:

$ cdoc generate     --config zensical.toml     --cdoc-config cdoc.toml     --output .build/igt-docs     2>&1 | tee cdoc-build.log
$ zensical build -f .build/igt-docs/zensical.toml

Open .build/igt-docs/site/index.html in your browser or optionally run
web server using Zensical:
$ zensical serve -f .build/igt-docs/zensical.toml 

Feedback and suggestions are welcome.

Kind regards,
Pawel Sikora

Pawel Sikora (1):
  docs: move from MkDocs to Zensical

 .gitlab-ci.yml             |  11 +-
 cdoc.toml                  |  42 ++++++++
 docs/lib-intro.md          |  23 ++++
 docs/requirements-docs.txt |   6 +-
 mkdocs.yml                 | 178 -------------------------------
 zensical.toml              | 209 +++++++++++++++++++++++++++++++++++++
 6 files changed, 283 insertions(+), 186 deletions(-)
 create mode 100644 cdoc.toml
 create mode 100644 docs/lib-intro.md
 delete mode 100644 mkdocs.yml
 create mode 100644 zensical.toml

-- 
2.51.0

