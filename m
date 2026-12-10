Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13383606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=de6Ls/LO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3ABD112FDF;
	Thu, 10 Dec 2026 23:30:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C5DD112FD8
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796944754; x=1828480754;
 h=from:to:subject:date:message-id:in-reply-to:references:
 mime-version:content-transfer-encoding;
 bh=wbiK2kQGHpjUdF9uTU9YJPm4irCxIdVy/McxRBiuRU4=;
 b=de6Ls/LOAq2Of9YiTjuRJgTGXZKpbyKMggwLmi+Vn3y/DNb8NWjcdvIT
 n3Hj1omAGEcRKHhRebMSLxWk3NZeNSMHe+lGztt6T6p9dNP8mA1g+/Ky7
 Xs5J1STlv78l+VjD/EsU0M+8rbKmS5rRvEZo/OnybjiOJ+ANe/gfApsIz
 +zYTmCMmgC01UKdcBNMNB3j8WoLI0l74zt0La0qao8Ww86hfIjwVRvWS/
 KYajp4O53CxOQKF4l+cReseFOP+ols+inx3cpxh1xOu6q22zrqRLQBzIN
 AgwilVZzh+ZfOEp3LcZ8CWZIAbwcb2Mwy51eAkxYrbDmajfxpRk8xm9HM Q==;
X-CSE-ConnectionGUID: ljDaIqARTTmw61qpxa2jsA==
X-CSE-MsgGUID: rpOWvsD5Qd+h4bwc5qmv1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5981359"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5981359"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:03 -0800
X-CSE-ConnectionGUID: GMFEf+lMRoqPFoAFGpW99g==
X-CSE-MsgGUID: TBL559a2SgKsqbkNiA9ZfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15671932"
Received: from orsosgc001.jf.intel.com ([10.54.56.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:19:02 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: igt-dev@lists.freedesktop.org,
	shekhar.chauhan@intel.com
Subject: [PATCH v3 5/8] tests/intel/xe_oa: Check vm_ops->access on OA buffer
 mmaps across unbind
Date: Thu, 10 Dec 2026 15:19:01 -0800
Message-ID: <20261210231855.363995-15-umesh.nerlige.ramappa@intel.com>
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

The OA buffer mapping is VM_PFNMAP, so reading it through
/proc/self/mem goes through the vm_ops->access() of the mapping. Check
that this works before unbind and fails with EIO after, since access is
refused once the device is unplugged.

Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
---
v2: save errno (Shekhar)
---
 tests/intel/xe_oa.c | 40 ++++++++++++++++++++++++++++++++++++++--
 1 file changed, 38 insertions(+), 2 deletions(-)

diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
index e4b63c982200..cd4d694ea5f6 100644
--- a/tests/intel/xe_oa.c
+++ b/tests/intel/xe_oa.c
@@ -2831,6 +2831,26 @@ static void probe_stream_after_removal(int fd, const char *when)
 	igt_assert_eq(err, ENODEV);
 }
 
+/*
+ * Read through /proc/self/mem. The OA buffer mapping is VM_PFNMAP, so this goes through
+ * the vm_ops->access() of the mapping rather than through its page tables.
+ */
+static ssize_t read_proc_self_mem(const void *vaddr, void *buf, size_t len)
+{
+	ssize_t ret;
+	int fd, err;
+
+	fd = open("/proc/self/mem", O_RDONLY);
+	igt_assert_lte(0, fd);
+
+	ret = pread(fd, buf, len, (off_t)(uintptr_t)vaddr);
+	err = errno;
+	close(fd);
+	errno = err;
+
+	return ret;
+}
+
 static bool mem_is_zero(const void *vaddr, size_t len)
 {
 	const uint8_t *p = vaddr;
@@ -2868,6 +2888,7 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
 	uint64_t fmt = test_set->perf_oa_format;
 	struct drm_xe_oa_stream_info info = {};
+	uint32_t val;
 	int n = 0;
 
 	s->oa_unit_id = oau->oa_unit_id;
@@ -2899,6 +2920,9 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
 
 	/* Fault in the mapping while the device is still bound */
 	(void)READ_ONCE(*(const volatile uint32_t *)s->vaddr);
+
+	/* vm_ops->access() works on the mapping while the device is bound */
+	igt_assert_eq(read_proc_self_mem(s->vaddr, &val, sizeof(val)), sizeof(val));
 }
 
 static void unbind_stream_close(struct unbind_stream *s)
@@ -2931,7 +2955,10 @@ static void unbind_stream_check_live(struct unbind_stream *s)
 static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
 {
 	size_t page_size = sysconf(_SC_PAGESIZE);
+	uint32_t val;
+	ssize_t ret;
 	void *vaddr;
+	int err;
 
 	igt_debug("[%s] checking stream on oa unit %d\n", when, s->oa_unit_id);
 
@@ -2944,6 +2971,14 @@ static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
 	igt_assert(mem_is_zero(s->vaddr, page_size));
 	igt_assert(mem_is_zero((uint8_t *)s->vaddr + s->size - page_size, page_size));
 
+	/* vm_ops->access() on the mapping is refused once the device is gone */
+	ret = read_proc_self_mem(s->vaddr, &val, sizeof(val));
+	err = errno;
+	igt_debug("[%s] /proc/self/mem read: ret=%zd errno=%s\n", when, ret,
+		  ret < 0 ? strerror(err) : "-");
+	igt_assert_eq(ret, -1);
+	igt_assert_eq(err, EIO);
+
 	/* New mappings are refused */
 	vaddr = mmap(NULL, s->size, PROT_READ, MAP_PRIVATE, s->fd, 0);
 	igt_assert(vaddr == MAP_FAILED);
@@ -2986,8 +3021,9 @@ static void unbind_rebind_recover(void)
 /**
  * SUBTEST: unbind-rebind-stream
  * Description: Open OA streams with mmapped OA buffers and test the effects of unbind
- *		and rebind: streams die, mmaps read a zeroed dummy page, no new streams can
- *		be opened on the removed device and the device works after rebind.
+ *		and rebind: streams die, mmaps read a zeroed dummy page and refuse access
+ *		through /proc/self/mem, no new streams can be opened on the removed device
+ *		and the device works after rebind.
  */
 static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
 {
-- 
2.55.0

