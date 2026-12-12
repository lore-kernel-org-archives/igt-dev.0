Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE630606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F4hX1MPW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6EAC110E0F9;
	Sat, 12 Dec 2026 18:06:56 +0000 (UTC)
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com
 [209.85.128.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E9E3710E196
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:50 +0000 (UTC)
Received: by mail-wm1-f45.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso14069725e9.2
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098449; x=1797703249; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pH9aQqZclVZBa5Q6tmEQi5gW32csifRCoEnLeUhg4Ng=;
 b=F4hX1MPWxQgRlxU71fod7ZGnKia8DOz7cZcPZKQE+YhHpEQtib55kCT7veTuOFBNYO
 lRu5a1MoDq2txMfuG7iIX6B6jCL8P4ITLiSZfZixaXd8wv8GZzGfzDOqxKBL48zNZvvL
 vkmUp4afLbkGXXfcswZhyL9AjO/twdUZCFD9P7CT8/aIjh/sa+ONiTWaFvx1pONNs0UN
 XunCFD5OD9E6Ca5hNrEwlz/U7gDawYl5OhDI6ScO0wPxVgYJ36vPWA1GMJQ4s6IqxWU+
 /U8NmEqOrmzpDvsLHmqSdy61a5JENOmDrsItBL8p9ZzpIhGX9x6siIRmgFlwJLWlxfTs
 676A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098449; x=1797703249;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pH9aQqZclVZBa5Q6tmEQi5gW32csifRCoEnLeUhg4Ng=;
 b=lwjSr7Su25RQ6u+OKa2gM2NjIe3Q5HrGv5btwQgHO8PRtMdUEcv9I6p5iky3bzarOG
 OAv2UQrJKucuD2J0QDhHPCQXKzBvVbSybLEGcVtgPsOqyxbQjZmD3IiMO8gQ+/oG7UlD
 hNbjkpmmeelpR30IE3JQiHOhOfHN1QpVFYmul95GhRF3UUKERO1pe9Nbp3aNth2xsrGw
 RcH2Y48VO+L1mrhimfue5pUVQKePlomIEupg2ZRbkLRid2HY8FdmYx2StiqX+VDmsLlx
 9Kaazflpure7R30OETPIAD/V4MOPgw1MQxx4P27CscG8eOk5qNTcwWuPkLc/LLrUN/E3
 rjjw==
X-Gm-Message-State: APuU4Z9iIYwUb1G/BEpMxB6UHHomljSH4+pJ5eXCe33i7ukJfKK7bW2o
 q6YYL7jDw2etvz/1t+nMGC9Px8h4PQxFoGDhcX+WryDi483sugMOOVMm9Z5A0lv1vSI=
X-Gm-Gg: AZFdTZcOcerKMnG5fDgvJswREjv9bWa94J10DvOSJTj4mMyFtA4vQcjk2VRkx1U0dR1
 Unlbe2EWwzrXG+9qXU9HJfgqXx6VwDWWAnKU7hMcdtxiGMR6m+HJtlnsHX46F24RDMWuyYq7GlQ
 yK02Dfx1yjMXGZfHnbKaRIk2uwDtRPAepBVf6l3YnjBhK2qU6hGU+eH2hQfdVmo5+WklNGT1pI7
 jQqc+kwmslNOCx6WIm+CNHdUByuCXpJSvJFIb0Sv9a1QZkicntbPT8U1twbnRecaI/+ceOIuSk9
 QJBIy3Fk7VdUImQAV3pYxyMDiiH9ZWmXXU+/qOeawA84Xl72y7XAVR15UvLOl7lAjEg9elLDkCh
 nXXJBIKruEaqaT5jVSLHcc/0S7QtxZBiwSKLCg4eRie4GFD3rR+aT5NLC5spQrM2X1ZhchEZVpb
 3pl5vQhStqb+UxTogRloaWbsngGce2XjIj9D05uJ7PVL8m/QuGVCgBaWY1oIV+roB+nkVWBoXPS
 QWHO7cJPZu88zAATKSETnOAmwL27iMQYAMt//TnyOAr4OdXldKhEIErHo6lAuZ8tiUoBilb2+AN
 LQD4vCQIb3/f20RvAvIHVASKzjgMVdDi49S7LJ+08+hArTmARMaW3h0c2WqhxvU0Ww4QlXKjvnG
 TDVV2ezJAZATr8HrsoC48YbCzgo6BpiIrkg==
X-Received: by 2002:a05:600c:5397:b0:4bc:9068:fc5a with SMTP id
 5b1f17b1804b1-4bc9068fde4mr156805e9.19.1797098448987; 
 Sat, 12 Dec 2026 10:00:48 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:48 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 03/20] lib/xe/xe_sriov_provisioning: Convert doc
 comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:34 +0000
