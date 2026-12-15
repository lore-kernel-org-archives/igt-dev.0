Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E10606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 12:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SWvt7ySb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 91D6D10E298;
	Tue, 15 Dec 2026 12:28:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F064910FE4D
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797337594; x=1828873594;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6K+YK6pVix+9IqGvkWxwQhxDEY7IrrAg1/SAXjxVInU=;
 b=SWvt7ySb4l89LeQJaQWPIuLZ6RJy6frsBZzaRL8/6mZGCWOqvnYUfJxT
 8FUpa6j8gRCDEr8Bm+Xb+gFXGoHG+KbE+Z1hF9mfzg+4qLh9/LMt+X0e7
 Mie27ksPuPw8Ob5liPXiLYxe6UYoCu9eHwTnE5NQTJluX+btC2O4ZK7I0
 +MzTW9gNb1WQKgfbvm26+sUwStzScvSPb9N0sh+O2Zev60+tC5ZcRIbDF
 GHF2hGgpJBmnXpCHtqObwxg+hCQLlN4XHybbLlflcgnUcROWTNuz276dB
 Fysm7X785FlgJz0aH00WdqhdUgF+LU3Lj4cI8uTPS8eAWez7TYdXuXKFb w==;
X-CSE-ConnectionGUID: FmDGkOv/Q+6cSkqkn6DadQ==
X-CSE-MsgGUID: mET+uBdsS7uJg+B4VuurXw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6387382"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6387382"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:33 -0800
X-CSE-ConnectionGUID: J9NguGRITRyaK4pwjvu4XA==
X-CSE-MsgGUID: +WAdM0wPQg++SyTsSM2YGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18640879"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost)
 ([10.245.244.110])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 04:26:32 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: jani.nikula@intel.com,
 =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH i-g-t 1/7] tools/intel_vbt_decode: fix black border bottom
 printing
Date: Tue, 15 Dec 2026 14:26:18 +0200
Message-ID: <bf8b31ba85092965963542240ad6722ef68a244a.1797337500.git.jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797337500.git.jani.nikula@intel.com>
References: <cover.1797337500.git.jani.nikula@intel.com>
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The black border bottom printing repeats top. Fix it.

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Fixes: 364533f8f449 ("tools/intel_vbt_decode: Decode the end of the LFP data")
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 tools/intel_vbt_decode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 9451a77318ae..3cff35e52eac 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -1843,7 +1843,7 @@ static void dump_lfp_data(struct context *context,
 
 		printf("\t\tBlack border:\n");
 		printf("\t\t  Top: %d\n", tail->black_border[i].top);
-		printf("\t\t  Bottom: %d\n", tail->black_border[i].top);
+		printf("\t\t  Bottom: %d\n", tail->black_border[i].bottom);
 		printf("\t\t  Left: %d\n", tail->black_border[i].left);
 		printf("\t\t  Right: %d\n", tail->black_border[i].right);
 
-- 
2.47.3

