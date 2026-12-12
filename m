Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F211606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N63zIHDR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA13B10E196;
	Sat, 12 Dec 2026 18:03:56 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E936D10E272
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:53 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4bc2a925194so14789485e9.3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098452; x=1797703252; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+90RAgpIf/7Y/xSVjmPEliax4T4HQRFLLGWWjC79cO8=;
 b=N63zIHDR750EjGFzMxULrHsMjf/9o34jYpgw32ltOW2jlZJhCiUBTXzlhDOUdJAXsW
 Ssm/IDOs2jYkTM5ctk353rslCBINe5wl3zmNmW48uQJyqRGQFe4Pm1KcetlGIJ4jiX1I
 zOtHuRSZ8l1W9WccFzPznbGi0CCgC+9m+UJN3K4Ljr4Bq9jCKNAfoWB3LaWUOnp5uJC2
 azOZNvhj2uIWQ+ltMFGBGRZk3sSU9JbJETrvuFx/+Vk2lY6qfDY8TqBZnybZAqW0PqPj
 cRXxyxqfPOO7Joc2UITGiK26doufPFEHENmpy8yfLvMcUtmQXakp0pUesgCfPdNOSnBV
 4MWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098452; x=1797703252;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+90RAgpIf/7Y/xSVjmPEliax4T4HQRFLLGWWjC79cO8=;
 b=x8+OnremE7qEprcHNw5OlJZ+/iRIyKOTtNnkvzX/sIBBfDDX/tR9DhW0LIFrBf4CYw
 mTfWk//cfR7iwTlLUFW+VyLtKbrv3iyrhnVTfSoa0Wg9fXhqudd2Cciyf53viDZp+jna
 Z50/KNQBIkJ4pRcKth4F9zVYjmMCz8fdZ8NjUUdTmRN5G15xO/g6Qp5Z95mH1XK17Wxt
 qlFT0wVZpPO/mHQI0uuKKi+RkdRukjn37GvFSQghZgZpzwV6p6PGXGdvpaC6gwkIHNh2
 viZaF+pqmM1cjmUXbculp5AybBVVyaaiG5Tz18FVSN3L3Vk8IQLPaJ30StgILeXa+fYE
 3TlA==
X-Gm-Message-State: APuU4Z/e1O4skjlNo7m46bVJlr58mwWpE4QQr+inI/dOmkISVMDdZWjH
 XliVjyLmZO+5ecr74YXzxU/tq+HjYvPoZynl3jFw4xqLd+JgGjeKEDtgYIvx3BBWGew=
X-Gm-Gg: AZFdTZdyfvkEylj3rqysBzuLfkgUR0buXardmuEKnxemXURCPOn2HJHVtoRH6VYnvYG
 jVsS42TuYAiIEdOY4BYHcI/KOiV+5/nG1LKDSYmRXUAdCqUeR5fdP9jdGalw0QYvy8t/PrdBCCT
 E3IwJgnLdCbr9PocsA9+2k/vj/BWMafExPYKUDZIEbFT0c4QF2rueY9mfBGVSNcMBmB11YJxJBB
 ps5liPcWCq2z6npdASwTzTULSAuGXcOUnHNRXsnqVbMCqIs5unvw5blPxWwT24/LMnYg+iLqg2P
 Lau+DRdPtJX1A7F70/p0FfHN0d9y+XfSKhIBeeeNYU4iJzuk2z73+T3bZkGZthWzrONIeVOVbcA
 0/Cf0HKXKtNquUdNlP7aDeY4IKSoyTByaico4Fh5f6WD88pU6/ccrLAhbOispYgm+UsoQFYcgp2
 G8YRrBq9lbZwxJYs5xo6Fg9a7O5EkXWzAfWR68nWeiGtJMizG+0225iRVIXpmJUU0FnDaoptzGF
 PDXO+n7OyTtXsVSP9+2VKmz225gWf5BqGmxcA+NCc1PmTDFxCLhbT3Av41ZP1TfLT5SrxRgCTFs
 fSzNbFqonsTORCSddcVzYpAx4aUZerd1zDUTsHeoYdzFrWN3KYX9dcXt+YYEnBOA092alkpYbDp
 UCoBwdKx2Cx7LcGecUbJ0oPR9+XCuf5kdeQ==
X-Received: by 2002:a05:600c:470d:b0:4bc:2b82:cf2c with SMTP id
 5b1f17b1804b1-4bc368c8ddcmr30560455e9.28.1797098452184; 
 Sat, 12 Dec 2026 10:00:52 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:51 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 05/20] lib/xe/xe_sriov_debugfs: Convert doc comments to
 gtk-doc format
Date: Sat, 12 Dec 2026 17:59:36 +0000
Message-ID: <20261212175952.61212-6-lmamrikishvili01@gmail.com>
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