Message-ID: <20261212175952.61212-4-lmamrikishvili01@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
References: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The doc comments in xe_sriov_provisioning.c and xe_sriov_provisioning.h
use kernel-doc syntax ("name - short description"), which gtk-doc can't
parse, and building docs reports "Symbol name not found at the start of
the comment block" for them. Convert them to the gtk-doc layout: symbol
line, parameters, description, then Returns.

While at it:
- xe_sriov_shared_res_to_string() documented @key instead of @res
- xe_sriov_require_default_scheduling_attributes() documented @pf_fd
  instead of @pf
- the prototypes in xe_sriov_provisioning.h for
  xe_sriov_is_shared_res_provisionable(),
  xe_sriov_sched_priority_to_string() and
  xe_sriov_sched_priority_from_string() named their parameters gt and
  value, while the definitions use gt_num and prio; rename them to match

gtk-doc also picks up the forward declaration of struct
xe_sriov_provisioned_range in xe_sriov_debugfs.h and reports missing
field descriptions for it. Hide it with __GTK_DOC_IGNORE__, as
igt_core.h does for struct option.

No functional changes. This removes all "Symbol name not found" warnings
for xe_sriov_provisioning.c and xe_sriov_provisioning.h from the
igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/xe/xe_sriov_debugfs.h      |   2 +
 lib/xe/xe_sriov_provisioning.c | 102 +++++++++++++++++++++------------
 lib/xe/xe_sriov_provisioning.h |  23 ++++----
 3 files changed, 80 insertions(+), 47 deletions(-)

diff --git a/lib/xe/xe_sriov_debugfs.h b/lib/xe/xe_sriov_debugfs.h
index 989c937a7..d203cef86 100644
--- a/lib/xe/xe_sriov_debugfs.h
+++ b/lib/xe/xe_sriov_debugfs.h
@@ -7,7 +7,9 @@
 #define __XE_SRIOV_DEBUGFS_H__
 
 enum xe_sriov_shared_res;
+#ifndef __GTK_DOC_IGNORE__ /* gtkdoc wants to document this forward decl */
 struct xe_sriov_provisioned_range;
+#endif
 
 int xe_sriov_pf_debugfs_attr_open(int pf, unsigned int vf_num, unsigned int gt_num,
 				  const char *attr, int mode);
