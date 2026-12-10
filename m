Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08E9606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E9D3D3qq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8020E10EE06;
	Thu, 10 Dec 2026 23:26:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9620D112FC6
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944759; x=1828480759;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=/vHJxR8DlEYDNRlDbyQLJI2//DRIlNMqmFxohwMMmW8=;
 b=E9D3D3qqfc+vxQhrAsI6LHB6/9bdPwGBRbDZxcL5kh5Hy4ck66eVsO3i
 iB6yhSGIMOEGy+0sxXTQ4arhafuKyXKFqprq0AmYbc7XH6MXu9q8IqQ5l
 rWnXmKdv/s8oLcVDvSQgzR+5KStGfVgYynwqrUSQg/C//0BSmUn5I7VfL
 U0CCddDAeyl202EkemNW5TNKud5h5CJEcDD3kYJMl9fL3HnrydtKGL+1Q
 Ut1y/XDm+DjJRC42gsd2ScmnqpHB6afu4kZi9IVeVc0StbgRNvtSlOD0P
 eC+okA8+bkbjMar8dMEIiRYDnAAmuWJ4fUX6uWFwfgL7KI3v2eTWhQOIa Q==;
X-CSE-ConnectionGUID: BXFOusPKQK6gw7zqe2lFzg==
X-CSE-MsgGUID: eW8ZLdyDSM6mZh41H8rX8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981361"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981361"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: 614SwzlFQfaqVlXZ2lUVHA==
X-CSE-MsgGUID: 8y9aP2w6SHWCIFHRiqzU/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671938"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 7/8] tests/intel/xe_oa: Add an exec queue variant to the
 unbind/rebind test
Date: Thu, 10 Dec 2026 15:19:03 -0800
Message-ID: <20261210231855.363995-17-umesh.nerlige.ramappa@intel.com>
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

Open the stream on an exec queue with preemption disabled. Unbind then
also restores the OA context state with an LRI batch on the exec queue
and restores preemption and timeslicing.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
---
 tests/intel/xe_oa.c | 28 +++++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index d713c42ba009..9f4879919df7 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -2866,6 +2866,7 @@ static bool mem_is_zero(const void *vaddr, size_t len)
 
 #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
 #define UNBIND_STREAM_DISABLED		(1 << 1)
+#define UNBIND_EXEC_QUEUE		(1 << 2)
 
 #define UNBIND_MAX_STREAMS	16
 
@@ -2897,7 +2898,8 @@ static struct unbind_waiter unbind_reader_waiter, unbind_poller_waiter;
 static bool unbind_waiters_started;
 
 static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_unit *oau,
-			       unsigned int flags)
+			       unsigned int flags, uint32_t exec_q,
+			       const struct drm_xe_engine_class_instance *hwe)
 {
 	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
 	uint64_t fmt = test_set->perf_oa_format;
@@ -2922,6 +2924,14 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 		s->properties[n++] = DRM_XE_OA_PROPERTY_OA_DISABLED;
 		s->properties[n++] = true;
 	}
+	if (exec_q) {
+		s->properties[n++] = DRM_XE_OA_PROPERTY_EXEC_QUEUE_ID;
+		s->properties[n++] = exec_q;
+		s->properties[n++] = DRM_XE_OA_PROPERTY_OA_ENGINE_INSTANCE;
+		s->properties[n++] = hwe->engine_instance;
+		s->properties[n++] = DRM_XE_OA_PROPERTY_NO_PREEMPT;
+		s->properties[n++] = true;
+	}
 	igt_assert_lte(n, ARRAY_SIZE(s->properties));
 
 	s->param.num_properties = n / 2;
@@ -3152,14 +3162,22 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 {
 	struct unbind_stream *streams = unbind_streams;
 	struct unbind_stream *primary = &streams[0];
+	const struct drm_xe_engine_class_instance *hwe = NULL;
 	bool disabled = flags & UNBIND_STREAM_DISABLED;
+	uint32_t vm, exec_q = 0;
 	int ret, i;
 
 	igt_device_get_pci_slot_name(drm_fd, unbind_pci_slot);
 	igt_debug("Device %s\n", unbind_pci_slot);
 
+	if (flags & UNBIND_EXEC_QUEUE) {
+		hwe = oa_unit_engine(oau0);
+		vm = xe_vm_create(drm_fd, 0, 0);
+		exec_q = xe_exec_queue_create_deconst(drm_fd, vm, hwe, 0);
+	}
+
 	unbind_num_streams = 0;
-	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags);
+	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags, exec_q, hwe);
 	igt_debug("Opened %d OA stream(s)\n", unbind_num_streams);
 
 	/*
@@ -3197,7 +3215,10 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
 		igt_reset_timeout();
 	}
 
-	/* Drop all state of the removed device, the drm fd also refers to it */
+	/*
+	 * Drop all state of the removed device, the drm fd also refers to it. The exec
+	 * queue and vm can't be destroyed on a removed device, they go with the drm fd.
+	 */
 	oa_device_fini();
 
 	igt_set_timeout(60, "xe bind timed out (wedged?)");
@@ -5703,6 +5724,7 @@ int igt_main_args("b:td", long_options, help_str, opt_handler, NULL)
 			{ "close", UNBIND_CLOSE_BEFORE_REBIND },
 			{ "open", 0 },
 			{ "disabled", UNBIND_STREAM_DISABLED },
+			{ "exec-queue", UNBIND_EXEC_QUEUE },
 		};
 
 		for (int i = 0; i < ARRAY_SIZE(unbind_variants); i++) {
-- 
2.55.0

