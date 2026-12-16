Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370EA606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gBM3/I4j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E502F1126BB;
	Wed, 16 Dec 2026 10:15:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F5861126EA
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416064; x=1828952064;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=u+aflsnyLTx9kBFLCGEKPqo88JIAyREVgquQxbk7uPY=;
 b=gBM3/I4jT0rzUi2KQJQLUhfBjBhoqUHTEbKepzgLMjIlgzhf+755RGcc
 QQnzV5Y2HekkNG6EtQkJgNsIJvo2bra0Z32RvVf4zxrjM53w4HMyX/2vJ
 SlIsNdjDSbUdR4jtIYVLQhxKE5hdpVhEox2g7ScpVYyVfPIZMqpN5k7m4
 LGXvsK/7Hx9s843oVdSoG5aD5RwVfh0Pi7ZtUnW0BZ0XOmRtiNlOjdMKO
 CubwyoSCgOB5iDJyv454GRIgA4xMrclNYqKUJ3ER+Ob68DSJJ1AmD9i44
 DMs5Wwp+4eQV9h5NTiyO7RvlIbJlGdXuQ2EUf86iX+zGyLFh/2lBtdL2+ w==;
X-CSE-ConnectionGUID: 1IAFsD1hSxOUKUu/ycLHRA==
X-CSE-MsgGUID: iGpt2HpVSMO4qV+Olmarhg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6422181"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6422181"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:23 -0800
X-CSE-ConnectionGUID: /IeN1YKETRS+UrV/6qZohw==
X-CSE-MsgGUID: gCnMbE8LSiKwtbxOioShZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17097025"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:14:20 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Subject: [PATCH v3 00/17] lib/gpgpu: Core library fixes and improvements
Date: Wed, 16 Dec 2026 11:11:59 +0100
Message-Id: <20261216-xe3p_lib_changes-v3-0-3d40ec2f4e17@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAO9jImsC/32OzQ6CMBCEX8X0bA1dfgqefA9jSAuL1CCQLhAM4
 d1t4cLBeJzZnW9mYYTWILHraWEWJ0Oma50IzydW1Kp9Ijel0wwCSAQIwWcM+7wxOt/PxCGVQmn
 UmSqRuVhvsTLzhrw/dk2jfmExeI7/0IqQa6vaovbW2JN3a0NDZz/bkkn49J/SSfCAZ6GKVVqFE
 cjoZtoBm0vRvZkvneAIiH8AwAGkABknKWZVAEfAuq5fC+k/IBkBAAA=
X-Change-ID: 20261211-xe3p_lib_changes-2871abeb9ade
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Sobin Thomas <sobin.thomas@intel.com>, 
 Maciej Patelczyk <maciej.patelczyk@intel.com>, 
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>, 
 Sai Gowtham Ch <sai.gowtham.ch@intel.com>, 
 Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>, 
 Sanjay Yadav <sanjay.kumar.yadav@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=3610;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=+P1NtYtomQuIFvHdBLhc8KWxmoZBw2cQ+vIaBuHYQXA=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrImQCP77Nw8F4H7I3HkBKNXEVoGG+RuJuWtmxY
 uJzYq0pF36JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayJkAgAKCRAjYrKT3hD9
 13Z+C/9oR07dux4qvrPFR7PGsWOpjTspWChMil5Na2X9I3FRcx47hylH1kD9rRnRw963CwsPx4m
 qy7/CcadUISNbx2DF4pq674tvH+xO3S193AQ5o0ttO+YIqX8u5tMXAi+Zi0tbJr1sailIx/3UmM
 FXOAf5F2lTbDW7Yup6MVXsxLPvHdNUbtYZ2F0H6yPSFJyO+EYy81m/wMsexu+ikGQ+a11froRHi
 HohH1AaquMUTZe+ECjexqVJUsU+0z/emAk3yAO4g2TIi/lwt53cSf7UV5e2SBNSP1jw0pTeURyp
 FM1YATJIeSe2IQ3JxWL+n2MijvyDcsR44G+DmEzmjRfa8Sa4hBBRyXPdoi5a7fBG1MMmKaZ2Auz
 isik2nLTH8haiechCeFlfqbtuFvTQA0HQnfLdUV0zUpsbRdWpEmvD7+U8UrQBAm/Whc+qQgfuLk
 ZofXw6sh+ucMAE0fKnIogaWGyTQg5EfHXwQP81cpV5QnKwKJ7k6/e0u6PfbwQUMuSUa+g=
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Changes in v3:
- in 'lib/gpu_cmds: pass shader to xehp_emit_state_compute_mode' moved gpgpu_shader_destroy
  after emit commands to avoid UAF (Zbigniew)
