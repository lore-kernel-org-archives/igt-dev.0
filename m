Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77191606A336
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZJN97Pge
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24F21113947;
	Fri, 18 Dec 2026 18:10:36 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E62810E153
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:08:31 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9496ff065bcso348049285a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:08:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797617310; x=1798222110;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M2+CoCXOT6E2KG5V4VXK+LGJEEVmckNbBdlYjCMeTC8=;
 b=ZJN97PgetxDE0Fq3PRFHFH5a8SFqivXN8nUak3LTdVZiAHf3ihqBsQ3wa8obnNqBqs
 jpoPe7cE0bCw9P2O8cPz6GSnuOJ8xXntUFwxdMS23JDkd8Z36UMcrVAEIW8GJSKCA/fw
 eGQYv6r9K8JA4LDvSKjABo9dNkhswS+SygMC3PukIQ5EAvD0HB3KAt1LpCr7F//4bxTH
 6zJjz/140qElRNQbzsB4fKmC4yVbWJ7czeJ97qjr8ktw80CqSe4QCq/xNwr1V33c6QcU
 WnIoWmgFKntVRDqBL4uzTEThP1WTirp1nH2GnBK6cIFJpnLWVRe+RV8UKBPIU2WVkUzD
 /mVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797617310; x=1798222110;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=M2+CoCXOT6E2KG5V4VXK+LGJEEVmckNbBdlYjCMeTC8=;
 b=iVfRNAL5PATuYNRK19Yq2/YwsikJqABbW7mZlp+JcdE8sZ2Sdb8L0BGN25tF5czlIY
 bpK1ouiWYnJxegS50yYl9OcojfT60rzoECD3cNdCxKG7jMc3RyuouNqN6ppJEf4RMaHj
 ubm7nXP+rLfI8jv0jNKKnc3UbLv7gqm34HBqCunzBwIDNeTqzfAy3As3sWF4b5btA6EG
 6B6LHR6ZjdGvTUM44CclAsGIX5ZbWgGuyYMtxHAsxDWjP7fejeE+C4MO7f7eH8N8Nuum
 2txeD15gGmngGQIeP43nqEv5Gx8qKURKkq4CHfgp21bcZ9qUwpEjIQQY2bis38lbDrl8
 qwxQ==
X-Gm-Message-State: AB4q+uFjjn+as96/yGPwEHWX4iy5SmjRXZvp52w8F4KRCIas5vB/ydvn
 Ysi0wPoX4933kNObMVSBQHXH0E1XkoA4FTGKp5H1F+/esIbU0CnMhvgz5KiPt1J6atoot3nV+Ei
 aFG4yB9Ac2Ym8JhBJ2AhppsrYsFtSbWkLZYdkvW6SYPUvS5UNpzmkZX3tzTv7xsqpN+vRcMOABn
 wvb6tDNUDCfB16k5O+J1QbJVyg1DNWl9JH6CSNGnKoYstJNB+HU96I9iO3IaD6X3zw9tg=
X-Received: from qklg19.prod.google.com ([2002:a05:620a:13d3:b0:946:7d9:9d53])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4409:b0:94d:b6db:b053 with SMTP id
 af79cd13be357-950482ccac4mr611935285a.0.1797617309910; 
 Fri, 18 Dec 2026 10:08:29 -0800 (PST)
Date: Fri, 18 Dec 2026 13:08:24 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218180826.3379252-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/2] tests/unigraf: Fix EDID validation and MST HPD wait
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two small fixes for tests/unigraf/unigraf_connectivity.c:

1. In unigraf-connect-edid, validate that the EDID read from the Unigraf
   device has at least one 128-byte block and covers the full size
   declared by its extension count, and compare the full EDID against
   the DRM EDID blob so empty or truncated reads cannot match vacuously.
2. In unigraf-connect-mst, wait for igt_default_display_detect_timeout()
   after deasserting HPD before snapshotting already_connected, and skip
   the duplicate deassert and wait on iteration 0. Note that hosts
   without an .igtrc file currently get a 0.0 default detect timeout
   from lib/igt_core.c, which is being fixed separately.

Cc: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Kory Maincent <kory.maincent@bootlin.com>
Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>

Mark Yacoub (2):
  tests/unigraf: Reject short or truncated EDIDs in unigraf-connect-edid
  tests/unigraf: Wait after HPD deassert in unigraf-connect-mst

 tests/unigraf/unigraf_connectivity.c | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

