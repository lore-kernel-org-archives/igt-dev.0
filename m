Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9076C606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 15:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pmsbm6ky
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 15E4A10E292;
	Thu, 10 Dec 2026 15:20:19 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8622310ECE8
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:19:10 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f2005ce21so426207085a.3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 07:19:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796915949; x=1797520749;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=UYXFb/Tr0XP5DAqGSKG0ZU3MetFVyDN9Y1sIu37rx+E=;
 b=pmsbm6ky77KyIgRrbVx94KeZwesfa1tuYTISKqNk++z8h2KbYzKpPFzBqqmW4ovjcC
 I96HScRIwjlty9jplAOmNHrTHAkX8M8ALNAQSWxYb4s+qQmO2U59LO7RdLgzkS0XFxOb
 vV7Pwm71LW4knW0VXrmxj7dyr/318END5voJ1kVxx8u5UhD5MDOSKCdJGsErTzSYbhi1
 ZlJj2MbvUoF1eSdzx+Gob2o5JRSJhdxZEvOVjzTqX1CG+CBB2fcAGhIuJ0EEP79yqHGG
 DhByxOaOVODUKnB8ZUIhX0OeWNJfx4bDRsfNGZotgnDftBG2fAteSzuhB01rqG+VGgw4
 Yb6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915949; x=1797520749;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UYXFb/Tr0XP5DAqGSKG0ZU3MetFVyDN9Y1sIu37rx+E=;
 b=Cz6M6bBR2WCaDrrPvAdcrqn8w/XB4v7SSYlyHrGcJ8UyS7uUedpL4IAxyZeVEKtDfF
 mHTp4EzXvlDqRwf6ZX4TASm4eprMuGND8mH6PzKBvSt3piWGYMNUYZo++SjSUT/eFAEc
 95KVT1nGCkay9E3tXLhfrbNFpxXoYzdQFWCU0q6m4NWqUmHh08UMBHVPQMfnQhfpjIch
 NSlOD5sRq4q4IVcy5sKCaWaQ6fyaHkTxodC6rgiosC6Ea3vuQBN7nEV+OV9uNFHclzJI
 OOl0mr9ewU76b/NBJ3dDln5kdK6Pr1xFF5RaW6k2dpVZ2tGwArVau763bDeJTmVXYe9U
 4eaQ==
X-Gm-Message-State: APuU4Z+7xHcMVvYGPlOUHTwDPstShWcpDp29x8IuFUG8TvBJR1zupF75
 Rq+dDEaPgptIg9YbP1/cTlZSx0gwsuT8PrXQzGBvP6CbTlnKCGxC6SoQNZaAo58oUDAvCF436dJ
 mQ+OozvrXvYR8r39d2iiWuZDAGQzulJPz0Ylc0tRXl93m2G3THE3SkXSJoRZsKRqZ5Fb95Z7fV3
 NGuFo3TA7+O9NI2R4tDkMQB0vEazyBmp53G6GzabWXCkz7ZW7/xDYDjl3/mpden411XIk=
X-Received: from qkf21.prod.google.com ([2002:a05:620a:a215:b0:945:ea5e:43b2])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:284b:b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94ac2f9586amr1111910985a.70.1796915949024; 
 Thu, 10 Dec 2026 07:19:09 -0800 (PST)
Date: Thu, 10 Dec 2026 10:19:06 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261210151908.1206970-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/2] tests/kms_plane_lowres: Fix non-Intel plane
 selection and FB leak
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two bugs in kms_plane_lowres:

1. On non-Intel devices, data.devid is 0 and intel_display_ver(0)
   returns -1u, causing first_sdr_plane() and is_sdr_plane() to index
   SDR_PLANE_BASE (3) instead of DRM_PLANE_TYPE_PRIMARY. Guard the
   Intel display version check behind is_intel_device().
2. When setup_plane() returns false (such as for primary or cursor
   planes), test_planes_on_pipe_with_output() returned early without
   clearing the main plane or removing the five framebuffers it created.
   Jump to the cleanup path instead.

Mark Yacoub (2):
  tests/kms_plane_lowres: Guard intel_display_ver() behind
    is_intel_device()
  tests/kms_plane_lowres: Fix framebuffer leak when skipping a plane

 tests/kms_plane_lowres.c | 42 +++++++++++++++++++++++-----------------
 1 file changed, 24 insertions(+), 18 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

