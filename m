Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0EF606A680
	for <igt-dev@archiver.kernel.org>; Mon,  7 Dec 2026 19:50:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a0vqyYSh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A38BC10EADA;
	Mon,  7 Dec 2026 19:50:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FEC410EADA
 for <igt-dev@lists.freedesktop.org>; Mon,  7 Dec 2026 19:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796672986; x=1828208986;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=3A5FE2IH2AMbAoq1RIuRVOYFTJHgEEpM8ap36pCe6Ww=;
 b=a0vqyYSh97LUS/LplVGVukSbthiLkxPuTbil/1FtUQnTVRPsW+9OSGfy
 mczRcyglHga3oyjpiROQEqd174cFU90KL1G38+TTfrG+jm0VC3DoobTbA
 BkvNJEQx7JUjHvzzMpKRXMSWWlPhc14/RqFLtIDaKkYC0a7+U6uxaulol
 qkxabNFTt0HHHp1WLv2tnBKz3erCDYvdYa5X7KgmrigyJ8n6uKyiyhbbl
 Cy7COcq+XbsZMGUktbKJeXbX+Rnrm33xc5Uqx/+DuzcRJHjy7/mpW+AOL
 n9g+dr6wweya4f+T+WuFsies3g39wGkSm22vj4ZtVOxSDjy6LBZZVfkMH Q==;
X-CSE-ConnectionGUID: g7QaXejbRFidhI4lpqwmMA==
X-CSE-MsgGUID: Y2iFFxd8QB+QErGFiXVmxw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5605412"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5605412"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:49:46 -0800
X-CSE-ConnectionGUID: PxdN6cSLR1ap55IzTLsCQg==
X-CSE-MsgGUID: J8tFCivBQMGz5iepLG9Gkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="6240039"
Received: from hrotuna-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:49:31 -0800
From: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: =?UTF-8?q?Zbigniew=20Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: [PATCH i-g-t] lib/igt_core: Reinit mutexes in igt_fork
Date: Mon,  7 Dec 2026 20:49:25 +0100
Message-ID: <20261207194924.3230955-2-zbigniew.kempczynski@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Library mutexes are prone to be passed in locked state during fork.
IGT uses igt_fork helper so there'a good place to reinit them and
avoid hitting deadlock.

Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
---
 lib/igt_core.c          | 19 ++++++++++++++-----
 lib/igt_dummyload.c     |  3 +++
 lib/intel_allocator.c   |  6 ++++++
 lib/intel_allocator.h   |  1 +
 lib/intel_batchbuffer.c |  6 ++++++
 lib/intel_batchbuffer.h |  2 ++
 6 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/lib/igt_core.c b/lib/igt_core.c
index c02fc5f96b8..733138f5be2 100644
--- a/lib/igt_core.c
+++ b/lib/igt_core.c
@@ -2690,6 +2690,18 @@ static void children_exit_handler(int sig)
 }
 
 static pthread_mutex_t print_mutex = PTHREAD_MUTEX_INITIALIZER;
