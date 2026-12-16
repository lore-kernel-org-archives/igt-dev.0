Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B06606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 14:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=T3r9kTNU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EE3291129A4;
	Wed, 16 Dec 2026 14:29:10 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FB771129A4
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 14:28:01 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-946038e22f5so489465485a.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 06:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797431280; x=1798036080;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=WEIuzwAd6RPrhF4R4JgGXftdhO3r7DfrRPOWhE7YZ1o=;
 b=T3r9kTNUOo0k5n/BJ0xdqLi13JZ37bsr8a4gEwXngTD8ersb5cjwLmHQkAvCLWopoN
 m53DgYrF1VZMnggkzGCdHeKKb4Lx805aWjJb68rIB5LSwdx4t9u2pTFyjO3rxfzoqmrV
 hSZPNUIzRpgbr3BF1UnZepr5R6g2Vp5uJP04s+hLHW6AmD40W0sanK09bnB9yYI6sLBR
 8s402NYDcjVEBHkz3exdKFBCfOl3GBTxqrUlH4KhsTVsbVASw5I64jgZFVVNk5iCIyEh
 Eq3VLqX12KRcDa9o1VHpNWBEUygmDjJqanGBjHK2QKx9bLDPuFFM37akXj/It3VHGh0X
 I1Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431280; x=1798036080;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WEIuzwAd6RPrhF4R4JgGXftdhO3r7DfrRPOWhE7YZ1o=;
 b=rfFiXAJjjUt+ESnVSh8PlZiQB6bEQT6Tr6qOSRReEuLMYSkPyz6aSM4esY5v0mGIfI
 GFo+fVrxYUrEvZxExG5EqGhVWyd24Z501HKQUbvX+tOsJGCWS6gD61DqZPQveOlr1mGB
 IjWDhKConWDEIu7B3EM2aImiUXA58zBURXfbbcLyfQSGoKBfwM+dWoHIZuByqvX5y1Ri
 aF/IEb2wLs6G4F+lw2qcp8Yf9/4vifbEVvfWwQbnwKepPmFSjPEo5utqllWmQ62V6hXE
 gLlWnQZK6Z8hN9CDh9pPktku7Ir2RwhMQ695DxN5Ok5QnBVx9uJd4Ky2C6jIsrMB89Ju
 lJbQ==
X-Gm-Message-State: AB4q+uFb9Of20K/3wWcny1/0cTr8QKKz5WNdfX5yNrKEZhMH1o2icix/
 MKcUiJ06uq4t5LnRaU1Lsvo81DXpbgwQucz+G+WqbrH0TEqQ6fO4kVPR5+vuHRs6oQxzQxXocx8
 srOqNvHk6G9AkMiti2fQPfgKpA+iVGfXepz85erWlCi2atn2W3SZS9KTYCkI0IeZ1iEN2uBb3TW
 zfzXAIY3q+du+JtJfT+LMlPCIzicyTjPkN2QEKAV0+Zu/T8D6o86VjcivBL00NmVYXLPU=
X-Received: from qknrg11.prod.google.com
 ([2002:a05:620a:8ecb:b0:94e:3508:8eef])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:28cd:b0:93f:43a4:a47e with SMTP id
 af79cd13be357-94d46a9c148mr551811385a.43.1797431279667; 
 Wed, 16 Dec 2026 06:27:59 -0800 (PST)
Date: Wed, 16 Dec 2026 09:27:55 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216142758.3713717-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/3] kms_hdr: Fix cross-driver bpc, CRC,
 and FP16 format guards
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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

Fix three cross-driver issues in kms_hdr and its bpc helper so drivers
without bpc debugfs, pipe CRC support, or FP16 primary-plane formats
skip cleanly instead of hitting undefined behavior or assertion
failures:

1. Skip unsupported drivers in igt_get_crtc_current_bpc() before
   reading debugfs instead of passing an uninitialized stack buffer.
2. Call igt_require_pipe_crc() in the kms_hdr setup fixture so drivers
   without pipe CRC debugfs skip instead of asserting in pipe_crc_new().
3. Check igt_plane_has_format_mod() in test_hdr() before creating the
   probe framebuffer so drivers without FP16 support skip cleanly.

Mark Yacoub (3):
  lib/igt_kms: Skip unsupported drivers in igt_get_crtc_current_bpc()
  tests/kms_hdr: Call igt_require_pipe_crc() in fixture
  tests/kms_hdr: Skip unsupported formats in test_hdr()

 lib/igt_kms.c   | 19 ++++++++++---------
 tests/kms_hdr.c | 11 +++++++++++
 2 files changed, 21 insertions(+), 9 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

