Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F324606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:13:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vip03LqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58AED10EC2A;
	Thu, 10 Dec 2026 14:13:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6EEE5112B2A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911941; x=1828447941;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=cnJeYgZkurmub/Z5AE1Vc+HIHYHJLfJq3oUvr5GXD6I=;
 b=Vip03LqKl/W+uyKQ9seooJ4aunaRv5JxCGc/cQtg8dVvKUhZnHkeQM36
 v4suBekUsNVGKjP8iKlz4wcTqTjv4T1xu6mDNA+BGtdmyDISL6q31p+RF
 gxfSXNCbdf700i0veZuALRM4ZlvA9+KY60LPmo4/OGn9k0uBGEZu2A4To
 xTedIA6K8+IlLf9akm0fBsK05/Mbh++/J/c4H5vL5v3vi+W9sbRBJ0LgE
 XJLfSoxgPNyIwabnVO3rysyEcuJpWh/f5ky7KPLTjduSN5+B2W+s4tPEb
 6ideKhVLpaRhs/hVXNhZPYhFW8DWKYXcVAuNJpMbs6EeSlrGB594g3UIr w==;
X-CSE-ConnectionGUID: ouoJO3hsS3es6HBnluhySg==
X-CSE-MsgGUID: EJIhL8DnTjG2AQ9Y24+tCA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803172"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803172"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:20 -0800
X-CSE-ConnectionGUID: TsvaPWgDTiC0pgk6Tz1Drw==
X-CSE-MsgGUID: X9EQ9oEiT76z6CUIndFDeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484721"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:18 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Subject: [PATCH v2 0/8] tests/intel/xe_exec_sip: introduce out-of-band
 exception tests
Date: Thu, 10 Dec 2026 15:10:18 +0100
Message-Id: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMuyGmsC/32OTQ6CMBCFr0K6tqatFNSV9zCEtGWQMVqaDhAM4
 e5S3Lv8Xt7fwggiArFrtrAIExL2fgN1yJjrjH8Ax2ZjpoQqpBIln6GGGVxNGOoZToEL3RqQhWx
 ybdkWCxFanPfKe/VjGu0T3JB6ksMaAm6j8a5L0hgoqR3S0MfP/mSSKf1ndJJccJXr9lyKi9AWb
 ugHeB1d/2bVuq5fTwpMxNgAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1980;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=pp/umFDbNLePYKqd3UXyXQEeEySQd34OrXpN2weGYSE=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLMpVrOv3+H6azxuVkUhWR7qr/aMIxz2ncUf
 KFas+58cNKJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzAAKCRAjYrKT3hD9
 15FyC/wJnhqmx0dvnOL9wm5oGA4ZDy6Okn17+4dT2a7MQmd7J0Mmi3TmLp86nnkaT4U16aFmnwr
 NqSIzhQfsqhuNwoJQ9EVr/JtS732WQHIxUoXVekF+X9uCWO1rEcWBMuRsDJ906gWNU9F9TrPKkg
 J5XPxSkxEvCd6FbhPS6r1LX2JOKba24mF51EXPCez4h53M3yS0nDREHSkS7e0wGWtAVm7giPy4Q
 Vco5YOI7HeFy2bPhd17WVg03WPb/Ujvu1RbvxdXAAc5ZZF6MV3oRA1FaYTNrJ2FNK2lgRxomXvZ
 WIQi2yRrfJ7S8LZSvDVgGLdVrq1KB+tCqPBMLgWQkjWVieAd6kuhT0yWPAiF3sIxVPaDDJ0Jt3C
 M3wPGhxCDDOM0RZd1ChtKzTnNuRa4RccJvArzJZExHtxTGSfOAD49BiTMtrm1Kp4SNlxoAw4GAz
 ecbhRnLNa3ntm5dq10nAEocKZGBIWqJSOXYDkOKI4dobCB2AftC6G1lBz0OW2JVJCvgnk=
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
Changes in v2:
- Switched to f1.0 in "lib/gpgpu_shader: remove explicit suppress breakpoint param" (Zbigniew)
- Added collected tags
- Link to v1: https://patch.msgid.link/20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com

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
base-commit: b39c76705c2fe4b225271a398fa98d0322d41794
change-id: 20261207-xe_exec_sip_xe3p-05fae161d45b

Best regards,
--  
Andrzej Hajda <andrzej.hajda@intel.com>

