Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEE8D606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h+VmzoMi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93CCA1120A0;
	Wed,  2 Dec 2026 10:18:53 +0000 (UTC)
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com
 [209.85.214.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26DAE112092
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:16:53 +0000 (UTC)
Received: by mail-pl1-f180.google.com with SMTP id
 d9443c01a7336-2f07a960666so99833725ad.1
 for <igt-dev@lists.freedesktop.org>; Wed, 02 Dec 2026 02:16:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796206613; x=1796811413; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5YVkm5A1RE6s3DZP2Ijc/SuHhLfOiFXT1MaCAcEtBrM=;
 b=h+VmzoMiDvDH/SAT+YT3zhtxa71J/kahPfT+caYcSvQ71Vv0feLipAPhqz8kbiNAZR
 Adw6eKUfiwciL47Lwq4XVibqn2/m1Ug2LORk1r3Mfvu0OObJElvz+M9dXGpcELr0yRH7
 ZpsWqz88v0iKmL35HUtM0hhBi7w7pggiG270/Ock+gmEpryqS/xNxrg590ZhZLevYOka
 nul2AVhxNypABwx5vjZoCNjHD5NWs4gRecEn4+OLh0JLlUx45ADB2F9ji0xKmjz7N7Tx
 c9cr9czWhmH48JRNmnL5U2tp7ok2wFFpua+G4vao1XX8C/pY+HQGaGreazo7VKV4Zng2
 43+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796206613; x=1796811413;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5YVkm5A1RE6s3DZP2Ijc/SuHhLfOiFXT1MaCAcEtBrM=;
 b=fxGg+ikjk/SYSSIMeyi1N3FCNCC0HwW2NjMY381RU8ASaH+h75Sax96jWBurmQt5Mj
 htkmkjipHJghPu5oYuZ2m5wVM2BOnIJN07ExE4geMuJbCD9b6GwD9pekGw/jjbbDbn7u
 5tT5hKPu3TwfM2LvAbWCO1+eZD4aI645CLuNpNBLlC8/g9sKycGpyOYC4WQdtXPE0U+N
 Dpg+FDNnKxOMCH6T9a4h8vbEG8kXvsTmFR4yudQ+KtK4jMHhO/YGZpY1KECKsoXIbTYl
 ZE9GyW5lYg2c5br/MtFDHWcR51S5fbtQHL6lQ/Pl/VULc/LCH9HmoL1OrMPYbdMQhmx6
 0ghw==
X-Gm-Message-State: APuU4Z/5GJ8wXXVpAMYCcH8bTMoX38cnleng9J8iCzQm0/5JWtXb67Qd
 TLdLzH9e5UOYMTuesCaBl9OytD1RPm9JE6BWeutUBT/x5GrPrNNySoFCEi9mWr0G
X-Gm-Gg: AZFdTZc39EMlk+JnzXL2IaaprCmW6XBQQ1WNJigd7L3dy/k2X/enEcJdk+T4EFg/01K
 JiDXrpUZj/4204jGXxIuWVbIsqrOb4S1P4HkKS+eo2l1jT9uzVgFUTP/WCatEiBa59163CFRwja
 YhD2+LS+bXMexSVOnDU0WhX3gub9RZzdsefXfBICS04yF00Wch6/9fbI1IVgQTVoD+EwN8AA7yH
 Y43WQd+R4HRQaQ6/Cm8DRMo5IHg68iJbb3gMLO6FpuEuuYz8o38H7I/AZx38KXG4eQTTqA5sQ+S
 HpDwIeYgoxb9x4b+MAJFiaF8eGBgSx9k6hbXUEyashD1ZriUEPfwEkljv3r1DjaGtzYHVZLQkR6
 Bui5anm3qfGJRfCdPtHHNMsoUVGQEOCZH6niraOo3OLFipjyg6UL+GrLqsvHiTI7+jItwwMftyW
 d0nAPqoHUCLCPmbuxSRLA8kvkhECkXDSPTdYfbT5pbWyBhGpZ+oCYgOzcIWU+omsNl3zLhkS9Lg
 XZX+Vn4QOMd1oPbYVOJXkCl62kHAjlt1Dm0rxhGWx6T7mwZ6a5v1pCvg+CXDJ6Ftsl8N4eB743E
 3hXe5o7jpAEbfAXzUbtX9Yij5ajbB9pQEqNaZ6JduFbd4WsJXB6GmUxi3EDrMIcLmdhyc7ES9H7
 85/5GF2A=
X-Received: by 2002:a17:902:ef45:b0:2cc:6018:f030 with SMTP id
 d9443c01a7336-2f03f0fc429mr426353945ad.14.1796206612349; 
 Wed, 02 Dec 2026 02:16:52 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net.
 [36.226.254.86]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f120016sm199988505ad.58.2026.12.02.02.16.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 02:16:51 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>
Subject: [PATCH i-g-t v2 2/2] tests/kms_bw: Skip when pipe CRCs aren't
 supported
Date: Wed,  2 Dec 2026 18:16:47 +0800
Message-ID: <20261202101647.945186-2-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
In-Reply-To: <20261202101647.945186-1-rongh7426@gmail.com>
References: <20261202101647.945186-1-rongh7426@gmail.com>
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Every subtest collects pipe CRCs, but the test never checks that the
driver supports them. On a driver without CRC support each subtest that
gets past the mode checks fails in pipe_crc_new() instead of skipping.
On a Raspberry Pi 5 (vc4) that is 32 failures:

  (kms_bw) igt_pipe_crc-CRITICAL: Failed assertion: pipe_crc->ctl_fd != -1
  (kms_bw) igt_pipe_crc-CRITICAL: Last errno: 2, No such file or directory
  Subtest linear-tiling-1-displays-target-1920x1080p: FAIL

Add igt_require_pipe_crc() to the fixture, as other CRC-based tests do.

Tested on a Raspberry Pi 5 (Raspberry Pi OS kernel 6.18.39): 32 fail and
96 skip before, all 128 subtests skip after with "crtc-0/crc/control"
missing.

Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
v2:
- Move the note about AI use below the --- line, and use my full name
  in the author and Signed-off-by (Kamil).
- Add Kamil's Reviewed-by.

This change was written with the help of an AI coding assistant
(Claude); the test runs were done on real hardware.

 tests/kms_bw.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tests/kms_bw.c b/tests/kms_bw.c
index 10bb520..a56b4ee 100644
--- a/tests/kms_bw.c
+++ b/tests/kms_bw.c
@@ -336,6 +336,7 @@ int igt_main()
 		igt_display_require(&data.display, data.fd);
 		igt_require(data.display.is_atomic);
 		igt_display_require_output(&data.display);
+		igt_require_pipe_crc(data.fd);
 
 	}
 
-- 
2.51.1.windows.1

