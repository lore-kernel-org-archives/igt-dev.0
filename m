Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32729606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=omFJCAqW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E0D4D10E3C3;
	Sat, 12 Dec 2026 18:20:46 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E459910E1F8
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:52 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-491846221ffso1236559f8f.3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098451; x=1797703251; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LYcUCJnLi9SUFYQbdKC/lbP99lxA4wWPq1ttzcct5bc=;
 b=omFJCAqWTQgxp9d0Zwsun8TsJH1LFI+it5413OSQhKCVFBN5EjRsycb7Phn8vEWWvS
 BjE0Hl89GlfKMscrES6B4I+Kl3q1zUVb/EFNkbiv4/t+chOixlloYsP+9ND6/FC0bBzM
 z6WzQWGRN7DKaSYJ5LPaqWzSng3ez7vT51xaDOIIU42N1Uxnox33YtzgGTLO9qzPOEbr
 Zq2WGyrRQUyxRERgmQCJWEpl1h36FWNNETvyxc8VmVZcnUiB2ZW4FVB4vNzZspDORVpM
 QaR+4mLLRFDD7TXHQLW9n5IiY5vNaj6AKZq2nWIGibHo+snwZtxt2rlo9QVfcUGphtJr
 4TFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098451; x=1797703251;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LYcUCJnLi9SUFYQbdKC/lbP99lxA4wWPq1ttzcct5bc=;
 b=tKYlVjqPE5LP60xLx6Q/qmICZKXa5BLf/HQNVyr8SlTvYuZC/NTNSaNR8RvdyyC+hv
 3PwhdpFm/iwVqOYo8W+sTPnIrCdfEcTGn80t4q/dMjTRswXAnVqb+FM/csztAkRZuxeO
 FBGFo/oxPftIuTOznwvv8lrLubn8B52y6oWJ0d1BKW91FVwiDFsko8vFWQaHg00thtXL
 9emef6pRrz2HXL1Zv/lZU3m2RF3rXvyOjhGPFK36DzUbIEUXkpNZT2JplYH2MBviiVPW
 6j6EoDOmQhVJNdvClXL7fI3NsaP+H/WS+JH1EliHdr9Cz/HYX/kILEh+BEmEaQAipZVU
 eKCg==
X-Gm-Message-State: APuU4Z841bV+gyclhPA3ktkVeIEbpHTxke0tQPfMELGvtRj78peX+d0s
 EdMOTgBbNqaiGer3MzEXrTfLWHborRjW/kDdlmT7o/HyPtKsMsvkIgRD8Q7UZ4NdyiI=
X-Gm-Gg: AZFdTZfk2HzgrAN3pKA5xB9wtOnHGd1Q5aC5kmOyRnVc0WSust4qpopE+XULqR5qk9d
 K82NdH9fPDXYrAMuK3x3WYHLFa465UMjE3XWbq2i5216pv1iCsGaaUjF6qbAOT2/ZkR+ikyrhws
 Xozcf+zSXjsF8TELvRteDrX5LiDyC/m25Kyz1gVOXmVJg+naBT9W7RW9Mo4g0F3kanZb4C6X9DU
 D/kdLmCsGG32ftwaY5h4ICssDS7H4tQGh3IVMvoyQgUqNBIyn2fUzyQNCMmWLFgOO2ahP0lCwhv
 R8KFN+byh2w7FAKu4X5F+BWnlxBKg5PS9xcIrNkiqsxuW2nR7/KT256KYiM/7d50AKOOkd8orav
 JI3uxPLe5oI5eh8woSk7OkGcv+aibO1447e61H+fSoJrJuwpzHTslwRWlvhrEDQcU5ls6hlfCJD
 4lBA+H8gW5ea2Dll849Yvctj9eQaopgdNmHd0IZOQhAlL8IQIAwtuV/AetzVTPOQzSaYd9pnO6g
 iUZByUEBftSBorxUesb2mFMjMCllTRn2bw96mWRLzvFlu8onsVbM/9zRLwQXDWoiJPJmVqq3L/r
 So+Grqh1xXYOodIliRI52d64X0aQ+7PBTAd9s0wqyu4rjVU1oEalhrLzYPRTqVVCG6pq7ZEpRHD
 iEkd2uCPnoCrf
