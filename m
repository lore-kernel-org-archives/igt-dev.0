Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3447E606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 12:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IQ9oJETE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D0C0210E14A;
	Mon, 21 Dec 2026 12:58:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2287910E95A
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797857732; x=1829393732;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=QkxmTkJPz4yip0w20r1swwXXmK/UO2G4cAG/5LYcXtU=;
 b=IQ9oJETE0LviyUEGackHtF04wp/wd6U8V0uaCDMKBfDcrWjvzKqQoCOj
 SDjNtDPqe2i81SRKhuqX4CB6qcUWzlMDaFS8swNvTmbqSf0hJFv4/mgzn
 VedwedBKHj+X0vl4AkCAS54y15QnfzDRVqZwUlsq4rB83J5MN8p0EL1nE
 FArNbrHhxfv5/VdcxPn2Odnwx+ouUdjBujXxvlLCYO5VlyIXbrC8q0AMT
 ALUaEBOpx4MbSnBtgptHlFhpmi1jigIyLwxNmK0CE68IiU1rrVJu9QQwV
 UBFzzsgVjpHlGJtPjUdVid5SRA/osvdPyE0XyFAH8ZaS0WbZKSioNwT+q g==;
X-CSE-ConnectionGUID: gx5r9aTsR5ycD6kqMcj2bg==
X-CSE-MsgGUID: +9qJ/X7bTyqs6bxq7/Lbhw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6947242"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6947242"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:30 -0800
X-CSE-ConnectionGUID: thpFrX0VTJqxbFCDVJq28w==
X-CSE-MsgGUID: VDfLn4dDQ+CgEkuMoTDbFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18510238"
Received: from art-dev-395.igk.intel.com ([10.211.135.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 04:55:29 -0800
From: Jan Maslak <jan.maslak@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: zbigniew.kempczynski@intel.com,
	Jan Maslak <jan.maslak@intel.com>
Subject: [PATCH i-g-t 2/7] lib/rendercopy: Set SURFTYPE_NULL and D32_FLOAT on
 null depth buffer
Date: Mon, 21 Dec 2026 13:55:08 +0100
Message-ID: <20261221125514.3986729-3-jan.maslak@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221125514.3986729-1-jan.maslak@intel.com>
References: <20261221125514.3986729-1-jan.maslak@intel.com>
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

gen9_emit_depth() leaves SurfaceType and SurfaceFormat at 0, which are
reserved values, and used the Gen9 layout on Gen12 even though Gen12
moved SurfaceFormat from bits 20:18 to bits 26:24.

Use GFX12_3DSTATE_DEPTH_BUFFER on Gen12 (below IP 12.50) and program
SURFTYPE_NULL and D32_FLOAT (matching Mesa) when no depth buffer is
bound.

Signed-off-by: Jan Maslak <jan.maslak@intel.com>
---
 lib/rendercopy_gen9.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/lib/rendercopy_gen9.c b/lib/rendercopy_gen9.c
index 51d28588f7..7e97d532a8 100644
--- a/lib/rendercopy_gen9.c
+++ b/lib/rendercopy_gen9.c
@@ -1047,14 +1047,26 @@ gen9_emit_depth(struct intel_bb *ibb)
 
 	if (intel_gen(ibb->devid) >= 20) {
 		igt_genxml_emit(ibb, GFX20_3DSTATE_DEPTH_BUFFER, db) {
+			db.SurfaceType = GFX20_SURFTYPE_NULL;
+			db.SurfaceFormat = GFX20_D32_FLOAT;
 			db.MOCS = mocs;
 		}
 	} else if (intel_graphics_ver(ibb->devid) >= IP_VER(12, 50)) {
 		igt_genxml_emit(ibb, GFX125_3DSTATE_DEPTH_BUFFER, db) {
+			db.SurfaceType = GFX125_SURFTYPE_NULL;
+			db.SurfaceFormat = GFX125_D32_FLOAT;
+			db.MOCS = mocs;
+		}
+	} else if (intel_gen(ibb->devid) >= 12) {
+		igt_genxml_emit(ibb, GFX12_3DSTATE_DEPTH_BUFFER, db) {
+			db.SurfaceType = GFX12_SURFTYPE_NULL;
+			db.SurfaceFormat = GFX12_D32_FLOAT;
 			db.MOCS = mocs;
 		}
 	} else {
 		igt_genxml_emit(ibb, GFX9_3DSTATE_DEPTH_BUFFER, db) {
+			db.SurfaceType = GFX9_SURFTYPE_NULL;
+			db.SurfaceFormat = GFX9_D32_FLOAT;
 			db.MOCS = mocs;
 		}
 	}
-- 
2.43.0

