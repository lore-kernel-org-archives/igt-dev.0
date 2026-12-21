Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0A6606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 19:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kkEwNbVA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A011C10F9D2;
	Mon, 21 Dec 2026 19:36:12 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1C5810F9CB
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 19:32:44 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602c9d9e1aso698041cf.2
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 11:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797881564; x=1798486364;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DAFzjMmheQ2J+6PVk8OS3mfRqmqt4YI/WivoDDafhPI=;
 b=kkEwNbVAYxSpm8nfLgwtWBZOAUsKuRyn9cg14deK+1ho/7KBv74nOmrLYgTXjTz6Dp
 07B0Os3qhVLw4u5y6vgPP5FoxbH7MihSAntHwO0bsf6MvnWYMUIvXTiw5QpCpoOoYEDO
 LPtrXaz79da53DrKZ9rty6mn9FL4qtzNKOi1LKrKjASC+6Z5hn8L7rgo/5PeotR8KPp4
 bEh/ftC0rX5K3s00bY2ivgR76PjRCKHBUNVOHeXB1JTbE0i6WdeFFOccE15ChZhcmAlL
 xl/xFsCMEUKtYs9jzUrkv3xQWaIMQ48v7HZteKdpz2CDKsWrHRxhMPfBs4unN+JgrOen
 K41w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797881564; x=1798486364;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DAFzjMmheQ2J+6PVk8OS3mfRqmqt4YI/WivoDDafhPI=;
 b=eAqbOMagucuy2GJmZrX2t9RXm3t+CketnYIeyMUA0skmBMq3ZTTNcJ85gMjDLCrLwI
 mr1/dvcYl96TqCzjWJ/nd6DoB4BYPMCa1L++Tlxq3qEANJOC0N7w1Yg7I9TFreDFFIpq
 HfrdK84G6bZf9+qXLIBEVYwRGesOE3JZW8a18qvqx0OXfLFl3MLFZaT9sRVLgpu7U9rV
 RvUnl2OrNN5VMYiyHbustK430NDF3Da5XdMww15jzhXxz9cyzP9WmvlipB9vhJMUUelf
 oIng+BvzqlCpys2cNWXi0ZPfoUdvF2haZFfCAswwNnwPx2FJWsVEkbVxep8oBotUFq8G
 KIBg==
X-Gm-Message-State: AB4q+uEYVaA9zcvLru3YOelC5C+iEsDOSHZhRgMmiqycYi9feYTi3LrG
 W672yt/Q7bbvDps54TIrbkJBvuzVHZPvWTH5GixSI83dCSE/g7hYoU0qMobWYrAtoVL58XkCJ13
 P81oN8wz+i75tpVKbCknHl1+aeMjsFSBN47IVS1zlWkMrT4MRlc1lcuQkwP5OSwEei3SsxyiE2K
 uZa3NKw2ldNpWxld08dw7l4R+9Z+JSeqIC/B611zYtGjDofX4yGkCEZdwKp0pGJixqP64=
X-Received: from qtd9.prod.google.com ([2002:a05:622a:1009:b0:55f:8bb2:b247])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:491:b0:560:8c2a:6db9 with SMTP id
 d75a77b69052e-5608c2a6eb3mr23899381cf.16.1797881563332; 
 Mon, 21 Dec 2026 11:32:43 -0800 (PST)
Date: Mon, 21 Dec 2026 14:32:38 -0500
In-Reply-To: <20261221193242.518241-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261221193242.518241-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221193242.518241-2-markyacoub@google.com>
Subject: [PATCH i-g-t v2 1/4] tests/kms_mst_helper: Move generic MST helper
 out of tests/intel/
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, jani.nikula@intel.com, kunal1.joshi@intel.com, 
 suraj.kandpal@intel.com, swati2.sharma@intel.com, 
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
X-Spam-Status: No, score=-27.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tests/intel/kms_mst_helper.{c,h} only uses generic lib/igt_kms DP MST
helpers and contains no Intel-specific code.

