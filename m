Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0B2606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MmhdxRDl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C151810E298;
	Tue, 15 Dec 2026 12:27:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA53B10E0CE
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337590; x=1828873590;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Amu572ZxMVcl9XxPpHFKz++HGhzVdx7OGnP2mbQ4WUY=;
 b=MmhdxRDlkL2hvVng8NIy6d/ownzHBVaTQGhJS6qLHHRJkrqa6dH090TF
 m0N74raSVqbbIhgwOdDIG2xIsvPS/KgpPh2JbshAyjITpwRO3Yl4IFDoB
 qz8duxbPGail6VcZ9yAqYET9+etQbyQ/6mdvLQ+LVivdZoO7ZABCe2DuA
 g1Mjcj1m1+2RNR66MsYfrz31JMaRx6+j8MVvrB0dyspf/BriMxnisJ6nJ
 kN00bCRphvALWrse8APkmcFspFLbixLxYEvYT78wF/9j3OSlxJrq6BDrs
 CmA+pp3zr3R1T+R98Rbx4nzKKP89XRWn4d78BHeErOwyF0liSxAgpN1ti g==;
X-CSE-ConnectionGUID: J8sv8pUqRPK4RFB3RWUJ5A==
X-CSE-MsgGUID: 8e1tMDTPRQSyUt9bAvJe1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6423487"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6423487"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:30 -0800
X-CSE-ConnectionGUID: ewlqbSBoTLOJ8tYgrwq3oQ==
X-CSE-MsgGUID: ANg+WcbrRQq14PP+NtJojg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16795930"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:28 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com
Subject: [PATCH i-g-t 0/7] tools/intel_vbt_decode: overhaul printing
Date: Tue, 15 Dec 2026 14:26:17 +0200
Message-ID: <cover.1797337500.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unify and overhaul the printing in intel_vbt_decode. There's a drive-by
fix I found.

Jani Nikula (7):
  tools/intel_vbt_decode: fix black border bottom printing
  tools/intel_vbt_decode: always use tabs for indent
  tools/intel_vbt_decode: unify eDP data rate override printing
  tools/intel_vbt_decode: add videomode_color_format() and
    dual_link_mode() helpers
  tools/intel_vbt_decode: add indented printf helpers and use them
  tools/intel_vbt_decode: pass indent to print_detail_timing_data() and
    dump_pnp_id()
  tools/intel_vbt_decode: add indent parameter to hex_dump()

 tools/intel_vbt_decode.c | 1847 ++++++++++++++++++--------------------
 1 file changed, 889 insertions(+), 958 deletions(-)

-- 
2.47.3