+static pthread_mutex_t pci_system_mutex = PTHREAD_MUTEX_INITIALIZER;
+
+/* Group shared mutexes to be reinitialized after fork */
+static void reinit_fork_mutexes(void)
+{
+	pthread_mutex_init(&print_mutex, NULL);
+	pthread_mutex_init(&pci_system_mutex, NULL);
+	pthread_mutex_init(&ahnd_map_mutex, NULL);
+	pthread_mutex_init(&log_buffer_mutex, NULL);
+	intel_allocator_reinit_mutex();
+	intel_bb_reinit_mutex();
+}
 
 bool __igt_fork(void)
 {
@@ -2720,9 +2732,7 @@ bool __igt_fork(void)
 		igt_assert(0);
 	case 0:
 		test_child = true;
-		pthread_mutex_init(&print_mutex, NULL);
-		pthread_mutex_init(&ahnd_map_mutex, NULL);
-		pthread_mutex_init(&log_buffer_mutex, NULL);
+		reinit_fork_mutexes();
 		ahnd_map = igt_map_create(igt_map_hash_64, igt_map_equal_64);
 		child_pid = getpid();
 		child_tid = -1;
@@ -2781,7 +2791,7 @@ bool __igt_multi_fork(void)
 		test_multi_fork_child = true;
 		snprintf(log_prefix, LOG_PREFIX_SIZE, "<g:%d> ", num_test_multi_fork_children - 1);
 		num_test_multi_fork_children = 0; /* only parent should care */
-		pthread_mutex_init(&print_mutex, NULL);
+		reinit_fork_mutexes();
 		child_pid = getpid(); /* for allocator */
 		child_tid = -1; /* for allocator */
 		exit_handler_count = 0;
@@ -3647,7 +3657,6 @@ void igt_srandom(void)
 
 /* IGT wrappers around libpciaccess init/cleanup functions */
 static bool pci_system_initialized;
-static pthread_mutex_t pci_system_mutex = PTHREAD_MUTEX_INITIALIZER;
 
 void igt_pci_system_cleanup(void)
 {
diff --git a/lib/igt_dummyload.c b/lib/igt_dummyload.c
index cc0b4ac3bb7..500a7a3fa51 100644
--- a/lib/igt_dummyload.c
+++ b/lib/igt_dummyload.c
@@ -717,6 +717,9 @@ void igt_unshare_spins(void)
 {
 	struct igt_spin *it, *n;
 
+	/* Reinit mutex as its state might be locked during fork */
+	pthread_mutex_init(&list_lock, NULL);
+
 	/* Disable the automatic termination on inherited spinners */
 	igt_list_for_each_entry_safe(it, n, &spin_list, link)
 		IGT_INIT_LIST_HEAD(&it->link);
diff --git a/lib/intel_allocator.c b/lib/intel_allocator.c
index 55728057a0b..859b5308808 100644
--- a/lib/intel_allocator.c
+++ b/lib/intel_allocator.c
@@ -143,6 +143,12 @@ static struct igt_map *handles;
 static struct igt_map *ctx_map;
 static struct igt_map *vm_map;
 static pthread_mutex_t map_mutex = PTHREAD_MUTEX_INITIALIZER;
+
+/* Reinit mutex as its state might be locked during fork */
+void intel_allocator_reinit_mutex(void)
+{
+	pthread_mutex_init(&map_mutex, NULL);
+}
 #define GET_MAP(vm) ((vm) ? vm_map : ctx_map)
 
 static bool multiprocess;
diff --git a/lib/intel_allocator.h b/lib/intel_allocator.h
index 9cd83ea2700..d13bca52c5f 100644
--- a/lib/intel_allocator.h
+++ b/lib/intel_allocator.h
@@ -164,6 +164,7 @@ struct intel_allocator {
 };
 
 void intel_allocator_init(void);
+void intel_allocator_reinit_mutex(void);
 bool __intel_allocator_multiprocess_prepare(void);
 void __intel_allocator_multiprocess_start(void);
 bool intel_allocator_multiprocess_start(void);
diff --git a/lib/intel_batchbuffer.c b/lib/intel_batchbuffer.c
index 05e6eaf350d..3be3d7f7472 100644
--- a/lib/intel_batchbuffer.c
+++ b/lib/intel_batchbuffer.c
@@ -69,6 +69,12 @@ static bool intel_bb_do_tracking;
 static IGT_LIST_HEAD(intel_bb_list);
 static pthread_mutex_t intel_bb_list_lock = PTHREAD_MUTEX_INITIALIZER;
 
+/* Reinit mutex as its state might be locked during fork */
+void intel_bb_reinit_mutex(void)
+{
+	pthread_mutex_init(&intel_bb_list_lock, NULL);
+}
+
 #define CMD_POLY_STIPPLE_OFFSET       0x7906
 
 #define CHECK_RANGE(x) do { \
diff --git a/lib/intel_batchbuffer.h b/lib/intel_batchbuffer.h
index 0993d33b7d3..fc7c5b1d7d4 100644
--- a/lib/intel_batchbuffer.h
+++ b/lib/intel_batchbuffer.h
@@ -312,6 +312,8 @@ struct intel_bb {
 	uint64_t user_fence_value;
 };
 
+void intel_bb_reinit_mutex(void);
+
 struct intel_bb *
 intel_bb_create_full(int fd, uint32_t ctx, uint32_t vm,
 		     const intel_ctx_cfg_t *cfg, uint32_t size, uint64_t start,
-- 
2.43.0

