Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27FB606A323
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QoMJUPYZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5EC551132AB;
	Thu, 17 Dec 2026 17:53:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 642EA10F022
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:48:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797529714; x=1829065714;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=h/3vkm8C3dQQFIMn6IE0nM4oo44+xBC4hMrLU3npzfw=;
 b=QoMJUPYZj5Tksh+qGn3prC0U+GbWfvjePeWNbLgeDAzv6Ggkv7Yh863t
 hOAcvOd03t1sykvTpU/Df4KGyTUtzqtA42ybe6ZDvyn5dB8wIj+00RGeV
 VJKmcSIm9g7zFf3uEWYPFpnAa2ZOd7thTww/IlOY7tESQzY5Fg7pF0Kdy
 gAVvUrDIc6E65YgEVleTAa4Aej8WwK7g90YB1Fs0DHBTG3ciMLVKo38/M
 eIeVA6+vEjlsJdfq9AXaqRUapYdd+dh+W49fV9XmQbn0TRH5udCsg9nNJ
 QvYXwx9sFP5XSWbe/twCeV7RcEprzHWfyCsHPT+nx2I8qDK2SNMLT/v87 A==;
X-CSE-ConnectionGUID: 7zoJ9U5qQxeNX7NWwjEXKA==
X-CSE-MsgGUID: xYpNpRSDRX2i4CUgjz/3AA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6572393"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6572393"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:48:34 -0800
X-CSE-ConnectionGUID: bB4DTHsdSzGPhP+VSihEug==
X-CSE-MsgGUID: KL8wFBvvQXaFejpbJ1coTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17864219"
Received: from dut6245dg2frd.fm.intel.com ([10.36.24.131])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 09:48:34 -0800
From: Sobin Thomas <sobin.thomas@intel.com>
To: igt-dev@lists.freedesktop.org,
	kamil.konieczny@intel.com
Cc: nishit.sharma@intel.com, priyanka.dandamudi@intel.com,
 matthew.brost@intel.com, Sobin Thomas <sobin.thomas@intel.com>
Subject: [PATCH i-g-t v13 1/6] lib/xe: Add __xe_vm_bind_array() returning errno
Date: Thu, 17 Dec 2026 17:48:19 +0000
Message-ID: <20261217174824.893589-2-sobin.thomas@intel.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217174824.893589-1-sobin.thomas@intel.com>
References: <20261217174824.893589-1-sobin.thomas@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

xe_vm_bind_array() asserts that the VM_BIND ioctl succeeds. Add
__xe_vm_bind_array() to return 0 or -errno, and keep xe_vm_bind_array()
as an asserting wrapper for existing callers.

v11: Added the documentation for added library function. (Kamil)
v12: Addressed minor nits headers fixes. (Kamil)

Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
---
 lib/xe/xe_ioctl.c | 54 ++++++++++++++++++++++++++++++++++++++++++-----
 lib/xe/xe_ioctl.h |  3 +++
 2 files changed, 52 insertions(+), 5 deletions(-)

diff --git a/lib/xe/xe_ioctl.c b/lib/xe/xe_ioctl.c
index c8ed99182..4be5bbbba 100644
--- a/lib/xe/xe_ioctl.c
+++ b/lib/xe/xe_ioctl.c
@@ -178,10 +178,27 @@ void xe_vm_unbind_all_async(int fd, uint32_t vm, uint32_t exec_queue,
 			    sync, num_syncs, 0, 0);
 }
 
-void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
-		      struct drm_xe_vm_bind_op *bind_ops,
-		      uint32_t num_bind, struct drm_xe_sync *sync,
-		      uint32_t num_syncs)
+/**
+ * __xe_vm_bind_array:
+ * @fd: xe device fd
+ * @vm: vm_id of the VM to bind
+ * @exec_queue: exec queue to use for bind, 0 for default
+ * @bind_ops: array of @num_bind bind ops
+ * @num_bind: number of entries in @bind_ops
+ * @sync: array of @num_sync sync objects, or NULL
+ * @num_sync: number of entries in @sync
+ *
+ * Calls DRM_IOCTL_XE_VM_BIND ioctl to perform bind
+ * using vector-of-binds interface. The calling function
+ * can check for expected failure such as -ENOMEM or -ENOSPC.
+ *
+ * Returns 0 for success or -error for failure
+ */
+
+int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
+		       struct drm_xe_vm_bind_op *bind_ops,
+		       uint32_t num_bind, struct drm_xe_sync *sync,
+		       uint32_t num_syncs)
 {
 	struct drm_xe_vm_bind bind = {
 		.vm_id = vm,
@@ -193,7 +210,34 @@ void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
 	};
 
 	igt_assert(num_bind > 1);
-	igt_assert_eq(igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind), 0);
+	if (igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind))
+		return -errno;
+
+	return 0;
+}
+
+/**
+ * xe_vm_bind_array:
+ * @fd: xe device fd
+ * @vm: vm_id of the VM to bind into
+ * @exec_queue: exec queue id to use for bind
+ * @bind_ops: array of @num_bind bind operations
+ * @num_bind: number of entries in @bind_ops, must be greater than 1
+ * @sync: array of @num_sync sync objects, or null
+ * @num_syncs: number of entries in @sync
+ *
+ * Calls DRM_IOCTL_XE_VM_BIND ioctl to perform bind
+ * using vector-of-binds interface.
+ * Asserts that VM_BIND ioctl succeeds.
+ */
+
+void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
+		      struct drm_xe_vm_bind_op *bind_ops,
+		      uint32_t num_bind, struct drm_xe_sync *sync,
+		      uint32_t num_syncs)
+{
+	igt_assert_eq(__xe_vm_bind_array(fd, vm, exec_queue, bind_ops, num_bind, sync, num_syncs),
+		      0);
 }
 
 int  ___xe_vm_bind(int fd, uint32_t vm, uint32_t exec_queue, uint32_t bo,
diff --git a/lib/xe/xe_ioctl.h b/lib/xe/xe_ioctl.h
index bf40fb6bd..61ee7f43d 100644
--- a/lib/xe/xe_ioctl.h
+++ b/lib/xe/xe_ioctl.h
@@ -58,6 +58,9 @@ void xe_vm_bind_sync(int fd, uint32_t vm, uint32_t bo, uint64_t offset,
 		     uint64_t addr, uint64_t size);
 void xe_vm_unbind_sync(int fd, uint32_t vm, uint64_t offset,
 		       uint64_t addr, uint64_t size);
+int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
+		       struct drm_xe_vm_bind_op *bind_ops, uint32_t num_bind,
+		       struct drm_xe_sync *sync, uint32_t num_syncs);
 void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
 		      struct drm_xe_vm_bind_op *bind_ops,
 		      uint32_t num_bind, struct drm_xe_sync *sync,
-- 
2.55.0