Move it to tests/ alongside kms_color_helper.{c,h} so common KMS tests
can use it without reaching into tests/intel/.

Cc: Jani Nikula <jani.nikula@intel.com>
Cc: Kunal Joshi <kunal1.joshi@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Swati Sharma <swati2.sharma@intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/intel/kms_dp_link_training.c | 2 +-
 tests/intel/kms_test_config.json   | 2 +-
 tests/{intel => }/kms_mst_helper.c | 0
 tests/{intel => }/kms_mst_helper.h | 0
 tests/meson.build                  | 6 +++---
 5 files changed, 5 insertions(+), 5 deletions(-)
 rename tests/{intel => }/kms_mst_helper.c (100%)
 rename tests/{intel => }/kms_mst_helper.h (100%)

diff --git a/tests/intel/kms_dp_link_training.c b/tests/intel/kms_dp_link_training.c
index c1f5d45df..717f87747 100644
--- a/tests/intel/kms_dp_link_training.c
+++ b/tests/intel/kms_dp_link_training.c
@@ -62,7 +62,7 @@
 #include "igt_dp.h"
 #include "igt_kms.h"
 #include "intel/kms_joiner_helper.h"
-#include "intel/kms_mst_helper.h"
+#include "kms_mst_helper.h"
 
 #define RETRAIN_COUNT	1
 
diff --git a/tests/intel/kms_test_config.json b/tests/intel/kms_test_config.json
index 7eab10b04..974a8e76b 100644
--- a/tests/intel/kms_test_config.json
+++ b/tests/intel/kms_test_config.json
@@ -4,7 +4,7 @@
     "drivers": [ "xe", "i915" ],
     "files": [ "../chamelium/kms_*.c", "../fbdev.c", "../kms_*.c", "../testdisplay.c", "kms_*.c" ],
     "exclude_files": [ "../chamelium/kms_chamelium_helper.c", "../kms_color_helper.c",
-                       "kms_dsc_helper.c" ],
+                       "../kms_mst_helper.c", "kms_dsc_helper.c" ],
     "fields": {
         "Run type": {
             "_properties_": {
diff --git a/tests/intel/kms_mst_helper.c b/tests/kms_mst_helper.c
similarity index 100%
rename from tests/intel/kms_mst_helper.c
rename to tests/kms_mst_helper.c
diff --git a/tests/intel/kms_mst_helper.h b/tests/kms_mst_helper.h
similarity index 100%
rename from tests/intel/kms_mst_helper.h
rename to tests/kms_mst_helper.h
diff --git a/tests/meson.build b/tests/meson.build
index e45a958e7..da625999e 100644
--- a/tests/meson.build
+++ b/tests/meson.build
@@ -405,18 +405,18 @@ extra_sources = {
 	'kms_chamelium_hpd': [ join_paths ('chamelium', 'kms_chamelium_helper.c') ],
 	'kms_chamelium_sharpness_filter': [ join_paths ('chamelium', 'kms_chamelium_helper.c') ],
 	'kms_dp_linktrain_fallback': [
-          join_paths ('intel', 'kms_mst_helper.c'),
+          'kms_mst_helper.c',
           join_paths ('intel', 'kms_dsc_helper.c'),
           join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_dp_link_training': [
-          join_paths ('intel', 'kms_mst_helper.c'),
+          'kms_mst_helper.c',
           join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_dsc': [
           join_paths ('intel', 'kms_dsc_helper.c'),
           join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_joiner': [ join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_mst': [
-           join_paths ('intel', 'kms_mst_helper.c'),
+           'kms_mst_helper.c',
            join_paths ('intel', 'kms_joiner_helper.c') ],
 	'kms_psr2_sf': [
           join_paths ('intel', 'kms_dsc_helper.c'),
-- 
2.98.0.rc2.307.g244b56dba8-goog