X-Received: by 2002:a05:600c:3b0e:b0:4bc:316f:8cac with SMTP id
 5b1f17b1804b1-4bc34d44becmr41509475e9.5.1797098451104; 
 Sat, 12 Dec 2026 10:00:51 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:50 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 04/20] lib/xe/xe_sriov_admin: Convert doc comments to
 gtk-doc format
Date: Sat, 12 Dec 2026 17:59:35 +0000
Message-ID: <20261212175952.61212-5-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The doc comments in xe_sriov_admin.c and xe_sriov_admin.h use kernel-doc
syntax ("name - short description"), which gtk-doc can't parse, and
building docs reports "Symbol name not found at the start of the comment
block" for them. Convert them to the gtk-doc layout: symbol line,
parameters, description, then Returns.

The assert wrappers were described only as "Assert wrapper for ...".
Describe them as "Calls __name() and asserts on error." instead, so
the description links to the function that does the work.

For the bulk setters, the description "Applies the value to PF and
all VFs." said less than the short description, so use the short
description instead.

No functional changes. This removes all "Symbol name not found"
warnings for xe_sriov_admin.c and xe_sriov_admin.h from the
igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/xe/xe_sriov_admin.c | 110 +++++++++++++++++++++++++++-------------
 lib/xe/xe_sriov_admin.h |   4 +-
 2 files changed, 79 insertions(+), 35 deletions(-)

diff --git a/lib/xe/xe_sriov_admin.c b/lib/xe/xe_sriov_admin.c
index 2f47d0965..08ef8e60e 100644
--- a/lib/xe/xe_sriov_admin.c
+++ b/lib/xe/xe_sriov_admin.c
@@ -47,9 +47,11 @@ static int ret_from_scanf_items(int ret, int want_items)
 }
 
 /**
- * xe_sriov_admin_is_present - Check if SR-IOV admin sysfs interface is available
+ * xe_sriov_admin_is_present:
  * @pf_fd: PF device file descriptor.
  *
+ * Checks if SR-IOV admin sysfs interface is available.
+ *
  * Returns: true if the PF exposes the SR-IOV admin tree, false otherwise.
  */
 bool xe_sriov_admin_is_present(int pf_fd)
@@ -67,7 +69,7 @@ bool xe_sriov_admin_is_present(int pf_fd)
 }
 
 /**
- * __xe_sriov_admin_set_exec_quantum_ms - Set execution quantum for a VF
+ * __xe_sriov_admin_set_exec_quantum_ms:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @eq_ms:   Execution quantum in milliseconds.
@@ -95,7 +97,7 @@ int __xe_sriov_admin_set_exec_quantum_ms(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_admin_set_exec_quantum_ms - Assert wrapper for setting VF execution quantum
+ * xe_sriov_admin_set_exec_quantum_ms:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @eq_ms:   Execution quantum in milliseconds.
@@ -108,7 +110,7 @@ void xe_sriov_admin_set_exec_quantum_ms(int pf_fd, unsigned int vf_num, uint32_t
 }
 
 /**
- * __xe_sriov_admin_get_exec_quantum_ms - Read execution quantum for a VF
+ * __xe_sriov_admin_get_exec_quantum_ms:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @eq_ms:   Output pointer for the execution quantum (ms).
@@ -140,10 +142,12 @@ int __xe_sriov_admin_get_exec_quantum_ms(int pf_fd, unsigned int vf_num, uint32_
 }
 
 /**
- * xe_sriov_admin_get_exec_quantum_ms - Assert wrapper for reading VF execution quantum
+ * xe_sriov_admin_get_exec_quantum_ms:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  *
+ * Calls __xe_sriov_admin_get_exec_quantum_ms() and asserts on error.
+ *
  * Returns: execution quantum (ms); asserts on error.
  */
 uint32_t xe_sriov_admin_get_exec_quantum_ms(int pf_fd, unsigned int vf_num)
