Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51FA606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcbrpLQ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 713F010E070;
	Thu, 10 Dec 2026 23:24:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7716710E070
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944754; x=1828480754;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=B0ul+e3oRikQ23JRcW4HKhROdNO2yaek0XWV3GPbzms=;
 b=YcbrpLQ5Qna8rgY2PgJnfYwCUuBwTu9BNagmtWDeBB+ENR0Zje9UnuSO
 0SrRyaz8BKvARmhcFYWX9LR3J2B8pwSzmENFZ73cUoiehtZ1Qwo0xSpcA
 afKEDcoSU5ooh3j8XEWC17fOC/51zNW3ObPbnALqGZDlHMh0eyaBA2YJ9
 Q582vmcQKiJOO5beezUR5gpjOT/bAp3IpKVulhPEJty0hTP2HQOqAaE6t
 oTb7af9VblziXchwiuvXPr9gzygMs1+XTl0dGwUNptgiTdnDDzdJYU1xy
 mU4EDLgkTLR1299NTng0Hn8KaXcr0qh9xfSTAkco9PUijVGp+8fe9F06O g==;
X-CSE-ConnectionGUID: PsTuL9A5TV6tMBn21aZNLA==
X-CSE-MsgGUID: nB8ndH0lST6gBFVa8PrUYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981358"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981358"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: RzGB8dlWQQihkZu/VzZzbg==
X-CSE-MsgGUID: UtmdJekgQNSDbw5gk0XL0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671929"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 4/8] tests/intel/xe_oa: Check OA buffer mmaps across unbind
Date: Thu, 10 Dec 2026 15:19:00 -0800
Message-ID: <20261210231855.363995-14-umesh.nerlige.ramappa@intel.com>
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

mmap the OA buffer before unbind. Unbind zaps the mapping and refaults
get a zeroed dummy page, so check that the mapping reads zeros
afterwards, after making sure it held OA reports before. Also check
that new mmaps of the stream fd fail with ENODEV.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>
---
 tests/intel/xe_oa.c | 55 ++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 3 deletions(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index e10b77bca1b2..e4b63c982200 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -2831,6 +2831,18 @@ static void probe_stream_after_removal(int fd, const char *when)
 	igt_assert_eq(err, ENODEV);
 }
 
+static bool mem_is_zero(const void *vaddr, size_t len)
+{
+	const uint8_t *p = vaddr;
+	size_t i;
+
+	for (i = 0; i < len; i++)
+		if (p[i])
+			return false;
+
+	return true;
+}
+
 #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
 
 #define UNBIND_MAX_STREAMS	16
@@ -2842,6 +2854,8 @@ struct unbind_stream {
 	struct intel_xe_oa_open_prop param;
 	size_t report_size;
 	int fd;
+	void *vaddr;
+	size_t size;
 };
 
 static char unbind_pci_slot[NAME_MAX];
@@ -2853,10 +2867,12 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 {
 	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
 	uint64_t fmt = test_set->perf_oa_format;
+	struct drm_xe_oa_stream_info info = {};
 	int n = 0;
 
 	s->oa_unit_id = oau->oa_unit_id;
 	s->fd = -1;
+	s->vaddr = NULL;
 	s->properties[n++] = DRM_XE_OA_PROPERTY_OA_UNIT_ID;
 	s->properties[n++] = oau->oa_unit_id;
 	s->properties[n++] = DRM_XE_OA_PROPERTY_SAMPLE_OA;
@@ -2875,10 +2891,20 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 
 	s->fd = intel_xe_perf_ioctl(drm_fd, DRM_XE_OBSERVATION_OP_STREAM_OPEN, &s->param);
 	igt_assert_lte(0, s->fd);
+
+	do_ioctl(s->fd, DRM_XE_OBSERVATION_IOCTL_INFO, &info);
+	s->size = info.oa_buf_size;
+	s->vaddr = mmap(NULL, s->size, PROT_READ, MAP_PRIVATE, s->fd, 0);
+	igt_assert(s->vaddr != MAP_FAILED);
+
+	/* Fault in the mapping while the device is still bound */
+	(void)READ_ONCE(*(const volatile uint32_t *)s->vaddr);
 }
 
 static void unbind_stream_close(struct unbind_stream *s)
 {
+	igt_assert_eq(munmap(s->vaddr, s->size), 0);
+	s->vaddr = NULL;
 	close(s->fd);
 	s->fd = -1;
 }
@@ -2894,13 +2920,34 @@ static void unbind_stream_check_live(struct unbind_stream *s)
 	ret = read(s->fd, buf, sizeof(buf));
 	igt_debug("Pre-unbind read: ret=%d\n", ret);
 	igt_assert_lt(0, ret);
+
+	/*
+	 * Reports are written from the start of the OA buffer, so the mapping holds data
+	 * now. Makes the zeroed dummy page check after unbind meaningful.
+	 */
+	igt_assert(!mem_is_zero(s->vaddr, s->report_size));
 }
 
 static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
 {
+	size_t page_size = sysconf(_SC_PAGESIZE);
+	void *vaddr;
+
 	igt_debug("[%s] checking stream on oa unit %d\n", when, s->oa_unit_id);
 
 	probe_stream_after_removal(s->fd, when);
+
+	/*
+	 * Unbind zaps the existing mapping and refaults get a zeroed dummy page instead of
+	 * the OA buffer: check first and last page
+	 */
+	igt_assert(mem_is_zero(s->vaddr, page_size));
+	igt_assert(mem_is_zero((uint8_t *)s->vaddr + s->size - page_size, page_size));
+
+	/* New mappings are refused */
+	vaddr = mmap(NULL, s->size, PROT_READ, MAP_PRIVATE, s->fd, 0);
+	igt_assert(vaddr == MAP_FAILED);
+	igt_assert_eq(errno, ENODEV);
 }
 
 /*
@@ -2915,6 +2962,8 @@ static void unbind_rebind_recover(void)
 	for (i = 0; i < unbind_num_streams; i++) {
 		struct unbind_stream *s = &unbind_streams[i];
 
+		if (s->vaddr && s->vaddr != MAP_FAILED)
+			munmap(s->vaddr, s->size);
 		if (s->fd >= 0)
 			close(s->fd);
 	}
@@ -2936,9 +2985,9 @@ static void unbind_rebind_recover(void)
 
 /**
  * SUBTEST: unbind-rebind-stream
- * Description: Open an OA stream and test the effects of unbind and rebind: the stream
- *		dies, no new streams can be opened on the removed device and the device
- *		works after rebind.
+ * Description: Open OA streams with mmapped OA buffers and test the effects of unbind
+ *		and rebind: streams die, mmaps read a zeroed dummy page, no new streams can
+ *		be opened on the removed device and the device works after rebind.
  */
 static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
 {
-- 
2.55.0

