Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FEDA606A33B
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHrVp8GK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BA5B113435;
	Fri, 11 Dec 2026 14:35:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 718401133C2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:33:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999639; x=1828535639;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=QWAJ1Q11UOFhi22wfmXd0Z/TsITxRluOlvPSiL7g3LU=;
 b=aHrVp8GKLg0C4AA6J1G+Jm4JFI/qNyHpfUo1K3L5XvRIIC+4F9BELE7S
 BoKTrelIImGQgELjf1zg/W4VMMRJ+gOPxyAm2x5HvDJ4R7h+kav0chEBs
 5VVIEe+gs/FLvGTDwHS53AzkYijM5zb8EujSLYk5k1+ClaEcak5UQlKQV
 1vQb/Zj93dJG2hU3PJFJmZJ14qg+FyJuGMa+M30HmrmvRDxFsMrInUMiA
 NI3ITqWxpSp8bF7bHnaws51kl7hIAG8n62SEwGZ3CPm6md1uQ/jY+vazD
 SvgrgPi5PXGpPBVvN2c3SNs41sFOeZ6L8JNx7bF7d5eGMzyHZ3d7yQTk5 g==;
X-CSE-ConnectionGUID: 3lMHH+2wSoGTkWNNgxLeGg==
X-CSE-MsgGUID: LhkiAW7gSguiB2iir6oDVg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899672"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899672"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:20 -0800
X-CSE-ConnectionGUID: LArxFtbdS7CLbr8vTBHdVw==
X-CSE-MsgGUID: AuYuHqOyRW+XSYhM72e9vw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379470"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:17 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Subject: [PATCH 00/16] lib/gpgpu: Core library fixes and improvements
Date: Fri, 11 Dec 2026 15:30:52 +0100
Message-Id: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIABwJHGsC/yWM2wrCMAyGX2Xk2oKpMA+vIjKSLrqI1NJsMhh79
 7Xu8vsP3wImWcXg1iyQ5aem31gADw2EgeJLnPaFwR99ix7RzXJK3Ue522tz/nJGYuEr9QLllrI
 8df4r74+dbeK3hLF66oLJxHGmGIYaTclgXTdtDIgtigAAAA==
X-Change-ID: 20261211-xe3p_lib_changes-2871abeb9ade
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Maciej Patelczyk <maciej.patelczyk@intel.com>, 
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>, 
 Sai Gowtham Ch <sai.gowtham.ch@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>, 
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=2676;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=uPjh8neF1PM9vHMY4KeVkGCIQItMARhuCVoGUFX5s7w=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAkwgDz9kSspr8u1L8GhzzqUsRdZQ39dmh/uG
 9ebxOA/O+SJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJMAAKCRAjYrKT3hD9
 14pVC/4nTExU6SKz7dG2XiTEtBxffVAy8wYITuPns9f00bb7zQSKvPnOmYZipYKbIfVyUWq8hwW
 HzUv0qGqrY0Gaq1Fpsbhk9KEC1GzrguENLKEBxsqANNEacJX++pWT3y7MfUyToDkqEpcGVDV9Tj
 QrWhnqKmIrBKJGagW6wGiAcJvKw/K+9IH1r6BqQFOicotpz5aVHPvNzPSVCKNIQN0S9L0VzLfyX
 Wff3blBzcF6YkLdBo8XXmzMk9TrhlKo51F7eK+FFozDEDqrbd0u/gksJ9pHrDIK7jSWOTbUvphL
 Ph4Ek5ErDUyP+dynk/XQqAMqXulagtaXzqD3NQ5HCzbtiQagvg/IX/nmDsw8mHuORCpvqt6eIjx
 6KuJ2IJ+OYOazbRO2BDWlh0SKLWTatnj18n5S+JTXlwKaJciRu1orpC9PJs7kbmtMSmDj8CV/h+
 JbB1veCYGeAFtlfGzd0/fqlkuGLht4F2pSF9Tx5lUCJquW9hunjmwt6j1ZWAzW6yCFQ0s=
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

The patchset contains multiple library fixes and improvements in context
of Intel GPGPU. It contains also refactoring code allowing to
better handle future platforms in a generic way.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
Andrzej Hajda (9):
      lib/gpgpu_shader: remove VRT dependency in EOT shader
      lib/gpu_cmds: pass shader to xe*_fill_interface_descriptor
      lib/gpu_cmds: pass shader to xehp_emit_state_compute_mode
      lib/gpu_cmds: allow configure SLM and GRF settings per test in generic way
      lib/iga64_macros: fix caching policy for load/store on xe2 platforms
      lib/iga64_macros: provide non-regioning version of payload macros
      lib/iga64_macros: use stateless A64 addressing for xe-xe3 sends
      lib/gpgpu_shader: add platform agnostic shader exception config
      lib/gpgpu_shader: do not add sync.nop after nop instruction

Jakub Legowski (1):
      lib/gpgpu_shader: Avoid overwriting shader registers in SIP

Kolanupaka Naveena (1):
      lib/gpgpu_shader: Define breakpoint bit as a macro

Maciej Patelczyk (1):
      lib/gpgpu_shader: Fix address in gpgpu_shader__end_system_routine_step_if_eq

Sanjay Yadav (2):
      lib/gpgpu_shader: assign num_threads_in_tg in fill_interface_descriptor
      lib/gpgpu_shader: add number_of_barriers for thread-group barrier support

Tangudu Tilak Tirumalesh (1):
      lib/gpgpu_shader: Add bb_sync to gpgpu_shader

Zbigniew Kempczyński (1):
      lib/gpgpu_fill: Pass inline data as a pointer to the struct

 lib/gpgpu_fill.c                                  |  26 +-
 lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
 lib/gpgpu_shader.c                                | 149 ++++----
 lib/gpgpu_shader.c.gen.iga64_codes.c              | 407 +++++++---------------
 lib/gpgpu_shader.h                                |  29 +-
 lib/gpu_cmds.c                                    | 153 ++++++--
 lib/gpu_cmds.h                                    |  19 +-
 lib/iga64_macros.h                                |  53 +--
 lib/xehp_media.h                                  |  19 +
 tests/intel/xe_cw_post_sync.c                     |  10 +-
 tests/intel/xe_eudebug_online.c.gen.iga64_codes.c | 170 +++++++++
 tests/intel/xe_exec_sip.c                         |   8 +-
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
 tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   9 +-
 14 files changed, 579 insertions(+), 477 deletions(-)
---
base-commit: 4772a5eae80d9fe902834156b9ea22b811d246ae
change-id: 20261211-xe3p_lib_changes-2871abeb9ade

Best regards,
--  
Andrzej Hajda <andrzej.hajda@intel.com>

