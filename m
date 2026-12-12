Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4332B606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEdeNa5M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F294510E196;
	Sat, 12 Dec 2026 18:09:53 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7368B10E196
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:58 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-48e47347279so1131849f8f.1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098457; x=1797703257; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2DmHjBvIfKcxKKOl2vgmll1lHCs+NBFr3hT0dTqox0A=;
 b=sEdeNa5Maa5Bd0RrtP894DTGSh/8trRluavMa2kbtXcfR2cyf/pA64sCv0pH6nnpMY
 AVpQuSTWAL1FCAV1deYJGwg6GBhbGKcmPgrwoV2fwJV9HPrzgdItnM3Mq47+mS0IX3Ls
 lMafN/8kgazQs5LhWyRG8TiSsCSQlU07myDB1mppaVVngMtmLQ0e0Ip06fL1guq5H/P2
 es5POhcB7lgm6RBHATPNdGUXOy1lnuNYk1Qlmzn7KB03gfqKCMNxFQUdbE6rKhaT0kh5
 XQuV1aVs3WKW1m3O1HMBq1N5sK4XUcCGUEZxwu4MzMtTUWuiBqVBIidLv0SFEAuFGbaC
 JdKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098457; x=1797703257;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=2DmHjBvIfKcxKKOl2vgmll1lHCs+NBFr3hT0dTqox0A=;
 b=rKm2TfnV1d2PtwNe905auyPmM5QOQ1pzJVHabrZrpbNR4NxQIt+YYeRbVTPHvSxSvZ
 +cU0aka2iOBqUPfMQDgDDTJ4Ca9pTjfN9gFGmRymo9EdmnfMtZNgefHSVasghvdXVW+/
 MoVE7Tc5U74o1IF1C86el4tQA7rOg38TfD44QwbYnP9wIL2tPi0yZoTN0wrUsenQT6mX
 BtgsyQ3WNyrF7L88nLd69zjfS3LxonswV4+qa0VLHdpe4VzNNQ5kOMwj2+BCr1y6+CDe
 +DU237xddtrdrU3Tn/cknl2QLqCYJEvvo22Jp3PajLKVxFLbFUkKpgbp4DJidCSC0dAa
 V4Lw==
X-Gm-Message-State: APuU4Z8lWVNPZ/1NO+afZm7hGbsAlcr5ljZ8AtNwo7SrYO+PF0tx+4tp
 Iev5Adkn7+FydjhbA4R9jPgF8FK2IvZCkPw9DGsy+7BG4ZQKTWczmQQWfwAyl+FQxY0=
X-Gm-Gg: AZFdTZcDs6fqPoeb8h+MbuoPYiZ47aIT/irf0aOV3alPzyqHlkoR6qKiDIx4p8hf+yt
 qMWtKtkJbMdaU3shEVE2aXfvV/LULRSNFbLroRqLugAudtiP7YgE9ixMdryOTGkp/IrRV9IJYPV
 TW5F4o1gb0A9s/R2dCuCElYs9yY++FdpjAo4G+bWBhIeIm2sCjapJ46nrMQlK5NjSbPF11xnjLq
 iZAulxLB/LEbAh0JIPOJEFMFacOUWvbC5MDCyzuNAuDQK+4RnSER4QkoQAy+28IDdJZK1drsUUL
 EuL77csv+E3REvsGzMi0ETUBquNjOk4/AgIRsdE/+7S3W39dSzk7zZSIh0+UuD8/Ugd/JRdjKf8
 +nzZxD46DNNhwI34aCSvLEzbmlnCAc7JeQmK9eTNf095YFt02ATIaWo1/y7dzEgjgAor0rMHc1Z
 h99y96p7DaY3q7D4YaCuaqPh48gHmVCRaMPPskdKlg9twugtpoHJ2/ejUFNIc5qVu84za4PSR5S
 Wnl2syVskgusNxB64YnT1u7IvoYjhUrUrlEquzycGVn1UHfbOtR6QP/8BLHcfhtV3HM1MscuC7+
 F9sridNrvF5pRYyFiq0SxFDBvJPpMrTz/ePUXt9QYO3ehD9kWgt3oXtlGumXOdOE9H4Ns4iayYB
 s6AxIBh4MLnAF
X-Received: by 2002:a05:600c:548d:b0:4a1:d459:db4b with SMTP id
 5b1f17b1804b1-4bc368c4184mr33313195e9.24.1797098456831; 
 Sat, 12 Dec 2026 10:00:56 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:55 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 08/20] lib/igt_sriov_device: Convert doc comments to
 gtk-doc format
Date: Sat, 12 Dec 2026 17:59:39 +0000
Message-ID: <20261212175952.61212-9-lmamrikishvili01@gmail.com>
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

