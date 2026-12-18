Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA60606A698
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:47:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UhCeCTS9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6D60610E753;
	Fri, 18 Dec 2026 16:47:47 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E179B1138DA
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:43:25 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-948d83322f6so376201585a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797612205; x=1798217005;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=WnUFCT3pvn62PdnmbpPCgXlFNbmTSRuFgnfz5wI9hY8=;
 b=UhCeCTS9corjA+JdPxfNq6Qdztvm9UAXON3eN3zb2NgvQSUuVF2bJHtBXN/qIN1y7c
 x2SdBjYiigG0Xd8ne8xQMEu98OuwiMNmgh6Vv6Sh0oVxSDb0Mjv4dgVko8vHXMT1fuCp
 pySCnC6dpb32VQdJydEGIw6L64X7c5aDdWG77HsguvR4kYfA4Hbwh9KgGUlohq5je+N7
 n4fuSikpw5g6hJ5+jFSSjCEK2537FlITgxbKvKJ7do3lPfxkCFEejPb5/1n9lAkggs/D
 zSPOQCW3LSBdDSkUsMx4p+M/742Bsh/QoqiGGAljLmxMTv6HW9JZ/F9wZ68co3V7G6vw
 lIWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797612205; x=1798217005;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WnUFCT3pvn62PdnmbpPCgXlFNbmTSRuFgnfz5wI9hY8=;
 b=gPIv7M9bGtRno4Tfp0iWa0bpEpb+MWkbaKPc595fZlG/RPvq4h0Edl00/ht02BH01B
 3FOP4cs5EB74jalstJyBkPCQohoycZ0+vXNECQZeO3wHXbmiR8++7VYatlze8I99ePgH
 b5avYTahxCHGJm/ZEH9IWy8AJTtroWANvjB/lPfuHdfnrsqVYNx23WuHZNH7VmT8yta9
 2y8LXRLaaL0eTMF2zw195l1kHElaPgJNPqqL6BetY/ya0ZIAwiE7gXzkQ1HJYTOwmWoJ
 vDamJUyuddcoo7ER0/CN4KMEdUCsANLXWs6zYmfqS1gZ88YHAAgZQM19hY47Xccv9XsX
 HPkg==
X-Gm-Message-State: AB4q+uGZLjYmALK1qL8jr1n6IEg1rG4/s7G0H+ib8lVF5A0G79X/alqo
 epjWKm5WzdzOJBa+/GIQv3jurPzA8MmD7dfs/rIucXWlBiVh69ycg772Ai9K6cv8QTZvAuaESf+
 vmi5H0zYacj3DS1euwuSGEQHUvTxSdpqKTZqwNIHV8wouwLY8x86S2jF+7ceSM9TXZm/DKTwOEW
 QURpqP+oD7hPLOy8ye2H+tH24vzPJA7mU0paqQwdjOxb+OvjEW6kxV8/ye7sRjpUkT1J0=
X-Received: from qkca19-n1.prod.google.com
 ([2002:a05:620a:a793:10b0:94a:91f:7324])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:8c8f:b0:94b:4841:66bd with SMTP id
 af79cd13be357-94f11d04e68mr770079785a.19.1797612204606; 
 Fri, 18 Dec 2026 08:43:24 -0800 (PST)
Date: Fri, 18 Dec 2026 11:43:19 -0500
In-Reply-To: <20261218164323.1371258-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218164323.1371258-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218164323.1371258-2-markyacoub@google.com>
Subject: [PATCH i-g-t 1/5] lib/igt_kms: Keep fitting modes on -E2BIG and
 -ENAVAIL
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>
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

Qualcomm msm DPU returns -E2BIG from atomic_check when a mode exceeds
bandwidth, core clock, linewidth, or layer-mixer limits, and -ENAVAIL
when simultaneous wide modes exhaust hardware blocks in
dpu_rm_reserve(). Because __override_all_active_output_modes_to_fit_bw()
only retries on -ENOSPC and -EINVAL, it stops on the first -E2BIG or
-ENAVAIL without trying lower modes.

Treat -E2BIG and -ENAVAIL like -ENOSPC and -EINVAL in the mode-fitting
loop so igt_fit_modes_in_bw() continues stepping down to lower modes.

Cc: Karthik B S <karthik.b.s@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Jani Nikula <jani.nikula@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 lib/igt_kms.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/lib/igt_kms.c b/lib/igt_kms.c
index 6c843d823..30ef9f9ff 100644
--- a/lib/igt_kms.c
+++ b/lib/igt_kms.c
@@ -5604,7 +5604,13 @@ bool __override_all_active_output_modes_to_fit_bw(igt_display_t *display,
 
 		if (!ret)
 			return true;
-		else if (ret != -ENOSPC && ret != -EINVAL)
+#ifdef ENAVAIL
+		/* msm DPU: no free HW blocks; ENAVAIL is Linux-only */
+		if (ret == -ENAVAIL)
+			continue;
+#endif
+		/* msm DPU: -E2BIG for clock/bw/width */
+		if (ret != -ENOSPC && ret != -EINVAL && ret != -E2BIG)
 			return false;
 	}
 
-- 
2.98.0.rc1.299.g237ac43ce3-goog

