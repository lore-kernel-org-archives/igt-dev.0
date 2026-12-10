Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8C3606A33A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 14:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DlR/ZPbR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41F7610EC2A;
	Thu, 10 Dec 2026 14:15:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0962D112B3A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 14:12:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796911943; x=1828447943;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=i8CWPil7Cm5AFcgmKfNmzi6XfcGe11NEfhcmriYZ9k0=;
 b=DlR/ZPbRFAk7LRjgHGjKZB22iY0Oi5IddQFyrpYBQs1C4eNGOSL05k04
 319R6UJ+xV2aUJ+kvV/dLA2HTZ2NpMlQvggFYlbNZGH/Drkx0/UUnBKWt
 4dkUe+UYGXogIzyIC6O7TuABluLjGYDrFjdNmnD9sqvIauA424Pf2D46e
 6Me0+Q/BlSZkEge8MkGIRoFZJsQHgODG2OqloIhN5q5453xdW1appnYtl
 vV9eToXfZ12450lp5Pm3LqAtmUb0vcAfNVNbk3QOb0OEIeX4E85hQI8CA
 p0J9Y86Loq8+4kDKiXekBpP6fA9KHqJJnUAqEbpirliZCrheRuGYOxgX5 w==;
X-CSE-ConnectionGUID: YBbIEuAeSza/aS2zy+miiQ==
X-CSE-MsgGUID: c6QkgUt2SyijrHdtQ9m0zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5803177"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5803177"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:23 -0800
X-CSE-ConnectionGUID: NxUcOVnqSxaqO8S7EZcXqw==
X-CSE-MsgGUID: K4VezcPoRwi4HZEoXkD8hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15484729"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 06:12:21 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Thu, 10 Dec 2026 15:10:20 +0100
Subject: [PATCH v2 2/8] lib/gpgpu_shader: calculate maximum number of
 concurrent threads
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261210-xe_exec_sip_xe3p-v2-2-73bd14f204a2@intel.com>
References: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
In-Reply-To: <20261210-xe_exec_sip_xe3p-v2-0-73bd14f204a2@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1100;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=s7lu/fyZheblFL9rIqZIA3lLx87/KksjSYUMbGJlIz4=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrGrLNjAOvTOgD3s4k0Zkfs9BhOYa1lFBjdNeTg
 NG5ecg4fxOJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxqyzQAKCRAjYrKT3hD9
 189eDACjpyfx4Acfsda/LHdylieLGVfNEfNIQT0McgGYZ53mhYEaGyHYQy0N9uY83twKUh+7ekk
 p9/7yoOvtF6HWIL/DlPSmRn3iHONTrI3hv+pguH0Qb2nE9yqCnpKSXGct6cOvKBaLcj356pce2q
 WMSHOg1xLO7Tm7NC5wEg0uBGQ5GifhvWVMta1K94MTITIZz85v19d3gyTyYNR6I6mycs8u6hS7J
 8TUtIa9xSxfAlfGhjVlAEyYyxK1phc4UzSLeL0dfoOabczUT4ZGE6X2+KxG0CR2GOscUEBINYU8
 vtxuVQgU4o1s0uZAplIVG6BVntZfU9zKfwGZ+8tyXbHxWUui75VJdD48ICUk2m7Eke31SfXGEkx
 yvSBusarzHEODLBs76iQltfet7n7RiUYg7JNW3AmQFb/pCnM1XkrMSSdz/OhEQVIYiNZnWbcxKJ
 bKLD9yFhSjvR/8XRV27BZnl46ncqcY/59Gh51IqBhVK+cIvGeLKM9xR2g60Ear8GTY0tE=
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

Reviewed-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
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