The doc comments in xe_sriov_debugfs.c use kernel-doc syntax ("name -
short description"), which gtk-doc can't parse, and building docs
reports "Symbol name not found at the start of the comment block" for
them. Convert them to the gtk-doc layout: symbol line, parameters,
description, then Returns. Drop short descriptions that only repeat the
long description.

While at it:
- xe_sriov_vf_debugfs_get_selfconfig() documented @pf instead of @vf

No functional changes. This removes all "Symbol name not found" warnings
for xe_sriov_debugfs.c from the igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/xe/xe_sriov_debugfs.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/lib/xe/xe_sriov_debugfs.c b/lib/xe/xe_sriov_debugfs.c
index a8514a98f..bbf5928bd 100644
--- a/lib/xe/xe_sriov_debugfs.c
+++ b/lib/xe/xe_sriov_debugfs.c
@@ -460,7 +460,7 @@ int xe_sriov_pf_debugfs_read_check_ranges(int pf_fd, enum xe_sriov_shared_res re
 	}
 
 /**
- * __xe_sriov_pf_debugfs_get_u32 - Get a 32-bit unsigned integer from debugfs
+ * __xe_sriov_pf_debugfs_get_u32:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -474,7 +474,7 @@ int xe_sriov_pf_debugfs_read_check_ranges(int pf_fd, enum xe_sriov_shared_res re
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint32_t *, get_u32, __igt_sysfs_get_u32)
 
 /**
- * __xe_sriov_pf_debugfs_set_u32 - Set a 32-bit unsigned integer in debugfs
+ * __xe_sriov_pf_debugfs_set_u32:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -488,7 +488,7 @@ DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint32_t *, get_u32, __igt_sysfs_get_u32)
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint32_t, set_u32, __igt_sysfs_set_u32)
 
 /**
- * __xe_sriov_pf_debugfs_get_u64 - Get a 64-bit unsigned integer from debugfs
+ * __xe_sriov_pf_debugfs_get_u64:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -502,7 +502,7 @@ DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint32_t, set_u32, __igt_sysfs_set_u32)
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint64_t *, get_u64, __igt_sysfs_get_u64)
 
 /**
- * __xe_sriov_pf_debugfs_set_u64 - Set a 64-bit unsigned integer in debugfs
+ * __xe_sriov_pf_debugfs_set_u64:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -516,7 +516,7 @@ DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint64_t *, get_u64, __igt_sysfs_get_u64)
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint64_t, set_u64, __igt_sysfs_set_u64)
 
 /**
- * __xe_sriov_pf_debugfs_get_boolean - Get a boolean value from debugfs
+ * __xe_sriov_pf_debugfs_get_boolean:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -530,7 +530,7 @@ DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(uint64_t, set_u64, __igt_sysfs_set_u64)
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(bool *, get_boolean, __igt_sysfs_get_boolean)
 
 /**
- * __xe_sriov_pf_debugfs_set_boolean - Set a boolean value in debugfs
+ * __xe_sriov_pf_debugfs_set_boolean:
  * @pf: PF device file descriptor
  * @vf_num: VF number
  * @gt_num: GT number
@@ -544,7 +544,7 @@ DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(bool *, get_boolean, __igt_sysfs_get_boolean)
 DEFINE_XE_SRIOV_PF_DEBUGFS_FUNC(bool, set_boolean, __igt_sysfs_set_boolean)
 
 /**
- * __xe_sriov_vf_debugfs_get_selfconfig - Read VF's configuration data.
+ * __xe_sriov_vf_debugfs_get_selfconfig:
  * @vf: VF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @gt_num: GT number
@@ -599,11 +599,13 @@ int __xe_sriov_vf_debugfs_get_selfconfig(int vf, enum xe_sriov_shared_res res,
 }
 
 /**
- * xe_sriov_vf_debugfs_get_selfconfig - Read VF's configuration data.
- * @pf: PF device file descriptor
+ * xe_sriov_vf_debugfs_get_selfconfig:
+ * @vf: VF device file descriptor
  * @res: Shared resource type (see enum xe_sriov_shared_res)
  * @gt_num: GT number
  *
+ * Reads VF's configuration data.
+ *
  * A throwing version of __xe_sriov_vf_debugfs_get_selfconfig().
  * Instead of returning an error code, it returns the quota value and asserts
  * in case of an error.
@@ -622,10 +624,12 @@ uint64_t xe_sriov_vf_debugfs_get_selfconfig(int vf, enum xe_sriov_shared_res res
 }
 
 /**
- * xe_sriov_pf_debugfs_supports_restore_auto_provisioning - Check if PF
- * supports restoring the default auto-provisioning state via debugfs.
+ * xe_sriov_pf_debugfs_supports_restore_auto_provisioning:
  * @pf: PF device file descriptor
  *
+ * Checks if PF supports restoring the default auto-provisioning
+ * state via debugfs.
+ *
  * The helper probes for a writable
  * <debugfs>/sriov/restore_auto_provisioning attribute on the PF.
  *
@@ -637,10 +641,12 @@ bool xe_sriov_pf_debugfs_supports_restore_auto_provisioning(int pf)
 }
 
 /**
- * xe_sriov_pf_debugfs_restore_auto_provisioning - Request PF to restore the
- * default auto-provisioning state after VF teardown.
+ * xe_sriov_pf_debugfs_restore_auto_provisioning:
  * @pf: PF device file descriptor
  *
+ * Requests PF to restore the default auto-provisioning
+ * state after VF teardown.
+ *
  * This helper writes "1" to <debugfs>/sriov/restore_auto_provisioning.
  * Intended for use in test teardown after disabling VFs, so future
  * provisioning starts from a clean, default state.
-- 
2.53.0