- extend 'lib/iga64_macros: use stateless A64 addressing for xe-xe3 sends' with oword handling
- in 'lib/gpgpu_shader: Avoid overwriting shader registers in SIP' removed f0/f1 from
  description, as this part of the patch was already applied (Zbigniew)
- Link to v2: https://patch.msgid.link/20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com

Changes in v2:
- removed noise from 'lib/gpgpu_shader: remove VRT dependency in EOT shader' patch (Zbigniew)
- modified 'gpgpu_shader__end_system_routine_step_if_eq' patch (Zbigniew)
- added 'lib/gpgpu_shader: fix arguments in intel_bb_exec call' (Zbigniew)
- Link to v1: https://patch.msgid.link/20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com

---
Andrzej Hajda (10):
      lib/gpgpu_shader: remove VRT dependency in EOT shader
      lib/gpu_cmds: pass shader to xe*_fill_interface_descriptor
      lib/gpu_cmds: pass shader to xehp_emit_state_compute_mode
      lib/gpu_cmds: allow configure SLM and GRF settings per test in generic way
      lib/iga64_macros: fix caching policy for load/store on xe2 platforms
      lib/iga64_macros: provide non-regioning version of payload macros
      lib/iga64_macros: use stateless A64 addressing for xe-xe3 sends
      lib/gpgpu_shader: add platform agnostic shader exception config
      lib/gpgpu_shader: fix arguments in intel_bb_exec call
      lib/gpgpu_shader: do not add sync.nop after nop instruction

Jakub Legowski (1):
      lib/gpgpu_shader: Avoid overwriting shader registers in SIP

Kolanupaka Naveena (1):
      lib/gpgpu_shader: Define breakpoint bit as a macro

Maciej Patelczyk (1):
      lib/gpgpu_shader: Fix asm args in gpgpu_shader__end_system_routine_step_if_eq

Sanjay Yadav (2):
      lib/gpgpu_shader: assign num_threads_in_tg in fill_interface_descriptor
      lib/gpgpu_shader: add number_of_barriers for thread-group barrier support

Tangudu Tilak Tirumalesh (1):
      lib/gpgpu_shader: Add bb_sync to gpgpu_shader

Zbigniew Kempczyński (1):
      lib/gpgpu_fill: Pass inline data as a pointer to the struct

 lib/gpgpu_fill.c                                  |  30 +-
 lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
 lib/gpgpu_shader.c                                | 158 ++++----
 lib/gpgpu_shader.c.gen.iga64_codes.c              | 425 +++++++---------------
 lib/gpgpu_shader.h                                |  29 +-
 lib/gpu_cmds.c                                    | 153 ++++++--
 lib/gpu_cmds.h                                    |  19 +-
 lib/iga64_macros.h                                |  56 +--
 lib/xehp_media.h                                  |  19 +
 tests/intel/xe_cw_post_sync.c                     |  10 +-
 tests/intel/xe_eudebug_online.c.gen.iga64_codes.c | 170 +++++++++
 tests/intel/xe_exec_sip.c                         |   6 +-
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
 tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   9 +-
 14 files changed, 597 insertions(+), 491 deletions(-)
---
base-commit: 909e51a16a5efa267434a18bcc7dcba53071e002
change-id: 20261211-xe3p_lib_changes-2871abeb9ade

Best regards,
--  
Andrzej Hajda <andrzej.hajda@intel.com>

