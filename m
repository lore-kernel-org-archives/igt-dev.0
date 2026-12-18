Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BBF606A336
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=O0adDPgq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE84F10E07F;
	Fri, 18 Dec 2026 18:22:38 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B992A113965
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:20:29 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-947a607ec40so234833885a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797618029; x=1798222829;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/Dq8gBzuvg1NilfzRopH8QzHg8QYjPFIiko88sVDeJQ=;
 b=O0adDPgqJbjgVbvA5jrAQMzLNdhFH2Bk7oGwiktmtgsOg5KcDwjUQMfy6NlVy1gRlE
 D06nnJ2xFnU9tef8d6tdMMFoCe1+yWLCDyOGi5KDtlrhQSv0mxRYhZzxnZAeZNGU/v4A
 YofprA2ZYlL0E3e2oWA6zgXopW1H+5znYOKs9wrC+LAoxBFNOZDt1lmqfNFQnGQBJs7D
 JMLElCxwskRJjJWO7MVBG2g8aU6ZmDBFElMsk12DN9NuVSCOh44GrwfqSMIH19uagbQl
 PREvixU7Exg0/auCjY7tNxrSAez8gD78qa2yCqCxMhxFD/cMcmtYqtdKVhOL2CWdKl/W
 YGgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618029; x=1798222829;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/Dq8gBzuvg1NilfzRopH8QzHg8QYjPFIiko88sVDeJQ=;
 b=m6PBsGDSZHaF2jA6ETAeCN2j7++gKlrwY6T8xLUtmYl9Ii86Gd8el95KZBRzIeg0sL
 MV/vBgm5I71lSW1cn9vBgvVrGTMEDqAlrlI6jXRuuNVNWWIpeTgZzIf+aLaSmVBC88r5
 BdoFs0VngSrhGPeITs1XMJOOv6KFyJzUp79FFH+1Mu+DyaFdfKzi2asFgFdQwPEQIBIS
 EzBVERL6jFl0kZsAAwiX4wo9sKrAFsTzqqaH/DFKJT6+0lrEV6HzRMD1T2Qx1qlwRHDQ
 +WhBOnPfOV3g1zeLMBSI21xp5FW31rrFYUG73cdooWyJn9iJNFSwMVIwHjsCgZDRECGw
 cZDA==
X-Gm-Message-State: AB4q+uHShKMf5BHvS6PWjPSYL54TAdMxVYuQ4RMYzHL4prHB8yyQx03E
 cCUP/z0qRU+tfCAXWr8fsg24au04jLdKL7fuY+P7Sx63N2d+R+txepCqIs9lQNgg8js7fmnP/m1
 9bTNSwbp3Vvu319TV/HKrLIacJfHaik7KABCOhGbCWLSbe9q2nEhvWNJzUX7JYbXVWJ+u5fvDwH
 C/4h9REncmNw95FgC6VrzyamH5NroyCPvg+GDH6NtTtPxIV13QjmvzSEfvCJSXyV6iTWA=
X-Received: from qkkp3.prod.google.com ([2002:a05:620a:1123:b0:94f:1336:bd95])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:658e:b0:94a:b1f1:15c4 with SMTP id
 af79cd13be357-94f11e04ca6mr882101185a.47.1797618028390; 
 Fri, 18 Dec 2026 10:20:28 -0800 (PST)
Date: Fri, 18 Dec 2026 13:20:23 -0500
In-Reply-To: <20261218182024.3622464-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261218182024.3622464-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218182024.3622464-3-markyacoub@google.com>
Subject: [PATCH i-g-t 2/3] tests/unigraf/unigraf_lt: Require Unigraf device
 before display init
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

Right now the fixture calls igt_display_require() before
unigraf_require_device(), relying on igt_display_require() to open the
Unigraf device as a side effect when HAVE_UNIGRAF is defined. In
out-of-tree builds that do not define HAVE_UNIGRAF, connectors get
probed before the Unigraf device attaches.

Call unigraf_require_device() before igt_display_require() to match
unigraf_connectivity.c, skip early when no Unigraf device is present,
and avoid depending on the HAVE_UNIGRAF side effect.

Signed-off-by: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
---
 tests/unigraf/unigraf_lt.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tests/unigraf/unigraf_lt.c b/tests/unigraf/unigraf_lt.c
index c9530f179..b3d7a2af1 100644
--- a/tests/unigraf/unigraf_lt.c
+++ b/tests/unigraf/unigraf_lt.c
@@ -115,8 +115,9 @@ int igt_main()
 		igt_require_f(is_intel_device(drm_fd),
 			      "This test relies on Intel-specific debugfs endpoints (e.g., i915_dp_force_link_rate, i915_dp_force_lane_count) for link training verification. Other drivers should implement equivalent generic IGT hooks.\n");
 
-		igt_display_require(&display, drm_fd);
+		/* Open the Unigraf first, as igt_display_require() does with HAVE_UNIGRAF. */
 		unigraf_require_device(drm_fd);
+		igt_display_require(&display, drm_fd);
 
 		connector = unigraf_get_connector(drm_fd);
 	}
-- 
2.98.0.rc2.307.g244b56dba8-goog

