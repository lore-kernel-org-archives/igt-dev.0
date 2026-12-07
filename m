Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6822F606A31F
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 16:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j+PllSGp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 21B1B10F4B8;
	Mon,  7 Dec 2026 16:48:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5024810F4B9
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 16:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796661998; x=1828197998;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=R/MsOmeIVx9rIRylstsIJAfpXNpBLeX+S4o2R7TWdb8=;
 b=j+PllSGpWCuHGozLnaZdaBlpzKisYVKeO+BYZNHxjHBb5FPZ6mZXdKga
 pR0gmQBV9O+aZtOnJ5roVQsddlLGBliR40CDddv6k9vlyW+gK/1TIUh9z
 DWMM7jWwcNeUqDKEtmzDuny9QXRriLMhJvBrEbZRGfYHIRIG8OdrR0mp0
 IKD+srBCZsEBBQk5xrGqQdRXsPU4e6/r5lAeezgt4JWQ978KP2bB/VB8O
 2sxRGnydutVLR8Rw//cC0Y4R6InYPW/nEqw//Mhm3GVvxjumOJIBHJQEW
 QYb1umVc4cQs8enkc6uRJhGY7lK+A/r+hd5EVmE/4SyypUf7gl2yiB4Mp A==;
X-CSE-ConnectionGUID: QV6rT5XeQ7mLRgEs1aRMiA==
X-CSE-MsgGUID: AgzjCkVAS/y/7ZRqWs8ZkA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5598159"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5598159"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:38 -0800
X-CSE-ConnectionGUID: GTtIVL6TQj+RyEV/esXfLQ==
X-CSE-MsgGUID: 25XklqHWQzyUdNcnKQvqeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="15208268"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 08:46:37 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Mon, 07 Dec 2026 17:44:33 +0100
Subject: [PATCH 2/8] lib/gpgpu_shader: calculate maximum number of
 concurrent threads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-xe_exec_sip_xe3p-v1-2-245f870905be@intel.com>
References: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
In-Reply-To: <20261207-xe_exec_sip_xe3p-v1-0-245f870905be@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1031;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=vpHwcaalyQCSwVEnXBkVg7LTNvveKPRjic+qMUYoeLc=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrFuJyhga5JXzcOQ0/bRAF6Y+6mbTf26q7t5SBz
 iFxKB9xOW+JAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxbicgAKCRAjYrKT3hD9
 15JiC/9HVxdXpYYoqhiRDiLaR/LJgoH8k1RhdrIBNcX47bN4cDhAAoI2Vu/BMjHjy18eyM+Zt37
 DJiIrMnX9Ea1c0fwuIxNjg+u4BwmpjRHXj+Al5k+AzCXRPAIPnu/YRh4gfn2ZGhq78bGoQcPzNN
 //hczdhM1pKkMlNk5SOJjiRcM/SwfklaCiE5YNe/oKzM8hzK46Lzx+Iy6z6N0zpewjF97E4DbOg
 E+ma/USYT5YCJ6UBSwXyefj76LP0ejtq0SD3mTUbs/sKRC2eEZnUGej/EEzQZ/iM9ER8QI0WAYq
 g++mpAgugVVzwmASfqDGCxjky19Sh/R9pQa5MzJNNG1+n+SoxoottDHb+95Z6aA0fgG6KAnwDPt
 efs+5R1kSBJijDVX0i7ttuQnJ0cW21Gyjqph9jS7viuD9Npv5io009NbwqNE8thHAmd4uI5EZv8
 GCRZKlllRSinnCBmZCjzIUuTpFPJwfR5VrDLL0WK5i5BYYcNhyyU1Kd+hVJ2mQybG/gwM=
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

Newer hardware requires that maximum number of concurrent threads passed
to COMPUTE_WALKER2 is not greater than number of physical threads.

Signed-off-by: Andrzej Hajda <andrzej.hajda@intel.com>
---
 lib/gpgpu_shader.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index 32a777c519da..cf37d6c9a7c4 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -254,7 +254,8 @@ __xe3p_gpgpu_execfunc(struct intel_bb *ibb,
 	/* Inline data is at 32th dword of COMPUTE_WALKER_2 */
 	inline_data = intel_bb_ptr(ibb) + 4 * 32;
 	/* Pass a value of "SIMD_SIZE(16) * x_dim" as the argument for width */
-	xe3p_emit_compute_walk2(ibb, 0, 0, x_dim * 16, y_dim, &idd, x_dim * y_dim, NULL);
+	xe3p_emit_compute_walk2(ibb, 0, 0, x_dim * 16, y_dim, &idd,
+				xe_query_eu_thread_count(ibb->fd, 0), NULL);
 	fill_inline_data(inline_data, xe_canonical_va(ibb->fd, target->addr.offset), target, x_dim);
 
 	intel_bb_out(ibb, MI_BATCH_BUFFER_END);

-- 
2.55.0

