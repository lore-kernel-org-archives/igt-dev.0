Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE12606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 14:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GChBk4zF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CCE4A10E0A9;
	Fri, 11 Dec 2026 14:47:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FEB1113453
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 14:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796999658; x=1828535658;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=9mL48RktguIrAmSeVbxqRUd1D4RBizUO+XWDNJBC27I=;
 b=GChBk4zFMw8xots2Rx9gpQt8C2k7cZPLh3npooRx0PqAcA3FJpRCXdZK
 iglXulG4ormF9DC19DX7mWm7eMSxKdheFSFRTZm9c65ncIWeZz87GCLFi
 k4YNaL4u8PIcT7FZAqoBp1YWYTLTxz40PLfumnPpf++Ms48MT/Ryhhynl
 ovBmOR25WNndAbKuGbeQRPu9aPOKdt0ieXmsCOd2czrhCqMbok+W4o55L
 OeYdlaY6HAUpx/ZOgO1S4CaY3SwhoDJEjH9sOFeW6dp3kMRPRz0V3LQbV
 Vdmz/b5XkfIKQ0XLIZNnINWoGtnSn6U050DWq3Vjvyn4jf32Sk79/McLD g==;
X-CSE-ConnectionGUID: lXeUUmzhTp6DUJnUqBGDWA==
X-CSE-MsgGUID: nowc0Ls/T+2po2CRMxCzng==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5899741"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5899741"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:37 -0800
X-CSE-ConnectionGUID: r+o+2O3RR5SbYJlePQrXgA==
X-CSE-MsgGUID: qY8y0MPSTIWqC9OdMZfZqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="7379549"
Received: from lab-ah.igk.intel.com (HELO [127.0.1.1]) ([10.211.135.228])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 06:33:34 -0800
From: Andrzej Hajda <andrzej.hajda@intel.com>
Date: Fri, 11 Dec 2026 15:31:02 +0100
Subject: [PATCH 10/16] lib/gpgpu_shader: Define breakpoint bit as a macro
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-xe3p_lib_changes-v1-10-93a5a8f34274@intel.com>
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
To: igt-dev@lists.freedesktop.org
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>, 
 Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>, 
 Jakub Legowski <jakub.legowski@intel.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Kolanupaka Naveena <kolanupaka.naveena@intel.com>
X-Mailer: b4 0.17-dev-6be7c
X-Developer-Signature: v=1; a=openpgp-sha256; l=1019;
 i=andrzej.hajda@intel.com; h=from:subject:message-id;
 bh=zhoMpA7E3qzP/91wjw5Tim4chIdkG4XEucCwto7745k=;
 b=owEB7QES/pANAwAKASNispPeEP3XAcsmYgBrHAk0jPmRaOwD2RWuKOfYu8r+FxRN0CPiwYQ2V
 RkaSTA7MbGJAbMEAAEKAB0WIQT8qEQxNN2/XeF/A00jYrKT3hD91wUCaxwJNAAKCRAjYrKT3hD9
 16uoC/9grpyVi1tTvNNrhiUvtUEKIPDQB1eGTIj/y9sACSeUCwmJDf5Bx1yl08eEp7MkNJjLDwM
 Z9LHuhGWlyx4FP8pp55MU8qCBv9TgucvWLjVhq0At7PdcAb5RpCfMYg8OcciUbUVopeOQxsDWNs
 s+pEFPn3/R0quE10UR7eLyNje7h3U/mgmmgV8jjOFOkEKNC6wkFLY92B80qeL7aab/cf/1BhSnP
 /hiDp10HAe0VWl0Hn3rhvc8opS6Ew+fSW9A63JzFZXhhTmdXpog2R7BO3EErY/7u3ka+B6h/aV2
 b5IunF+rxQdUkoWaucs6MYr+KYNOnM/9qeMVc5fv+id7K4fcbh5hggMjeizFAtmps30HxkgQiwE
 bsXMDSP4SwjB/SGtVUbC5bp1iMCTEn32vU9kXZ9wAF2pmRqP9c+WQPk7usrAEfxr6zGb9MZpV6D
 JExnlLDx/lJQkvGZDt9Dx94Anr1AWxwZgSULzDWfffx71wMajLFeVUouIIGmldftD9Ves=
X-Developer-Key: i=andrzej.hajda@intel.com; a=openpgp;
 fpr=FCA8443134DDBF5DE17F034D2362B293DE10FDD7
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

From: Kolanupaka Naveena <kolanupaka.naveena@intel.com>

Introduce a macro to improve code maintainability.

Signed-off-by: Kolanupaka Naveena <kolanupaka.naveena@intel.com>
---
 lib/gpgpu_shader.c | 2 +-
 lib/gpgpu_shader.h | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
index c2742c3c6106..74e2796c2ee8 100644
--- a/lib/gpgpu_shader.c
+++ b/lib/gpgpu_shader.c
@@ -504,7 +504,7 @@ uint32_t gpgpu_shader__get_max_threads_in_tg(struct gpgpu_shader *shdr)
 void gpgpu_shader__breakpoint_on(struct gpgpu_shader *shdr, uint32_t cmd_no)
 {
 	igt_assert(cmd_no < shdr->size / 4);
-	shdr->instr[cmd_no][0] |= 1<<30;
+	shdr->instr[cmd_no][0] |= GENISA_BF_DBG_EXCEPTION;
 }
 
 /**
diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
index 8c90221124c0..4b343799f709 100644
--- a/lib/gpgpu_shader.h
+++ b/lib/gpgpu_shader.h
@@ -10,6 +10,8 @@
 #include <stdint.h>
 #include <stdlib.h>
 
+#define GENISA_BF_DBG_EXCEPTION		REG_BIT(30)
+
 struct intel_bb;
 struct intel_buf;
 

-- 
2.55.0

