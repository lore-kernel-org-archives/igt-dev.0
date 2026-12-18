Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1259D606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l7br7mdu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5CAC11394E;
	Fri, 18 Dec 2026 18:11:37 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F28C610E153
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:08:38 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94b0b5cdadfso266967185a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:08:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797617318; x=1798222118;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Boskwv0VKMRkx58mGWAcSPAoqJvJa+S/p9WNDoJLJsQ=;
 b=l7br7mdu1bQpQcuRkJjMIlwbuTXU38R5rp62RlBsCaLelWj9PqqmrUeYlw/3D4NJJ5
 LOMf9tMjaH3uehqwipuXpd1uTZ9RtcFAQHw/4y3QP8StM/3IB7EFZ6j0PYrNea1t3V3w
 CNoEDaG/cq0AxmDFT5rbHKGPUJYXMdVr7uwcRATEvcwfS7ZsNRURs6CmMJytdcwzX6sl
 NETDs6e5WBa3fp5kiscxfmn3aLxkiKLb2h9K01gxyiebIDrJ1yxmc7mrnIs2jBk6pzV+
 J39l9HpnsA95BpDA2MN+DRuBk6wub3k2sKk61Ai63Y/05Ll7wbZrC8e6LZg55/hCxfoM
 uYnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617318; x=1798222118;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Boskwv0VKMRkx58mGWAcSPAoqJvJa+S/p9WNDoJLJsQ=;
 b=baXBVKa9v8ad7nJupx4tj40u7VC3WhUFtuu9QtoycZxC2BMyzFTnEda6PjA72nzA1O
 FL/VQtNZq7qkelJSLuk8EoAVH0pGPcP/AmQDJfnJgbWBvXytbpjKPYGaGnNO640Z/c3o
 CyuREAku79GktbQUa59fEBRWNgo92cRzPRSSGKR9U2OewuP+ZB+3nhiUq5tMXGiLR1ez
 gjm1/r87+NiUBUtj0T4R+k5CszB2iifo5ixELi6YC8K0T6foIP/n4JG1qWJsF2taAqFZ
 JtXvVhicFtdLcZT/THkC6nf40hcWCFRPdJu/1qwFFz9OCVgqHvPnfqwfQu2VePgigBdl
 HQ2g==
X-Gm-Message-State: AB4q+uHaYYV1wxglvYmphGI/LYfEpV+grBer3LCLmzzMzLBvupGn7oGN
 0bJniCUZ7rADC5dMlYRXSpfSyEUoqEoJn1PwSiqy3qbJBvM4W6+VpUGyfzMvHi5NRoQIyZGbafh
 8maglF7ed9Qc7/tl3MaUstZkTy021K6VhTn0ySDWjBWP0Mg8ANoSXAedKhtuV5WVFwTEnG7LkTV
 m8Gpe97Oktf2crtMfvq0XslqZTUdl6YuvJF3k9LTbMf7+QCaUN7bfh3+e5KkConUAHsK4=
X-Received: from qknxj7.prod.google.com ([2002:a05:620a:5bc7:b0:94c:c3c5:73e3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6ddb:b0:93f:2bca:2cf0 with SMTP id
 af79cd13be357-9515b1dcbe9mr116509985a.35.1797617317714; 
 Fri, 18 Dec 2026 10:08:37 -0800 (PST)
Date: Fri, 18 Dec 2026 13:08:26 -0500
In-Reply-To: <20261218180826.3379252-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218180826.3379252-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218180826.3379252-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/2] tests/unigraf: Wait after HPD deassert in
 unigraf-connect-mst
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, louis.chauvet@bootlin.com, 
 Mark Yacoub <markyacoub@google.com>, Kory Maincent <kory.maincent@bootlin.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>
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

unigraf-connect-mst starts with HPD asserted, either from the reset on
first open in unigraf_require_device() or left asserted by
unigraf-connect-edid. It then calls unigraf_hpd_deassert() and
immediately snapshots connected connectors into already_connected
without waiting for the DUT to process the disconnect.

If the Unigraf connector is still reported as connected during that
snapshot, it gets recorded in already_connected and excluded from the
connector diff on subsequent reconnect iterations, causing the subtest
to fail.

Sleep for igt_default_display_detect_timeout() after
unigraf_hpd_deassert() before snapshotting already_connected, matching
the wait already used in unigraf-connect-edid and inside the MST loop.
Skip the redundant deassert and sleep on iteration i = 0 since HPD was
just deasserted.

Fixes: c66d08db9177 ("tests/unigraf: Add basic unigraf tests")
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Signed-off-by: Mark Yacoub <markyacoub@google.com>
---
 tests/unigraf/unigraf_connectivity.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/tests/unigraf/unigraf_connectivity.c b/tests/unigraf/unigraf_connectivity.c
index 85ec7864d..e247af6b0 100644
--- a/tests/unigraf/unigraf_connectivity.c
+++ b/tests/unigraf/unigraf_connectivity.c
@@ -109,6 +109,8 @@ int igt_main()
 		max_count = unigraf_get_mst_stream_max_count();
 
 		unigraf_hpd_deassert();
+		/* Let the DUT see the disconnect before listing connected connectors */
+		sleep(igt_default_display_detect_timeout());
 
 		already_connected_count = igt_get_connected_connectors(drm_fd, &already_connected);
 
@@ -116,9 +118,12 @@ int igt_main()
 
 		/* i = 0 is SST so we need to process max_count + 1 streams */
 		for (int i = 0; i <= max_count; i++) {
-			unigraf_hpd_deassert();
-			/* Let the hardware detect the new state  */
-			sleep(igt_default_display_detect_timeout());
+			/* HPD is already deasserted for i = 0 */
+			if (i) {
+				unigraf_hpd_deassert();
+				/* Let the hardware detect the new state  */
+				sleep(igt_default_display_detect_timeout());
+			}
 
 			unigraf_set_mst_stream_count(max(i, 1));
 			if (!i)
-- 
2.98.0.rc2.307.g244b56dba8-goog

