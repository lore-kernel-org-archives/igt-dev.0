Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB67E606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 15:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TooIY3Zm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3B2D10ED0F;
	Tue, 15 Dec 2026 15:48:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A83D10E7B5
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 15:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349632; x=1828885632;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=gU/LBN2goGcjZmXYDwsZZXKW1ujj0Q5Ut9mKvtAqce0=;
 b=TooIY3Zm7DPCk2oY4XbnrAYnoZi8P8vIRY08VSvh9pjMv9QnrVyzVF1E
 9ojXQBdqw1Evrjdilogh4u4VBrJhMjnifBYE3KgVuxlPmwDjSkNLE/r1Q
 ju8p7XNd/tLNDUTQRRbFcWtiKqZ3nPYlOnIIQ5hK89uGVyQsLvzNVTYmT
 3dYS33DYpdVqgg5axEEyzXxY5i8bFKz+BrNqT8MF5EatSuRyEA46HdUP4
 AMBMNbxMbiGoTeoU8bZ8i9VR7yfPFMnLoFJvclauEbjfDM2rHV2Xqpcrv
 o7lm3qyPUZBJm0JL/Ygbbtbf/bi8sGRdNZotQzz9b9M2kuZLLB867OqAE Q==;
X-CSE-ConnectionGUID: KJGlboQZQuCGMyboXZcL3Q==
X-CSE-MsgGUID: SS7E2gaVQfW0uSoEuNcg0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="663517"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="663517"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:12 -0800
X-CSE-ConnectionGUID: b1lxvQYfSEa6BNm25CIP0A==
X-CSE-MsgGUID: qOkRtK5ZTkG1Aw5XI39TlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16970128"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:47:10 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Subject: [PATCH v2 00/17] lib/gpgpu: Core library fixes and improvements
Date: Tue, 15 Dec 2026 16:45:06 +0100
Message-Id: <20261215-xe3p_lib_changes-v2-0-7127568e9f02@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAIJgIWsC/32OwQ6CMBBEf8Xs2RpaUMCT/2EIacsia7CQLhAM4
 d+lcPf4ZnZmdgFGT8hwPy3gcSKmzm2gziewjXYvFFRtDCpSN6mkFDPGfdmSKQ+bhcpSqQ2aXFc
 IW6z3WNO8Vz6Lg3k0b7RD6AkXRjMK47WzTZDGnoPaEA+d/+6fTDKk/4xOUkQij/VVZ3WcqDR5k
 BuwvdjuA8W6rj/XSLw/2AAAAA==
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3102;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=gU/LBN2goGcjZmXYDwsZZXKW1ujj0Q5Ut9mKvtAqce0=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrIWCEZUDl+6WgxW9LOIK79ybHCccIAiGwLChmS
 vY2tqanuT2JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCayFghAAKCRAjYrKT3hD9
 16QGC/99R0YyAe/gbtocUAyz+yA9UjCHhbqAXkZnuoSNfw428eUFyVhb4fqeC/EnMkdYITll9AU
 8qhxwtVg47NrLdm+IfOmf8EhjJBvjFDxw6+HnYOzhahyXYHJzLk4F8qApq9RJr/HeaBAII94Hzc
 v/neOLi/GrT96m+rkDEbiRfH1T4NhgiQ0HiyoSxCBK/sKYaskTqKwprnxneln3ILwrX66/zdInH
 md4vBNqJ0k0SKdu/TR0aEL9Hr33YMf20umlU0hTLPalgyTMELDUjJ3rVqAbovEj0UZdP7M8OS/z
 Orhu+DOAdbRWDt8I68w03zYrmAV8wKE8UzUCUqK6wsYkFDA+5cn98RPdemnxXDT/4U0Hxc6by78
 mkAfnU4GCQ/LJNfCdahryqGsyyg768Y3RtwKpFR9ncC6nhE0lZMVKXrh2GdRX0t1XRm2/VpFQKJ
 cLuaHRERbKj2gbWcwQU7RVAzyPuBQt3xfTYnDsjx8ma2+GR1BXrm9OXzs6WK+fQRPEdYA=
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

 lib/gpgpu_fill.c                                  |  26 +-
 lib/gpgpu_fill.c.gen.iga64_codes.c                |   2 +-
 lib/gpgpu_shader.c                                | 156 ++++----
 lib/gpgpu_shader.c.gen.iga64_codes.c              | 425 +++++++---------------
 lib/gpgpu_shader.h                                |  29 +-
 lib/gpu_cmds.c                                    | 153 ++++++--
 lib/gpu_cmds.h                                    |  19 +-
 lib/iga64_macros.h                                |  53 +--
 lib/xehp_media.h                                  |  19 +
 tests/intel/xe_cw_post_sync.c                     |  10 +-
 tests/intel/xe_eudebug_online.c.gen.iga64_codes.c | 170 +++++++++
 tests/intel/xe_exec_sip.c                         |   6 +-
 tests/intel/xe_exec_sip.c.gen.iga64_codes.c       |   2 +-
 tests/intel/xe_prefetch_fault.c.gen.iga64_codes.c |   9 +-
 14 files changed, 591 insertions(+), 488 deletions(-)
---
base-commit: a75c1ee7f0b2130bc8771b88645ca23bce28f35c
change-id: 20261211-xe3p_lib_changes-2871abeb9ade

Best regards,
--  
Andrzej Hajda <andrzej.hajda@intel.com>

