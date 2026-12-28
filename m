Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11D19606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BfoGah2+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9DC210EE4A;
	Mon, 28 Dec 2026 12:10:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FD7D10E321
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 12:09:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798459757; x=1829995757;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=VQ8uv6WcQpWMuLcn4nIGaFEyf5Q3VPYLzyoi/7MVFq0=;
 b=BfoGah2+1LYOj0Xb8QXaoZ598qdnUDw5mCol5z9A7o84jQOiwDtBSMA5
 O1Y3yFuefhcjY8iwhukkLvkMYe65JRFQ6a1zY0kY4TVISHZoiFay48o64
 oUnJcT76hyF9NnHqrtlORPjuNqSMLXBbllBmq/8Jx4njrSQPLSynCMiZH
 NXBQlrCvmCW8bvPcNuJbFcPxWs5im66PXSF/D5MNeogtqrMwwCfcRpZGu
 bYr6g+C8xyaxGCnOMBD44NYR+0cczcVmVB01TinzrFYr1XncVg3M0CfdI
 XZJE6PIEyREybzkwX2m5N6kRPR/xlb4SLNmrsPL5XNGS9DQoQNiDjL4gt w==;
X-CSE-ConnectionGUID: GxUizB+aQwuUn+YjVnBtyg==
X-CSE-MsgGUID: lH62Eye7T8OZDBBZaIpBnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7310900"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7310900"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:09:17 -0800
X-CSE-ConnectionGUID: 3DQg1B5PRWONFeElVQ/P5g==
X-CSE-MsgGUID: Mug3TSNjTeyGyff4Xn8o1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20531208"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost)
 ([10.245.245.150])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:09:16 -0800
From: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>
Subject: [PATCH i-g-t] runner/executor: restore errno after system library
 function call
Date: Mon, 28 Dec 2026 13:09:19 +0100
Message-ID: <20261228120918.4001076-2-zbigniew.kempczynski@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

System library functions may modify errno, so sequence errf() / return errno
may return not original error value but modified in the function call
(vfprintf() in this case). ATM it may work but there's no such guarantee
across different system libraries and their versions.

Ensure errno is properly restored in executor logging function.

Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>
Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 runner/executor.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/runner/executor.c b/runner/executor.c
index 8103c2a523..fc02d615a7 100644
--- a/runner/executor.c
+++ b/runner/executor.c
@@ -74,6 +74,7 @@ static void __logf__(FILE *stream, const char *fmt, ...)
 	errno = saved_errno;
 	vfprintf(stream, fmt, ap);
 	va_end(ap);
+	errno = saved_errno;
 }
 #define outf(fmt...) __logf__(stdout, fmt)
 #define errf(fmt...) __logf__(stderr, fmt)
-- 
2.43.0

