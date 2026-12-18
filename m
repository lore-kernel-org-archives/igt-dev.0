Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B58E5606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:23:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I1RqfmhI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69E9F113965;
	Fri, 18 Dec 2026 18:23:40 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CCB3C11396A
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:20:30 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9308eafb465so612592885a.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797618030; x=1798222830;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dCqJPAkwgDPYznw7almrK6wTTciMasB0nIbDRb9Nz4Y=;
 b=I1RqfmhIR8k+dX/WCVaSEbi8mbKqj+SPFsSE0QNivXZ3MX2svYko6tkMGyfQwYwttV
 hoBXxHIwDhanvIL/8vMYYLE2RjlsdHNMN5eV6GCgGmsx1cuqE/U00quH/BIx77/G5qJX
 rnyb+5m2f8tFH+rnN6B3CzmEi70GYj0lV3kYkrNm26Y7PJPwwcMESVfCnUHSRnHYIXOQ
 RxWyndZ2t8NE6lMbxk3h5mhRMPtRYZkdv4gEXS4rYGnMUc1oY6jGpTlKljSXxNbDZ/kU
 zrBWdjQMeRxPAZ1J/wJXkQvXXpzy/hncdrkyG8mLZweKcY5IqzkM5CeAYyWedgV65TeE
 MY8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618030; x=1798222830;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dCqJPAkwgDPYznw7almrK6wTTciMasB0nIbDRb9Nz4Y=;
 b=mge7sjJlc3fePhWaSV1bIeEBRhq/kZMFRpQu5x8CmucFZlMbVZLvF0vDq8afffO4g3
 JrU/59azDuU7ZeMHP/xEDCNCsNqAR9S5k8nxgfpVFRR8zIq6vXIC6Cd1RHXUbiaBTOTh
 iRWhXGrV22a6tYXItZKl08M9LakUAaN2QC3xOo/i1HPdgAjevt0VjOtjhAW1ToN+H5aF
 RcVDvqB8w3kQ5LPZtpXaBc9LET/dIOu1mOnuXSuuTTkpmp8BQxYFEOWNkAHfXJYzvcBN
 cdxKYZNVmzQhlFKCA8Rmw7RHkcwUnEFulnarzTzSIqTWUFigp2GHGo/7FMJ52a9KEcyr
 maWw==
X-Gm-Message-State: AB4q+uG+MhloIgQOliGr5M4NlFe0cS9reDViNMWojN9DrTFAxJ4xi3D4
 zu1/zaHedhmzzwaJLrQrP1fqa2YZ/tw2MTwvp9UweBWs7BTGJF7piygb+AX7Is4tNUvE3bdN28Q
 tml5kLR+2ZkVfOkZfR7eebD2/g/cnw2gt7g4dwFf16NH9bVKycVo9n6SanrbCayXhc4N8sWZURe
 Rtyn7vcQDwAxqklKm/q3wqboF09tk3fhUtkcdytpMxVCqZcZnBLJIUwruxCRGN3054CjU=
X-Received: from qkcbr17-n1.prod.google.com
 ([2002:a05:620a:90d1:10b0:94c:9193:91e9])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:31a0:b0:94f:b367:d5d2 with SMTP id
 af79cd13be357-94fb367d971mr1007555085a.53.1797618029305; 
 Fri, 18 Dec 2026 10:20:29 -0800 (PST)
Date: Fri, 18 Dec 2026 13:20:24 -0500
In-Reply-To: <20261218182024.3622464-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218182024.3622464-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218182024.3622464-4-markyacoub@google.com>
Subject: [PATCH i-g-t 3/3] tests/unigraf/unigraf_lt: Enable output before
 querying DP link state
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, kamil.konieczny@linux.intel.com, 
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

unigraf-dp-link-rate never enables an output before its first dynamic
subtest pulses HPD, so when it runs alone the long-HPD link-parameter
reset happens with the display inactive. Inside the dynamic subtests,
check the output and query max_supported_rate once (asserting a positive
rate before storing it), skip unsupported rates before touching
hardware, then reset the Unigraf device and enable the output once
before the first HPD pulse. Mark max_supported_rate and output_enabled
volatile because igt_dynamic_f() uses setjmp/longjmp.

Similarly, enable the output in unigraf-dp-link-suspend-resume before
reading the initial link rate and lane count so the values reflect an
active link.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tests/unigraf/unigraf_lt.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tests/unigraf/unigraf_lt.c b/tests/unigraf/unigraf_lt.c
index b3d7a2af1..96997830b 100644
--- a/tests/unigraf/unigraf_lt.c
+++ b/tests/unigraf/unigraf_lt.c
@@ -181,19 +181,34 @@ int igt_main()
 			       UNIGRAF_RATE_5_4_GHZ,
 			       UNIGRAF_RATE_8_10_GHZ};
 		int current_rate;
-		int max_supported_rate = 0;
-
-		output = igt_output_from_connector(&display, connector);
-		if (output)
-			max_supported_rate = igt_dp_get_max_supported_rate(drm_fd, output);
+		/* volatile: updated inside igt_dynamic_f(), which can longjmp out */
+		volatile int max_supported_rate = 0;
+		volatile bool output_enabled = false;
 
 		for (i = 0; i < ARRAY_SIZE(rates); i++) {
 			igt_dynamic_f("unigraf-dp-link-rate-%d", rates[i]) {
+				output = igt_output_from_connector(&display, connector);
+				igt_assert(output);
+				if (!max_supported_rate) {
+					int rate = igt_dp_get_max_supported_rate(drm_fd, output);
+
+					igt_assert_lt(0, rate);
+					max_supported_rate = rate;
+				}
 				igt_require_f(max_supported_rate >= unigraf_rate_to_kbs(rates[i]),
 					      "Host port physically caps below test rate bounds (Host: %d, Test: %d)\n",
 					      max_supported_rate, unigraf_rate_to_kbs(rates[i]));
 
 				unigraf_reset();
+				if (!output_enabled) {
+					/*
+					 * Enable the output before the first HPD pulse so the
+					 * driver stays active for long-HPD link-param resets.
+					 */
+					init_output_and_display_pattern(&display, output);
+					output_enabled = true;
+				}
+
 				unigraf_set_max_link_rate(rates[i]);
 				unigraf_hpd_pulse(1000000);
 				igt_display_require_output(&display);
@@ -220,6 +235,7 @@ int igt_main()
 		igt_display_require_output(&display);
 		output = igt_output_from_connector(&display, connector);
 		igt_assert(output);
+		init_output_and_display_pattern(&display, output);
 
 		/* Get initial link parameters */
 		current_rate = igt_dp_get_current_link_rate(drm_fd, output);
-- 
2.98.0.rc2.307.g244b56dba8-goog