diff --git a/lib/xe/xe_sriov_provisioning.c b/lib/xe/xe_sriov_provisioning.c
index f8dda09fb..f14cee9ab 100644
--- a/lib/xe/xe_sriov_provisioning.c
+++ b/lib/xe/xe_sriov_provisioning.c
@@ -20,7 +20,7 @@
 
 /**
  * xe_sriov_shared_res_to_string:
- * @key: The shared resource of type enum xe_sriov_shared_res
+ * @res: The shared resource of type enum xe_sriov_shared_res
  *
  * Converts a shared resource enum to its corresponding string
  * representation. It is useful for logging and debugging purposes.
@@ -91,7 +91,7 @@ static int append_range(struct xe_sriov_provisioned_range **ranges,
 }
 
 /**
- * xe_sriov_find_ggtt_provisioned_pte_offsets - Find GGTT provisioned PTE offsets
+ * xe_sriov_find_ggtt_provisioned_pte_offsets:
  * @pf_fd: File descriptor for the Physical Function
  * @tile: Tile id
  * @mmio: Pointer to the MMIO structure
@@ -107,7 +107,7 @@ static int append_range(struct xe_sriov_provisioned_range **ranges,
  * The ranges are dynamically allocated and must be freed by the caller.
  * The start and end offsets in each range are inclusive.
  *
- * Returns 0 on success, or a negative error code on failure.
+ * Returns: 0 on success, or a negative error code on failure.
  */
 int xe_sriov_find_ggtt_provisioned_pte_offsets(int pf_fd, uint8_t tile, struct xe_mmio *mmio,
 					       struct xe_sriov_provisioned_range **ranges,
@@ -190,7 +190,7 @@ const char *xe_sriov_shared_res_attr_name(enum xe_sriov_shared_res res,
 }
 
 /**
- * __xe_sriov_pf_get_shared_res_attr - Read shared resource attribute
+ * __xe_sriov_pf_get_shared_res_attr:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based) or 0 for PF
@@ -215,12 +215,14 @@ int __xe_sriov_pf_get_shared_res_attr(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * xe_sriov_pf_get_shared_res_attr - Read shared resource attribute
+ * xe_sriov_pf_get_shared_res_attr:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  *
+ * Reads shared resource attribute.
+ *
  * A throwing version of __xe_sriov_pf_get_shared_res_attr().
  * Instead of returning an error code, it returns the quota value and asserts
  * in case of an error.
@@ -240,7 +242,7 @@ uint64_t xe_sriov_pf_get_shared_res_attr(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * __xe_sriov_pf_set_shared_res_attr - Set a shared resource attribute
+ * __xe_sriov_pf_set_shared_res_attr:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based) or 0 for PF
@@ -264,13 +266,15 @@ int __xe_sriov_pf_set_shared_res_attr(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * xe_sriov_pf_set_shared_res_attr - Set the shared resource attribute value
+ * xe_sriov_pf_set_shared_res_attr:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  * @value: Value to set
  *
+ * Sets the shared resource attribute value
+ *
  * A throwing version of __xe_sriov_pf_set_shared_res_attr().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -282,7 +286,7 @@ void xe_sriov_pf_set_shared_res_attr(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * xe_sriov_is_shared_res_provisionable - Check if a shared resource is provisionable
+ * xe_sriov_is_shared_res_provisionable:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @gt_num: GT number
@@ -303,14 +307,14 @@ bool xe_sriov_is_shared_res_provisionable(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * __xe_sriov_pf_get_provisioned_quota - Get VF's provisioned quota.
+ * __xe_sriov_pf_get_provisioned_quota:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based)
  * @gt_num: GT number
  * @value: Pointer to store the read value
  *
- * Gets VF's provisioning value for the specified shared resource @res,
+ * Reads VF's provisioning value for the specified shared resource @res,
  * VF number @vf_num and GT number @gt_num.
  *
  * Return: 0 on success, negative error code on failure.
@@ -336,12 +340,14 @@ int __xe_sriov_pf_get_provisioned_quota(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * xe_sriov_pf_get_provisioned_quota - Get VF's provisioned quota.
+ * xe_sriov_pf_get_provisioned_quota:
  * @pf: PF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @vf_num: VF number (1-based)
  * @gt_num: GT number
  *
+ * Reads VF's provisioned quota.
+ *
  * A throwing version of __xe_sriov_pf_get_provisioned_quota().
  * Instead of returning an error code, it returns the quota value and asserts
  * in case of an error.
@@ -360,7 +366,7 @@ uint64_t xe_sriov_pf_get_provisioned_quota(int pf, enum xe_sriov_shared_res res,
 }
 
 /**
- * __xe_sriov_get_exec_quantum_ms - Read the execution quantum in milliseconds for a given VF
+ * __xe_sriov_get_exec_quantum_ms:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -378,11 +384,14 @@ int __xe_sriov_get_exec_quantum_ms(int pf, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_get_exec_quantum_ms - Get the execution quantum in milliseconds for a given VF
+ * xe_sriov_get_exec_quantum_ms:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  *
+ * Reads the execution quantum in milliseconds for the given PF device @pf,
+ * VF number @vf_num on GT @gt_num.
+ *
  * A throwing version of __xe_sriov_get_exec_quantum_ms().
  * Instead of returning an error code, it returns the value read and
  * asserts in case of an error.
@@ -400,7 +409,7 @@ uint32_t xe_sriov_get_exec_quantum_ms(int pf, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_set_exec_quantum_ms - Set the execution quantum in milliseconds for a given VF
+ * __xe_sriov_set_exec_quantum_ms:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -418,12 +427,15 @@ int __xe_sriov_set_exec_quantum_ms(int pf, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_set_exec_quantum_ms - Set the execution quantum in milliseconds for a given VF
+ * xe_sriov_set_exec_quantum_ms:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  * @value: Value to set
  *
+ * Sets the execution quantum in milliseconds for the given PF device @pf,
+ * VF number @vf_num on GT @gt_num.
+ *
  * A throwing version of __xe_sriov_set_exec_quantum_ms().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -434,7 +446,7 @@ void xe_sriov_set_exec_quantum_ms(int pf, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_get_preempt_timeout_us - Get the preemption timeout in microseconds for a given VF
+ * __xe_sriov_get_preempt_timeout_us:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -452,11 +464,14 @@ int __xe_sriov_get_preempt_timeout_us(int pf, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_get_preempt_timeout_us - Get the preemption timeout in microseconds for a given VF
+ * xe_sriov_get_preempt_timeout_us:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  *
+ * Reads the preemption timeout in microseconds for the given PF device @pf,
+ * VF number @vf_num on GT @gt_num.
+ *
  * A throwing version of __xe_sriov_get_preempt_timeout_us().
  * Instead of returning an error code, it returns the value read and
  * asserts in case of an error.
@@ -475,7 +490,7 @@ uint32_t xe_sriov_get_preempt_timeout_us(int pf, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_set_preempt_timeout_us - Set the preemption timeout in microseconds for a given VF
+ * __xe_sriov_set_preempt_timeout_us:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -493,12 +508,15 @@ int __xe_sriov_set_preempt_timeout_us(int pf, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_set_preempt_timeout_us - Set the preemption timeout in microseconds for a given VF
+ * xe_sriov_set_preempt_timeout_us:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  * @value: Value to set
  *
+ * Set the preemption timeout in microseconds for a given PF device @pf,
+ * VF number @vf_num on GT @gt_num.
+ *
  * A throwing version of __xe_sriov_set_preempt_timeout_us().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -509,7 +527,7 @@ void xe_sriov_set_preempt_timeout_us(int pf, unsigned int vf_num,
 }
 
 /**
- * __xe_sriov_get_engine_reset - Get the engine reset policy status for a given GT
+ * __xe_sriov_get_engine_reset:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  * @value: Pointer to store the read engine reset policy status
@@ -524,10 +542,12 @@ int __xe_sriov_get_engine_reset(int pf, unsigned int gt_num, bool *value)
 }
 
 /**
- * xe_sriov_get_engine_reset - Get the engine reset policy status for a given GT
+ * xe_sriov_get_engine_reset:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  *
+ * Reads the engine reset policy status for a given GT.
+ *
  * A throwing version of __xe_sriov_get_engine_reset().
  * Instead of returning an error code, it returns the engine reset status
  * and asserts in case of an error.
@@ -545,7 +565,7 @@ bool xe_sriov_get_engine_reset(int pf, unsigned int gt_num)
 }
 
 /**
- * __xe_sriov_set_engine_reset - Set the engine reset policy for a given GT
+ * __xe_sriov_set_engine_reset:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  * @value: Engine reset policy status to set
@@ -560,11 +580,13 @@ int __xe_sriov_set_engine_reset(int pf, unsigned int gt_num, bool value)
 }
 
 /**
- * xe_sriov_set_engine_reset - Set the engine reset policy for a given GT
+ * xe_sriov_set_engine_reset:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  * @value: Engine reset policy status to set
  *
+ * Sets the engine reset policy for a given GT.
+ *
  * A throwing version of __xe_sriov_set_engine_reset().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -574,7 +596,7 @@ void xe_sriov_set_engine_reset(int pf, unsigned int gt_num, bool value)
 }
 
 /**
- * __xe_sriov_set_sched_if_idle - Set the scheduling if idle policy status for a given GT
+ * __xe_sriov_set_sched_if_idle:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  * @value: Scheduling if idle policy status to set
@@ -589,11 +611,13 @@ int __xe_sriov_set_sched_if_idle(int pf, unsigned int gt_num, bool value)
 }
 
 /**
- * xe_sriov_set_sched_if_idle - Set the scheduling if idle status policy for a given GT
+ * xe_sriov_set_sched_if_idle:
  * @pf: PF device file descriptor
  * @gt_num: GT number
  * @value: Scheduling if idle policy status to set
  *
+ * Sets the scheduling if idle status policy for a given GT.
+ *
  * A throwing version of __xe_sriov_set_sched_if_idle().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -612,7 +636,7 @@ _Static_assert(ARRAY_SIZE(xe_sriov_sched_priority_str) == (XE_SRIOV_SCHED_PRIORI
 	       "sched priority table must cover 0..HIGH");
 
 /**
- * xe_sriov_sched_priority_to_string - Convert scheduling priority enum to string
+ * xe_sriov_sched_priority_to_string:
  * @prio: SR-IOV scheduling priority value
  *
  * Converts an enumeration value of type &enum xe_sriov_sched_priority
@@ -634,7 +658,7 @@ const char *xe_sriov_sched_priority_to_string(enum xe_sriov_sched_priority prio)
 }
 
 /**
- * xe_sriov_sched_priority_from_string - Parse scheduling priority from string
+ * xe_sriov_sched_priority_from_string:
  * @s: NUL-terminated string to parse
  * @prio: Output pointer to store parsed enum value
  *
@@ -660,7 +684,7 @@ int xe_sriov_sched_priority_from_string(const char *s,
 }
 
 /**
- * xe_sriov_sched_priority_choice_to_mask - Map parsed sysfs choice to mask + selection
+ * xe_sriov_sched_priority_choice_to_mask:
  * @choice: Parsed choice (tokens + selected index)
  * @mask: Output bitmask of known priorities present in @choice
  * @selected_idx: Output selected priority index in the known-name table, or -1
@@ -683,7 +707,7 @@ int xe_sriov_sched_priority_choice_to_mask(const struct igt_sysfs_choice *choice
 }
 
 /**
- * xe_sriov_sched_priority_mask_to_string - Format priority mask as text
+ * xe_sriov_sched_priority_mask_to_string:
  * @buf: Output buffer.
  * @buf_sz: Size of @buf.
  * @mask: Priority bitmask.
@@ -705,7 +729,7 @@ int xe_sriov_sched_priority_mask_to_string(char *buf, size_t buf_sz,
 }
 
 /**
- * __xe_sriov_get_sched_priority - Get the scheduling priority for a given VF
+ * __xe_sriov_get_sched_priority:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -736,11 +760,14 @@ int __xe_sriov_get_sched_priority(int pf, unsigned int vf_num,
 }
 
 /**
- * xe_sriov_get_sched_priority - Get the scheduling priority for a given VF
+ * xe_sriov_get_sched_priority:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  *
+ * Reads the scheduling priority for the given PF device @pf,
+ * VF number @vf_num on GT @gt_num.
+ *
  * A throwing version of __xe_sriov_get_sched_priority().
  * Instead of returning an error code, it returns the scheduling priority
  * and asserts in case of an error.
@@ -759,7 +786,7 @@ xe_sriov_get_sched_priority(int pf, unsigned int vf_num, unsigned int gt_num)
 }
 
 /**
- * __xe_sriov_set_sched_priority - Set the scheduling priority for a given VF
+ * __xe_sriov_set_sched_priority:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
@@ -776,12 +803,14 @@ int __xe_sriov_set_sched_priority(int pf, unsigned int vf_num, unsigned int gt_n
 }
 
 /**
- * xe_sriov_set_sched_priority - Set the scheduling priority for a given VF
+ * xe_sriov_set_sched_priority:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based) or 0 for PF
  * @gt_num: GT number
  * @value: Scheduling priority to set (enum xe_sriov_sched_priority)
  *
+ * Sets the scheduling priority for a given VF
+ *
  * A throwing version of __xe_sriov_set_sched_priority().
  * Instead of returning an error code, it asserts in case of an error.
  */
@@ -792,8 +821,8 @@ void xe_sriov_set_sched_priority(int pf, unsigned int vf_num, unsigned int gt_nu
 }
 
 /**
- * xe_sriov_require_default_scheduling_attributes - Ensure default SR-IOV scheduling attributes
- * @pf_fd: PF device file descriptor
+ * xe_sriov_require_default_scheduling_attributes:
+ * @pf: PF device file descriptor
  *
  * Skips the current test if non-default SR-IOV scheduling attributes are set.
  *
@@ -831,8 +860,7 @@ void xe_sriov_require_default_scheduling_attributes(int pf)
 }
 
 /**
- * xe_sriov_disable_vfs_restore_auto_provisioning - Disable all VFs and
- * request PF to restore its default auto-provisioning state.
+ * xe_sriov_disable_vfs_restore_auto_provisioning:
  * @pf: PF device file descriptor.
  *
  * Convenience wrapper combining igt_sriov_disable_vfs() and
diff --git a/lib/xe/xe_sriov_provisioning.h b/lib/xe/xe_sriov_provisioning.h
index 6661b33cc..319ba7fd9 100644
--- a/lib/xe/xe_sriov_provisioning.h
+++ b/lib/xe/xe_sriov_provisioning.h
@@ -12,7 +12,7 @@ struct xe_mmio;
 struct igt_sysfs_choice;
 
 /**
- * enum xe_sriov_shared_res - Shared resource types
+ * xe_sriov_shared_res:
  * @XE_SRIOV_SHARED_RES_CONTEXTS: Contexts
  * @XE_SRIOV_SHARED_RES_DOORBELLS: Doorbells
  * @XE_SRIOV_SHARED_RES_GGTT: GGTT (Global Graphics Translation Table)
@@ -29,12 +29,14 @@ enum xe_sriov_shared_res {
 };
 
 /**
- * XE_SRIOV_SHARED_RES_NUM - Number of shared resource types
+ * XE_SRIOV_SHARED_RES_NUM:
+ *
+ * Number of shared resource types.
  */
 #define XE_SRIOV_SHARED_RES_NUM (XE_SRIOV_SHARED_RES_LMEM + 1)
 
 /**
- * xe_sriov_for_each_shared_res - Iterate over all shared resource types
+ * xe_sriov_for_each_shared_res:
  * @res: Loop counter variable of type `enum xe_sriov_shared_res`
  *
  * Iterates over each shared resource type defined in the `enum xe_sriov_shared_res`.
@@ -43,8 +45,7 @@ enum xe_sriov_shared_res {
 	for ((res) = 0; (res) < XE_SRIOV_SHARED_RES_NUM; (res)++)
 
 /**
- * xe_sriov_for_each_provisionable_shared_res - Iterate over provisionable shared
- * resource types
+ * xe_sriov_for_each_provisionable_shared_res:
  * @res: Loop counter variable of type `enum xe_sriov_shared_res`
  * @pf: PF device file descriptor of type int
  * @gt: GT number of type unsigned int
@@ -57,7 +58,7 @@ enum xe_sriov_shared_res {
 		for_if(xe_sriov_is_shared_res_provisionable((pf), (res), (gt)))
 
 /**
- * enum xe_sriov_sched_priority - SR-IOV scheduling priorities
+ * xe_sriov_sched_priority:
  * @XE_SRIOV_SCHED_PRIORITY_LOW: Schedule VF only if it has active work and
  *                               VF-State is VF_STATE_RUNNING. This is the
  *                               default value.
@@ -69,6 +70,7 @@ enum xe_sriov_shared_res {
  *                                current active time-slice completes. VF is
  *                                scheduled only if it has work and VF-State is
  *                                VF_STATE_RUNNING.
+ * SR-IOV scheduling priorities.
  */
 enum xe_sriov_sched_priority {
 	XE_SRIOV_SCHED_PRIORITY_LOW,
@@ -85,7 +87,7 @@ enum xe_sriov_sched_priority {
 	 XE_SRIOV_SCHED_PRIORITY_MASK_HIGH)
 
 /**
- * struct xe_sriov_provisioned_range - Provisioned range for a Virtual Function (VF)
+ * xe_sriov_provisioned_range:
  * @vf_id: The ID of the VF
  * @start: The inclusive start of the provisioned range
  * @end: The inclusive end of the provisioned range
@@ -100,7 +102,8 @@ struct xe_sriov_provisioned_range {
 };
 
 const char *xe_sriov_shared_res_to_string(enum xe_sriov_shared_res res);
-bool xe_sriov_is_shared_res_provisionable(int pf, enum xe_sriov_shared_res res, unsigned int gt);
+bool xe_sriov_is_shared_res_provisionable(int pf, enum xe_sriov_shared_res res,
+					  unsigned int gt_num);
 int xe_sriov_find_ggtt_provisioned_pte_offsets(int pf_fd, uint8_t tile, struct xe_mmio *mmio,
 					       struct xe_sriov_provisioned_range **ranges,
 					       unsigned int *nr_ranges);
@@ -145,8 +148,8 @@ int __xe_sriov_set_engine_reset(int pf, unsigned int gt_num, bool value);
 void xe_sriov_set_engine_reset(int pf, unsigned int gt_num, bool value);
 int __xe_sriov_set_sched_if_idle(int pf, unsigned int gt_num, bool value);
 void xe_sriov_set_sched_if_idle(int pf, unsigned int gt_num, bool value);
-const char *xe_sriov_sched_priority_to_string(enum xe_sriov_sched_priority value);
-int xe_sriov_sched_priority_from_string(const char *s, enum xe_sriov_sched_priority *value);
+const char *xe_sriov_sched_priority_to_string(enum xe_sriov_sched_priority prio);
+int xe_sriov_sched_priority_from_string(const char *s, enum xe_sriov_sched_priority *prio);
 int xe_sriov_sched_priority_choice_to_mask(const struct igt_sysfs_choice *choice,
 					   unsigned int *mask, int *selected_idx);
 int xe_sriov_sched_priority_mask_to_string(char *buf, size_t buf_sz,
-- 
2.53.0

