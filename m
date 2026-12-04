Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1892E606A322
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 23:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GeXijY4b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB79D10ECF0;
	Fri,  4 Dec 2026 23:39:33 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B3A010ECE0
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 23:36:29 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55d7544d113so31853321cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 04 Dec 2026 15:36:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427388; x=1797032188;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NJR+BQsYuUxbrsO3jxCWtYcj5/qjZuci50jKyPmk7u4=;
 b=GeXijY4bPotiLctxVPusR8Q53/C9TjLJMtX3aWoiZLSoCVjATgCgbi38lsrX6+CFtG
 /J7W+UPj2NXtSrJJgOnsoJCXTFt5+qDewd8JP8N6uLA3Uj1D9JUzsrM+z1G4vSwY3pWn
 eY94/fcgA/Uagb128889u8EmK5lznrd8uXr7KE/dRsUoHVfWufc93v6EiV8+00F2hikG
 nwAZntaFIS8zeKuzDrnfrHSfO772OjAO99uhgqnCwA+GN9KHNizBw7tT7GbrHiCeo9mV
 uQzzL+eWrvPDvOXMa0iCcKZxjdLhV4aC50F671A1wUvhYEDxbIPDkO9uMymoR/FGfJ1C
 oZZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427388; x=1797032188;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NJR+BQsYuUxbrsO3jxCWtYcj5/qjZuci50jKyPmk7u4=;
 b=VXLPzQKbdBchiW0i0IfbeDoG8Gi7PjzalAjQTzHf2kosejDh1JSITpNb3scu48qwvI
 LSeIvmLzYzYRdpH3FHD28Tt7k8pxm0cdKTs7tZ8RCubtPq8tWlC/v7Iih4yZMr9JNJfo
 CvOS8CzuSgNN1yYYR+s3iht1XpoVKenA5tvUau/56/O50HWjR2RvwUl+Yhnx4rP7W3ki
 PmFYz1BXKGZca0T9LzpK54gdHyiU9HEeSAFLER09ekRXL1bjwuIK7f5HC/lPC5ewIXQ6
 VRgCKIXC4zliRSHrWXFyMp6tG5kkAbUDTj/tsvsqK/uhkrnKStE1goOTdTg859cEyhTf
 RaOg==
X-Gm-Message-State: APuU4Z8+OeEpiYjeYUMjfnrB8DoBjqApHpr2mPQrTtre5bySkjfk2rev
 PXD54HuWlN+3yihLzvjSIOvVjfqUqszc7JKzRojylrr3p8OBEYwMKAqEoX3q44buNOxeOCxPIWE
 cx+Z+FX9YOb6whdDgOrXxwkrrtLVkeNU8h3TW6BomeSuy3mjMWABMlBsolZ31z+XxR1yHX0Sy/t
 W/6SrTnfnJPwUsbSbe35mrJ95opJf8UCfyjo5kHVPlLo7+Xn7s6Hc6weod
X-Received: from qvnx11.prod.google.com ([2002:a0c:e78b:0:b0:921:d257:5da9])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:5448:b0:55d:81ee:539 with SMTP id
 d75a77b69052e-55e385b042dmr56409231cf.10.1796427388318; 
 Fri, 04 Dec 2026 15:36:28 -0800 (PST)
Date: Fri,  4 Dec 2026 18:36:24 -0500
In-Reply-To: <20261204233624.2091892-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261204233624.2091892-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204233624.2091892-3-gildekel@google.com>
Subject: [PATCH i-g-t v4 2/2] lib/igt_kms: Reset connector Colorspace
From: Gil Dekel <gildekel@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Gil Dekel <gildekel@google.com>, Melissa Wen <mwen@igalia.com>, 
 Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 Swati Sharma <swati2.sharma@intel.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Mark Yacoub <markyacoub@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igt_display_reset() leaves the connector Colorspace property alone, so
tests inherit whatever the previous KMS client set. After a compositor
that drove an HDR eDP panel exits, the connector can stay at
BT2020_RGB. The next test then sends BT.2020 colorimetry to the sink
while it renders plain sRGB content.

Track Colorspace as IGT_CONNECTOR_COLORSPACE and set it back to
"Default" in igt_output_reset(), next to HDR_OUTPUT_METADATA. Use
igt_output_try_prop_enum() so a driver whose enum lacks "Default" can't
abort the reset.

Cc: Melissa Wen <mwen@igalia.com>
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>
Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Gil Dekel <gildekel@google.com>
Reviewed-by: Melissa Wen <mwen@igalia.com>
---

Notes:
    v4: Match enum indentation in lib/igt_kms.h and add Melissa's R-b.
    v3: No code changes; rebased on master and added Kamil to Cc.
    v2: No changes.

 lib/igt_kms.c | 6 ++++++
 lib/igt_kms.h | 1 +
 2 files changed, 7 insertions(+)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index b88c33d99..d554d42e9 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -759,6 +759,7 @@ const char * const igt_connector_prop_names[IGT_NUM_CONNECTOR_PROPS] = {
 	[IGT_CONNECTOR_WRITEBACK_FB_ID] = "WRITEBACK_FB_ID",
 	[IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR] = "WRITEBACK_OUT_FENCE_PTR",
 	[IGT_CONNECTOR_DITHERING_MODE] = "dithering mode",
+	[IGT_CONNECTOR_COLORSPACE] = "Colorspace",
 };
 
 const char * const igt_rotation_names[] = {
@@ -2779,6 +2780,10 @@ static void igt_output_reset(igt_output_t *output)
 	if (igt_output_has_prop(output, IGT_CONNECTOR_DITHERING_MODE))
 		igt_output_set_prop_enum(output, IGT_CONNECTOR_DITHERING_MODE,
 					 "off");
+
+	if (igt_output_has_prop(output, IGT_CONNECTOR_COLORSPACE))
+		igt_output_try_prop_enum(output, IGT_CONNECTOR_COLORSPACE,
+					 "Default");
 }
 
 /**
@@ -2794,6 +2799,7 @@ static void igt_output_reset(igt_output_t *output)
  *   %IGT_CONNECTOR_CONTENT_PROTECTION (if applicable)
  *   %IGT_CONNECTOR_HDR_OUTPUT_METADATA (if applicable)
  * - %IGT_CONNECTOR_DITHERING_MODE (if applicable)
+ * - %IGT_CONNECTOR_COLORSPACE (if applicable)
  * - igt_output_override_mode() to default.
  *
  * For pipes:
diff --git a/lib/igt_kms.h b/lib/igt_kms.h
index 29a4e96fc..4e4005665 100644
--- a/lib/igt_kms.h
+++ b/lib/igt_kms.h
@@ -203,6 +203,7 @@ enum igt_atomic_connector_properties {
        IGT_CONNECTOR_WRITEBACK_FB_ID,
        IGT_CONNECTOR_WRITEBACK_OUT_FENCE_PTR,
        IGT_CONNECTOR_DITHERING_MODE,
+       IGT_CONNECTOR_COLORSPACE,
        IGT_NUM_CONNECTOR_PROPS
 };
 
-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

