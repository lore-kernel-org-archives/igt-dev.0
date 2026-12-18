Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89877606A332
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 18:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jLSylrFF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F1C210F22B;
	Fri, 18 Dec 2026 18:21:36 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A57810E798
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 18:20:27 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so37320516d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 10:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797618026; x=1798222826;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1q3xzzyVsQYZuayjuNO91zJvJpUqvU/32nwaeEBcOKI=;
 b=jLSylrFFT5mRkrgK8AF4Nzx1vwBQBRVeXEVPolWEWoREea90BmkJPyc5xosoas2Ygd
 yAZixiEDtfKP73b9h3uYjsdw1tH/sFAc0keRaT/oqd98fIojyIQ+QAnARGyr1okyib3U
 kC+KQFkTwoS1h4s3NIMDLZSjFGYTydx4tJP5nUMbxQ9rMK8ij2edy8i0hIu5ZiXUqEoF
 LwFTQQN8IYAX+qncH8xMbTAO7bimoqd6QRy8EoOtoBqIjUvBMRiKD+FwD8QW54uqCGNX
 gBaiwttcJ69i6AT1KGnZQLJNKymwyFyARY71eUNHSTRvMHhPLerBUrmuVavMa8oQw7DQ
 Mu+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797618026; x=1798222826;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1q3xzzyVsQYZuayjuNO91zJvJpUqvU/32nwaeEBcOKI=;
 b=ItBSedLWC0A8j9uquFytyuHcFuZsBUGCEsc3vkXkPYD5n7IiddkbkuFI7kKdiIF9iq
 F2MXq/RpJ9rhXlGGnfMQhSH0kIJDYJLMXDSdjdoDtPP1n342cMZQgMAGKhjRMoHmkZVY
 RNnMc76k23EVRdeO3DeO8nuT46QGN13CLBpsH43Ag/ndiwkFOkb7T9PCfK2LxLJCmPHL
 7ETRgZi9lO4ixhZSY/jX1RKD9VcVDvUvdvzRgJiwwXx4W/linBMr4a81xOQBKDJSM1wz
 kCIB5exuwZ6MNBya6p+jZoG3k3buZwVJGjLcM6VDn4/iMNRrKJaNukWRA0XSuwhyWR6k
 EY4g==
X-Gm-Message-State: AB4q+uG3dU6NicHozHfPh72608EkGymE7WRTdelo0PlSuo5zpjuylfmY
 uY0+oJl9AluTHNS+ryg1MPn+w93UROGk8Mb8CFRi8OP4j431hry0QJRbUkxxguK0VY3ap6dqwwZ
 TNfGWyB5sJbdGUiRBXqsQNxe2eFw4+848e7ydaAJUn/LYMzYEZo6HT+b4O+ZOkF7g5pc6KIbYxd
 gVch9kDHdUUCmYKiREKCJr/rlWE65xHdQz25xbJZAaSKdHPUvHKUhgPAiVFTQ0afODPP4=
X-Received: from qvbea5.prod.google.com ([2002:ad4:58a5:0:b0:924:5b9e:3912])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:d0f:b0:924:389:9e6d with SMTP id
 6a1803df08f44-92460018542mr57675966d6.0.1797618025552; 
 Fri, 18 Dec 2026 10:20:25 -0800 (PST)
Date: Fri, 18 Dec 2026 13:20:21 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261218182024.3622464-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] tests/unigraf/unigraf_lt: Fix mode lifetime, init
 order, and output enable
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes three issues in tests/unigraf/unigraf_lt.c:

1. Copy the probed drmModeModeInfo by value in
   init_output_and_display_pattern() before igt_output_set_crtc() frees
   the connector, fixing a heap use-after-free.
2. Call unigraf_require_device() before igt_display_require() in the
   fixture so connectors are always probed after the Unigraf device
   attaches, matching unigraf_connectivity.c and avoiding reliance on
   HAVE_UNIGRAF.
3. Enable the output before the first long-HPD pulse in
   unigraf-dp-link-rate (checking output and max_supported_rate > 0
   inside the dynamic subtest and skipping unsupported rates before
   touching hardware), and enable the output before reading the initial
   link parameters in unigraf-dp-link-suspend-resume.

Mark Yacoub (3):
  tests/unigraf/unigraf_lt: Copy probed mode before igt_output_set_crtc
  tests/unigraf/unigraf_lt: Require Unigraf device before display init
  tests/unigraf/unigraf_lt: Enable output before querying DP link state

 tests/unigraf/unigraf_lt.c | 65 ++++++++++++++++++++++----------------
 1 file changed, 37 insertions(+), 28 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog

