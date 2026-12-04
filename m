Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 212CE606A32C
	for <igt-dev@archiver.kernel.org>; Fri,  4 Dec 2026 23:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=anVUZMJf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A80E210ECE0;
	Fri,  4 Dec 2026 23:37:37 +0000 (UTC)
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65C2010ECEC
 for <igt-dev@lists.freedesktop.org>; Fri,  4 Dec 2026 23:36:27 +0000 (UTC)
Received: by mail-yw1-f199.google.com with SMTP id
 00721157ae682-8b51464f007so18102177b3.0
 for <igt-dev@lists.freedesktop.org>; Fri, 04 Dec 2026 15:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796427386; x=1797032186;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gX5XUUSRLgMigqM3jk/zaaQW1qwojMuL+pdBMsiTqiA=;
 b=anVUZMJfaaZh1a63+9xXmNqcA7KyJWpRkcqcIda9A/MNY1OaY9EU1Mt4kx1ZlDosEL
 lgyxuARKVrWQDmgLHamh4OkqOYZTGbImmfVgJCLbNcdEcg+HTR99M37ek/z5bFTBzYiR
 wf/GwkWFXGXV9ezA3KuhV2saFmMmV3g7+VTwECSfl3AfyF3+sJnq88GI4ZH3M47x1X28
 043A2gtNvNdTExukJdrctGJILYJz+OfTqL59HmoQJP82g2APKpagfOokgDWgi3oDrAQ/
 1AaE3LrZI1fHd4/K+2pZ0ypSkwRRWm0FBgbXRUqcfx0Dfr7quFAB6lKGUehJ9bTggs1g
 /8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796427386; x=1797032186;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gX5XUUSRLgMigqM3jk/zaaQW1qwojMuL+pdBMsiTqiA=;
 b=P9i129AwPC+9U4c+uhxGbfMKeEXZrMLPnKHaoOYwqMRIgKXjnWkDtb485l5yyD4wtw
 DXZBGQwBf3QbdTkKxqKWIO8wiak8JcezMD+MIjz2GicYZn7ieVNcoOqCYv5Un53R05PM
 CEsT6zJa8NIPfuyCEuljjXki0EMtAuhFHirNPuTulsE8+CMYDvvVR7FqpCCcDA491RML
 isr8CPMNidfch33sFdXVhLq1tSHCjAuIntm1TpDVY1exYorekelIsiZA485yrqq2BVrp
 dWlY+Q/0Jhb0NE3G5mLyEAAdB9Ti9gFcS2rUdTQyEkCV5OP2G88U82njnRM4Yx74hFIT
 YTQg==
X-Gm-Message-State: AB4q+uE1EX3GKMrfLU+tr0ITEYQMnARRjoFpdCiaRTdAMuly8uX/EVzT
 B6p9HTTkUpWXuxnpcx99SGmER/lk8YTDokIuAfTdznjVZTo6m1cHtHT7zmUCcHX/dqcv8REz0F0
 ck3upTGM9Fb/MfT3hdGLMANCZ9GSj7lfgXTrIFaprJVG65PCgCFrKoAhW9uXSM/AsfrMn729IQq
 42KTSsCQL/zxWCqxNvniuE4hOCexg0KIQzgnOqSpNxV3IE6eOA7QvQ7DRs
X-Received: from yxdv8.prod.google.com ([2002:a05:690e:448:b0:67d:a647:6387])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:1301:b0:67d:ab98:e89b with SMTP id
 956f58d0204a3-67f724c4eb4mr1322628d50.114.1796427385683; 
 Fri, 04 Dec 2026 15:36:25 -0800 (PST)
Date: Fri,  4 Dec 2026 18:36:22 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204233624.2091892-1-gildekel@google.com>
Subject: [PATCH i-g-t v4 0/2] lib/igt_kms: Reset leftover color state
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A KMS client that exits without cleaning up can leave plane color
pipelines and connector colorimetry set, and IGT inherits that state
without always being able to see it. Patch 1 resets COLOR_PIPELINE to
Bypass even for tests that never enable the color pipeline client cap.
Patch 2 resets the connector Colorspace property to Default.

v4:
- Patch 2/2: match surrounding indentation in
  enum igt_atomic_connector_properties (Melissa Wen).
- Rebased on master and collected Melissa's Reviewed-by tags on both
  patches.
v3:
- Patch 1/2: reset leaked planes plane-by-plane directly and stop on
  -EACCES; log leaked resets with igt_info(), non-EACCES failures with
  igt_warn(), and -EACCES with igt_debug(); correct commit message and
  comment on hiding vs. rejecting legacy properties (Melissa Wen).
- Rebased on master and sent as a fresh thread so Patchwork keeps both
  patches together in one series; added Kamil to Cc.
v2:
- Patch 1/2: reuse plane_resources from igt_display_require() without
  helper functions or temporary id arrays.

Cc: Melissa Wen <mwen@igalia.com>
Cc: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Cc: Mark Yacoub <markyacoub@google.com>

Gil Dekel (2):
  lib/igt_kms: Reset leftover COLOR_PIPELINE
  lib/igt_kms: Reset connector Colorspace

 lib/igt_kms.c | 78 +++++++++++++++++++++++++++++++++++++++++++++++++++
 lib/igt_kms.h |  1 +
 2 files changed, 79 insertions(+)

-- 
Gil Dekel, Senior SWE, Google | Android Laptops & Tablets Display