The doc comments in igt_sriov_device.c and igt_sriov_device.h use
kernel-doc syntax ("name - short description"), which gtk-doc can't
parse, and building docs reports "Symbol name not found at the start of
the comment block" for them. Convert them to the gtk-doc layout: symbol
line, parameters, description, then Returns. Drop short descriptions
that only repeat the long description.

No functional changes. This removes all "Symbol name not found"
warnings for igt_sriov_device.c and igt_sriov_device.h from the
igt-gpu-tools-doc build.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47
Signed-off-by: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
---
 lib/igt_sriov_device.c | 28 ++++++++++++++++------------
 lib/igt_sriov_device.h | 20 +++++++++++---------
 2 files changed, 27 insertions(+), 21 deletions(-)

diff --git a/lib/igt_sriov_device.c b/lib/igt_sriov_device.c
index de446aca1..cf223dba7 100644
--- a/lib/igt_sriov_device.c
+++ b/lib/igt_sriov_device.c
@@ -43,7 +43,7 @@ bool igt_sriov_is_pf(int device)
 }
 
 /**
- * igt_sriov_func_str - Return "pf" or "vf%u" label for a function number
+ * igt_sriov_func_str:
  * @vf_num: 0 for PF, >0 for VF index
  *
  * Helper for constructing SR-IOV sysfs paths.
@@ -75,11 +75,13 @@ static const char *sriov_function_name(unsigned int vf_num, bool uppercase,
 }
 
 /**
- * igt_sriov_function_name_lower - Get SR-IOV function name in lowercase
+ * igt_sriov_function_name_lower:
  * @vf_num: VF number (1-based to identify single VF) or 0 for PF
  * @buf: buffer
  * @size: size of the buffer
  *
+ * Gets SR-IOV function name in lowercase.
+ *
  * It formats the function name as "pf" when @vf_num is 0, or as "vf%u"
  * when @vf_num is greater than 0.
  *
@@ -92,11 +94,13 @@ const char *igt_sriov_function_name_lower(unsigned int vf_num, char *buf,
 }
 
 /**
- * igt_sriov_function_name_upper - Get SR-IOV function name in uppercase
+ * igt_sriov_function_name_upper:
  * @vf_num: VF number (1-based to identify single VF) or 0 for PF
  * @buf: buffer
  * @size: size of the buffer
  *
+ * Gets SR-IOV function name in uppercase.
+ *
  * It formats the function name as "PF" when @vf_num is 0, or as "VF%u"
  * when @vf_num is greater than 0.
  *
@@ -211,7 +215,7 @@ unsigned int igt_sriov_get_enabled_vfs(int pf)
 }
 
 /**
- * igt_sriov_enable_vfs - Enable VFs
+ * igt_sriov_enable_vfs:
  * @pf: PF device file descriptor
  * @num_vfs: Number of virtual functions to be enabled
  *
@@ -240,7 +244,7 @@ void igt_sriov_enable_vfs(int pf, unsigned int num_vfs)
 }
 
 /**
- * igt_sriov_disable_vfs - Disable VFs
+ * igt_sriov_disable_vfs:
  * @pf: PF device file descriptor
  *
  * Disable VFs by writing 0 to sriov_numvfs attribute corresponding to @pf
@@ -253,7 +257,7 @@ void igt_sriov_disable_vfs(int pf)
 }
 
 /**
- * igt_sriov_is_driver_autoprobe_enabled - Get VF driver autoprobe setting
+ * igt_sriov_is_driver_autoprobe_enabled:
  * @pf: PF device file descriptor
  *
  * Get current VF driver autoprobe setting by reading sriov_drivers_autoprobe
@@ -270,7 +274,7 @@ bool igt_sriov_is_driver_autoprobe_enabled(int pf)
 }
 
 /**
- * igt_sriov_enable_driver_autoprobe - Enable VF driver autoprobe
+ * igt_sriov_enable_driver_autoprobe:
  * @pf: PF device file descriptor
  *
  * Enable VF driver autoprobe setting by writing 1 to sriov_drivers_autoprobe
@@ -286,7 +290,7 @@ void igt_sriov_enable_driver_autoprobe(int pf)
 }
 
 /**
- * igt_sriov_disable_driver_autoprobe - Disable VF driver autoprobe
+ * igt_sriov_disable_driver_autoprobe:
  * @pf: PF device file descriptor
  *
  * Disable VF driver autoprobe setting by writing 0 to sriov_drivers_autoprobe
@@ -462,7 +466,7 @@ static bool __igt_sriov_bind_vf_drm_driver(int pf, unsigned int vf_num, bool bin
 }
 
 /**
- * igt_sriov_bind_vf_drm_driver - Bind DRM driver to VF
+ * igt_sriov_bind_vf_drm_driver:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based to identify single VF)
  *
@@ -475,7 +479,7 @@ void igt_sriov_bind_vf_drm_driver(int pf, unsigned int vf_num)
 }
 
 /**
- * igt_sriov_unbind_vf_drm_driver - Unbind DRM driver from VF
+ * igt_sriov_unbind_vf_drm_driver:
  * @pf: PF device file descriptor
  * @vf_num: VF number (1-based to identify single VF)
  *
@@ -632,7 +636,7 @@ static void sriov_exit_handler(int sig)
 }
 
 /**
- * igt_sriov_install_exit_handler - Install best-effort SR-IOV cleanup handler
+ * igt_sriov_install_exit_handler:
  * @pf: PF device file descriptor
  * @cleanup_fn: Optional callback invoked after VF disable
  * @cleanup_data: Opaque callback data
@@ -670,7 +674,7 @@ void igt_sriov_install_exit_handler(int pf,
 }
 
 /**
- * igt_sriov_clear_exit_handler - Disable SR-IOV exit cleanup context
+ * igt_sriov_clear_exit_handler:
  *
  * Clears the active SR-IOV cleanup context, used when a test has completed
  * explicit teardown and no longer needs best-effort cleanup on process exit.
diff --git a/lib/igt_sriov_device.h b/lib/igt_sriov_device.h
index 0e94c521a..745bc8ad3 100644
--- a/lib/igt_sriov_device.h
+++ b/lib/igt_sriov_device.h
@@ -45,11 +45,13 @@ void igt_sriov_install_exit_handler(int pf,
 void igt_sriov_clear_exit_handler(void);
 
 /**
- * __is_valid_range - Helper to check VF range is valid
+ * __is_valid_range:
  * @start_vf: Starting VF number
  * @end_vf: Ending VF number
  * @total_vfs: Total number of VFs
  *
+ * Helper to check VF range is valid.
+ *
  * Return: true if the range is valid, false otherwise.
  */
 static inline bool __is_valid_range(unsigned int start_vf, unsigned int end_vf,
@@ -61,7 +63,7 @@ static inline bool __is_valid_range(unsigned int start_vf, unsigned int end_vf,
 }
 
 /**
- * igt_sriov_random_vf_in_range - Get a random VF number within a specified range
+ * igt_sriov_random_vf_in_range:
  * @pf_fd: PF device file descriptor
  * @start: Starting VF number in the range
  * @end: Ending VF number in the range
@@ -84,7 +86,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 }
 
 /**
- * for_each_sriov_vf - Helper for running code on each VF
+ * for_each_sriov_vf:
  * @__pf_fd: PF device file descriptor
  * @__vf_num: VFs iterator
  *
@@ -97,7 +99,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 #define for_each_sriov_num_vfs for_each_sriov_vf
 
 /**
- * for_each_sriov_enabled_vf - Helper for running code on each enabled VF
+ * for_each_sriov_enabled_vf:
  * @__pf_fd: PF device file descriptor
  * @__vf_num: VFs iterator
  *
@@ -109,7 +111,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 	     ++__vf_num)
 
 /**
- * for_each_sriov_vf_in_range - Iterate over VFs in a specified range
+ * for_each_sriov_vf_in_range:
  * @__pf_fd: PF device file descriptor
  * @__start: Starting VF number in the range
  * @__end: Ending VF number in the range
@@ -128,7 +130,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 #define for_each_sriov_num_vfs_in_range for_each_sriov_vf_in_range
 
 /**
- * for_random_sriov_vf_in_range - Iterate over a random VF in a specified range
+ * for_random_sriov_vf_in_range:
  * @__pf_fd: PF device file descriptor
  * @__start: Starting VF number in the range
  * @__end: Ending VF number in the range
@@ -143,7 +145,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 	     __vf_num != 0; __vf_num = 0)
 
 /**
- * for_random_sriov_vf_starting_from - Iterate over a random VF starting from a specified VF
+ * for_random_sriov_vf_starting_from:
  * @__pf_fd: PF device file descriptor
  * @__start: Starting VF number
  * @__vf_num: Variable to store the random VF number
@@ -156,7 +158,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 	for_random_sriov_vf_in_range(__pf_fd, __start, igt_sriov_get_total_vfs(__pf_fd), __vf_num)
 
 /**
- * for_random_sriov_vf - Iterate over a random VF for a given PF
+ * for_random_sriov_vf:
  * @__pf_fd: PF device file descriptor
  * @__vf_num: Variable to store the random VF number
  *
@@ -171,7 +173,7 @@ igt_sriov_random_vf_in_range(int pf_fd, unsigned int start, unsigned int end)
 #define for_random_sriov_num_vfs for_random_sriov_vf
 
 /**
- * for_last_sriov_vf - Helper for running code on last VF
+ * for_last_sriov_vf:
  * @__pf_fd: PF device file descriptor
  * @__vf_num: stores last VF number
  *
-- 
2.53.0