@@ -156,11 +160,13 @@ uint32_t xe_sriov_admin_get_exec_quantum_ms(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * __xe_sriov_admin_set_preempt_timeout_us - Set preemption timeout for a VF
+ * __xe_sriov_admin_set_preempt_timeout_us:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @pt_us:   Preemption timeout in microseconds.
  *
+ * Sets preemption timeout for a VF.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_set_preempt_timeout_us(int pf_fd, unsigned int vf_num, uint32_t pt_us)
@@ -180,10 +186,12 @@ int __xe_sriov_admin_set_preempt_timeout_us(int pf_fd, unsigned int vf_num, uint
 }
 
 /**
- * xe_sriov_admin_set_preempt_timeout_us - Assert wrapper for setting VF preemption timeout
+ * xe_sriov_admin_set_preempt_timeout_us:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @pt_us:   Preemption timeout in microseconds.
+ *
+ * Calls __xe_sriov_admin_set_preempt_timeout_us() and asserts on error.
  */
 void xe_sriov_admin_set_preempt_timeout_us(int pf_fd, unsigned int vf_num, uint32_t pt_us)
 {
@@ -191,11 +199,13 @@ void xe_sriov_admin_set_preempt_timeout_us(int pf_fd, unsigned int vf_num, uint3
 }
 
 /**
- * __xe_sriov_admin_get_preempt_timeout_us - Read preemption timeout for a VF
+ * __xe_sriov_admin_get_preempt_timeout_us:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @pt_us:   Output pointer for preemption timeout (µs).
  *
+ * Reads preemption timeout for a VF.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_get_preempt_timeout_us(int pf_fd, unsigned int vf_num,
@@ -222,10 +232,12 @@ int __xe_sriov_admin_get_preempt_timeout_us(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_admin_get_preempt_timeout_us - Assert wrapper for reading VF preemption timeout
+ * xe_sriov_admin_get_preempt_timeout_us:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  *
+ * Calls __xe_sriov_admin_get_preempt_timeout_us() and asserts on error.
+ *
  * Returns: preemption timeout (µs); asserts on error.
  */
 uint32_t xe_sriov_admin_get_preempt_timeout_us(int pf_fd, unsigned int vf_num)
@@ -237,11 +249,13 @@ uint32_t xe_sriov_admin_get_preempt_timeout_us(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * __xe_sriov_admin_set_sched_priority_string - Set VF priority from string
+ * __xe_sriov_admin_set_sched_priority_string:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @prio:    String value ("low", "normal", "high").
  *
+ * Sets VF priority from string.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_set_sched_priority_string(int pf_fd, unsigned int vf_num,
@@ -265,11 +279,13 @@ int __xe_sriov_admin_set_sched_priority_string(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_admin_set_sched_priority - Set VF scheduling priority
+ * __xe_sriov_admin_set_sched_priority:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @prio:    Priority enum value.
  *
+ * Sets VF scheduling priority.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_set_sched_priority(int pf_fd, unsigned int vf_num,
@@ -281,10 +297,12 @@ int __xe_sriov_admin_set_sched_priority(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_admin_set_sched_priority - Assert wrapper for setting VF priority
+ * xe_sriov_admin_set_sched_priority:
  * @pf_fd:   PF device file descriptor.
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @prio:    Priority enum value.
+ *
+ * Calls __xe_sriov_admin_set_sched_priority() and asserts on error.
  */
 void xe_sriov_admin_set_sched_priority(int pf_fd, unsigned int vf_num,
 				       enum xe_sriov_sched_priority prio)
@@ -293,7 +311,7 @@ void xe_sriov_admin_set_sched_priority(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_admin_get_sched_priority_choice - Read sched_priority tokens
+ * __xe_sriov_admin_get_sched_priority_choice:
  * @pf_fd:   PF device file descriptor
  * @vf_num:  VF index (0 for PF, >0 for VFs).
  * @choice:  Output choice structure with parsed tokens and selected index
@@ -321,12 +339,14 @@ int __xe_sriov_admin_get_sched_priority_choice(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_admin_get_sched_priority - Read VF scheduling priority + mask
+ * __xe_sriov_admin_get_sched_priority:
  * @pf_fd:     PF device file descriptor.
  * @vf_num:    VF index (0 for PF, >0 for VFs).
  * @prio:      Output pointer for the effective priority.
  * @prio_mask: Output mask of allowed priorities.
  *
+ * Reads VF scheduling priority + mask.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_get_sched_priority(int pf_fd, unsigned int vf_num,
@@ -355,11 +375,13 @@ int __xe_sriov_admin_get_sched_priority(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_admin_get_sched_priority - Assert wrapper for reading VF priority
+ * xe_sriov_admin_get_sched_priority:
  * @pf_fd:     PF device file descriptor.
  * @vf_num:    VF index (0 for PF, >0 for VFs).
  * @prio_mask: Output mask of supported priorities.
  *
+ * Calls __xe_sriov_admin_get_sched_priority() and asserts on error.
+ *
  * Returns: effective priority; asserts on error.
  */
 enum xe_sriov_sched_priority
@@ -375,11 +397,11 @@ xe_sriov_admin_get_sched_priority(int pf_fd, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_admin_bulk_set_exec_quantum_ms - Set execution quantum for PF and all VFs
+ * __xe_sriov_admin_bulk_set_exec_quantum_ms:
  * @pf_fd: PF device file descriptor.
  * @eq_ms: Execution quantum in milliseconds.
  *
- * Applies the value to PF and all VFs.
+ * Sets execution quantum for PF and all VFs.
  *
  * Returns: 0 on success or negative errno on error.
  */
@@ -400,9 +422,11 @@ int __xe_sriov_admin_bulk_set_exec_quantum_ms(int pf_fd, uint32_t eq_ms)
 }
 
 /**
- * xe_sriov_admin_bulk_set_exec_quantum_ms - Assert wrapper for bulk execution quantum update
+ * xe_sriov_admin_bulk_set_exec_quantum_ms:
  * @pf_fd: PF device file descriptor.
  * @eq_ms: Execution quantum in milliseconds.
+ *
+ * Calls __xe_sriov_admin_bulk_set_exec_quantum_ms() and asserts on error.
  */
 void xe_sriov_admin_bulk_set_exec_quantum_ms(int pf_fd, uint32_t eq_ms)
 {
@@ -410,11 +434,11 @@ void xe_sriov_admin_bulk_set_exec_quantum_ms(int pf_fd, uint32_t eq_ms)
 }
 
 /**
- * __xe_sriov_admin_bulk_set_preempt_timeout_us - Set preemption timeout for PF and all VFs
+ * __xe_sriov_admin_bulk_set_preempt_timeout_us:
  * @pf_fd: PF device file descriptor.
  * @pt_us: Preemption timeout in microseconds.
  *
- * Applies the value to PF and all VFs.
+ * Sets preemption timeout for PF and all VFs.
  *
  * Returns: 0 on success or negative errno on error.
  */
@@ -435,9 +459,11 @@ int __xe_sriov_admin_bulk_set_preempt_timeout_us(int pf_fd, uint32_t pt_us)
 }
 
 /**
- * xe_sriov_admin_bulk_set_preempt_timeout_us - Assert wrapper for bulk preemption timeout update
+ * xe_sriov_admin_bulk_set_preempt_timeout_us:
  * @pf_fd: PF device file descriptor.
  * @pt_us: Preemption timeout in microseconds.
+ *
+ * Calls __xe_sriov_admin_bulk_set_preempt_timeout_us() and asserts on error.
  */
 void xe_sriov_admin_bulk_set_preempt_timeout_us(int pf_fd, uint32_t pt_us)
 {
@@ -445,10 +471,12 @@ void xe_sriov_admin_bulk_set_preempt_timeout_us(int pf_fd, uint32_t pt_us)
 }
 
 /**
- * __xe_sriov_admin_bulk_set_sched_priority_string - Set scheduling priority for PF and all VFs
+ * __xe_sriov_admin_bulk_set_sched_priority_string:
  * @pf_fd: PF device file descriptor.
  * @prio:  String priority ("low", "normal", "high").
  *
+ * Sets scheduling priority for PF and all VFs.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_bulk_set_sched_priority_string(int pf_fd, const char *prio)
@@ -468,9 +496,11 @@ int __xe_sriov_admin_bulk_set_sched_priority_string(int pf_fd, const char *prio)
 }
 
 /**
- * xe_sriov_admin_bulk_set_sched_priority_string - Assert wrapper for bulk priority update
+ * xe_sriov_admin_bulk_set_sched_priority_string:
  * @pf_fd: PF device file descriptor.
  * @prio:  String priority.
+ *
+ * Calls __xe_sriov_admin_bulk_set_sched_priority_string() and asserts on error.
  */
 void xe_sriov_admin_bulk_set_sched_priority_string(int pf_fd, const char *prio)
 {
@@ -478,10 +508,12 @@ void xe_sriov_admin_bulk_set_sched_priority_string(int pf_fd, const char *prio)
 }
 
 /**
- * __xe_sriov_admin_bulk_set_sched_priority - Set numeric priority for PF and all VFs
+ * __xe_sriov_admin_bulk_set_sched_priority:
  * @pf_fd: PF device file descriptor.
  * @prio:  Enum priority value.
  *
+ * Sets numeric priority for PF and all VFs.
+ *
  * Returns: 0 on success or negative errno on error.
  */
 int __xe_sriov_admin_bulk_set_sched_priority(int pf_fd,
@@ -495,9 +527,11 @@ int __xe_sriov_admin_bulk_set_sched_priority(int pf_fd,
 }
 
 /**
- * xe_sriov_admin_bulk_set_sched_priority - Assert wrapper for bulk priority update
+ * xe_sriov_admin_bulk_set_sched_priority:
  * @pf_fd: PF device file descriptor.
  * @prio:  Enum priority value.
+ *
+ * Calls __xe_sriov_admin_bulk_set_sched_priority() and asserts on error.
  */
 void xe_sriov_admin_bulk_set_sched_priority(int pf_fd,
 					    enum xe_sriov_sched_priority prio)
@@ -506,7 +540,7 @@ void xe_sriov_admin_bulk_set_sched_priority(int pf_fd,
 }
 
 /**
- * __xe_sriov_admin_bulk_set_sched_params - Set scheduling parameters for PF and all VFs
+ * __xe_sriov_admin_bulk_set_sched_params:
  * @pf_fd:  PF device file descriptor.
  * @params: Scheduling parameters to apply.
  *
@@ -548,9 +582,11 @@ int __xe_sriov_admin_bulk_set_sched_params(int pf_fd,
 }
 
 /**
- * xe_sriov_admin_bulk_set_sched_params - Assert wrapper for bulk scheduling params update
+ * xe_sriov_admin_bulk_set_sched_params:
  * @pf_fd:  PF device file descriptor.
  * @params: Scheduling parameters to apply.
+ *
+ * Calls __xe_sriov_admin_bulk_set_sched_params() and asserts on error.
  */
 void xe_sriov_admin_bulk_set_sched_params(int pf_fd,
 					  const struct xe_sriov_sched_params *params)
@@ -559,7 +595,7 @@ void xe_sriov_admin_bulk_set_sched_params(int pf_fd,
 }
 
 /**
- * __xe_sriov_admin_vf_stop - Issue stop command for a VF
+ * __xe_sriov_admin_vf_stop:
  * @pf_fd:  PF device file descriptor.
  * @vf_num: VF index.
  *
@@ -584,9 +620,11 @@ int __xe_sriov_admin_vf_stop(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * xe_sriov_admin_vf_stop - Assert wrapper for VF stop command
+ * xe_sriov_admin_vf_stop:
  * @pf_fd:  PF device file descriptor.
  * @vf_num: VF index.
+ *
+ * Calls __xe_sriov_admin_vf_stop() and asserts on error.
  */
 void xe_sriov_admin_vf_stop(int pf_fd, unsigned int vf_num)
 {
@@ -594,7 +632,7 @@ void xe_sriov_admin_vf_stop(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * __xe_sriov_admin_restore_sched_defaults - Restore scheduling defaults for a VF
+ * __xe_sriov_admin_restore_sched_defaults:
  * @pf_fd:  PF device file descriptor.
  * @vf_num: VF index (0 for PF, >0 for VFs).
  *
@@ -632,9 +670,11 @@ int __xe_sriov_admin_restore_sched_defaults(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * xe_sriov_admin_restore_sched_defaults - Assert wrapper restoring VF defaults
+ * xe_sriov_admin_restore_sched_defaults:
  * @pf_fd:  PF device file descriptor.
  * @vf_num: VF index (0 for PF, >0 for VFs).
+ *
+ * Calls __xe_sriov_admin_restore_sched_defaults() and asserts on error.
  */
 void xe_sriov_admin_restore_sched_defaults(int pf_fd, unsigned int vf_num)
 {
@@ -642,7 +682,7 @@ void xe_sriov_admin_restore_sched_defaults(int pf_fd, unsigned int vf_num)
 }
 
 /**
- * __xe_sriov_admin_bulk_restore_sched_defaults - Restore scheduling defaults for PF and all VFs
+ * __xe_sriov_admin_bulk_restore_sched_defaults:
  * @pf_fd: PF device file descriptor.
  *
  * Resets PF and all VFs to driver default scheduling parameters.
@@ -677,8 +717,10 @@ int __xe_sriov_admin_bulk_restore_sched_defaults(int pf_fd)
 }
 
 /**
- * xe_sriov_admin_bulk_restore_sched_defaults - Assert wrapper restoring defaults on PF and all VFs
+ * xe_sriov_admin_bulk_restore_sched_defaults:
  * @pf_fd: PF device file descriptor.
+ *
+ * Calls __xe_sriov_admin_bulk_restore_sched_defaults() and asserts on error.
  */
 void xe_sriov_admin_bulk_restore_sched_defaults(int pf_fd)
 {
@@ -686,7 +728,7 @@ void xe_sriov_admin_bulk_restore_sched_defaults(int pf_fd)
 }
 
 /**
- * xe_sriov_admin_exit_cleanup_restore_sched_defaults - Best-effort SR-IOV defaults restore callback
+ * xe_sriov_admin_exit_cleanup_restore_sched_defaults:
  * @pf_fd: PF device file descriptor
  * @sig: Exit signal number, or 0 on normal exit
  * @user_data: Unused
diff --git a/lib/xe/xe_sriov_admin.h b/lib/xe/xe_sriov_admin.h
index 6d482f8bf..60b9775d1 100644
--- a/lib/xe/xe_sriov_admin.h
+++ b/lib/xe/xe_sriov_admin.h
@@ -14,11 +14,13 @@
 struct igt_sysfs_choice;
 
 /**
- * struct xe_sriov_sched_params - Scheduling parameters for a function
+ * xe_sriov_sched_params:
  * @exec_quantum_ms: Execution quantum in milliseconds
  * @preempt_timeout_us: Preemption timeout in microseconds
  * @priority: Scheduling priority
  *
+ * Scheduling parameters for a function.
+ *
  * Zero @exec_quantum_ms or zero @preempt_timeout_us means infinity, which is
  * only valid together with %XE_SRIOV_SCHED_PRIORITY_LOW. Use
  * xe_sriov_admin_bulk_restore_sched_defaults() to return to that state.
-- 
2.53.0

