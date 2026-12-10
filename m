Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F98606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:29:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Qdn8c3+2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5191F112FDF;
	Thu, 10 Dec 2026 23:29:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FF75112FC6
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944754; x=1828480754;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=WPq0MAOEdPPc8aZaflJUt5IdMB83dZTWzeQMduereSk=;
 b=Qdn8c3+24vQpfaV0d5xjf57RB3VtHpZgj/p5xIePTK20kbwUH+DJxJBE
 04lnit1nmn8v+5CC5qNQtsRfFbNFICUFpP90Aepq6tg8M8DvYEnCs/bmD
 LoNt17/0rh88PpKn25M/EnnWio3kcG03w6LexPLvpwVqp+O45pWcMDmKR
 8vD1qrq21YqOa9+z7pwDzZG6YfH59Ska7fp0rrKP8vX81K6s/cJv+IEyy
 MoouZOCXfylVDH2ElJAMMZj9xR8RKl8f8r3VNzTuDvCiKbFqS/hqyMg43
 xI3PiUz8xZPWVaYQIicfjWilMuGS452Sfw9xM4Q6zp2Izaht2KZdaeNKM Q==;
X-CSE-ConnectionGUID: xyIxrflOQ1OeUc76pEor1Q==
X-CSE-MsgGUID: az6Y8+jxSKu0DEc8/8HlFg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981357"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981357"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: g6G20sRvTGa7itXEhx4mLQ==
X-CSE-MsgGUID: fKvyXjLvRp6ZMXXJXeLLHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671926"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 3/8] tests/intel/xe_oa: Check that a removed device can't
 open OA streams
Date: Thu, 10 Dec 2026 15:18:59 -0800
Message-ID: <20261210231855.363995-13-umesh.nerlige.ramappa@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

An OA ioctl that races with unbind must not reach OA once it is torn
down. Check that STREAM_OPEN on the drm fd of the removed device fails
with ENODEV.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
---
 tests/intel/xe_oa.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index 046d57c3f4e8..e10b77bca1b2 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -2937,7 +2937,8 @@ static void unbind_rebind_recover(void)
 /**
  * SUBTEST: unbind-rebind-stream
  * Description: Open an OA stream and test the effects of unbind and rebind: the stream
- *		dies and the device works after rebind.
+ *		dies, no new streams can be opened on the removed device and the device
+ *		works after rebind.
  */
 static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
 {
@@ -2966,6 +2967,10 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 	for (i = 0; i < unbind_num_streams; i++)
 		unbind_stream_check_dead(&streams[i], "after-unbind");
 
+	/* The drm fd of the removed device can't open new streams */
+	intel_xe_perf_ioctl_err(drm_fd, DRM_XE_OBSERVATION_OP_STREAM_OPEN, &primary->param,
+				ENODEV);
+
 	if (flags & UNBIND_CLOSE_BEFORE_REBIND) {
 		igt_set_timeout(60, "stream close timed out (wedged?)");
 		for (i = 0; i < unbind_num_streams; i++)
-- 
2.55.0

