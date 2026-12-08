Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A38606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:29:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VgS3Z1E9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EF1E10E128;
	Tue,  8 Dec 2026 20:29:38 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56D4810E128
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:28:33 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a75bc3bf3so47806485a.0
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:28:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796761712; x=1797366512;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=nakcDfGcwxLoxGvBU4MbSCBYK/3b5eDbMaFIDgneqv0=;
 b=VgS3Z1E95orNbOeHpVSELFOyYsf5RXZ1RtdHgTTAiO1/nntLJ+plr/dne8NqE7YZK2
 lDsfhpPHOeYW8/C5Wt6hyf3yiv+CxeNcU1Jm25ErBoZfPWmsPegzVr0L1RPrF4BE8WOy
 zONi2uC/hIBFzVQar/hBCCaLMFTcVEWMad/kfNYLnzaMNggPnr30n8hfcsupoyM8HwYX
 qTlGaKRUAPNdMoccRrH4URzBVc6Zx26CdxVb9FyNTZnVIpmfh7eMi++848XGGcbXQ8cJ
 gssHePxIJgwi9XypYeO89cT0+6WkqzZ9RE9eEGVWU70zNr6PFPMQXErAQf9NNHHvJugQ
 4fRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796761712; x=1797366512;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nakcDfGcwxLoxGvBU4MbSCBYK/3b5eDbMaFIDgneqv0=;
 b=QrxWNuXZCw1dJzqQCmKecwGx7udx29l74RLpmB6pNGanVImSSiEsWQoacEArZfvp+1
 ftWEQHML1Q1oQGLTNW6ynNcvb7dyLBOToh58ysfdQUBnxL3mub9AFoGKXIoLgA0IjLnU
 C/i/Ztf/hmf8W7XHZdFSA2KKjdbUULgzUlQYZjeD1STtGja0DJQRw8OYn1a1/SIzm33x
 Rt0+761vD8g8p+IZ2VFoVZnwu8B8rPVKT6iXldZ9uOk9+m1JzbtK7ds85uDOuY8SAO/a
 TwIJNrrgoGuumL1EDpc6FtPy+x3j0vR8Cm81oIMr7lWaw4BhXW5/0sPeaq+qtLMUuRjx
 V+3Q==
X-Gm-Message-State: APuU4Z/D49U+0VTclzEq/1XBzYXaO7n56m//cSvBBZBSwL7GkdmIJabO
 2Ul6WfabnBE4yO4T9QE8VimZ05fB9dfQYh0SXykevQcTagnXjYuPiyNwzhX1sYtlJDgc6nmGsXD
 xWCYN2HROqEt7lG3jeFN+LQyTFLyqJSRfS2o02Z2li69pK89rB2DGa1/TqzCYe95zTYfP0JdrEJ
 H4S4YQMiigNj1mat2n5vaELm5LXO+sbL3nXyLTXxmROWwLU1UUBFma8q+CiRKg2I3b2X8=
X-Received: from qkcbk4-n1.prod.google.com
 ([2002:a05:620a:72c4:10b0:945:c3ea:bd02])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2693:b0:949:7502:696 with SMTP id
 af79cd13be357-94ac2f97724mr111765085a.72.1796761711665; 
 Tue, 08 Dec 2026 12:28:31 -0800 (PST)
Date: Tue,  8 Dec 2026 15:28:28 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208202830.1358079-1-markyacoub@google.com>
Subject: [PATCH i-g-t 0/2] tests/kms_plane_multiple: Query cursor caps and fix
 2-display cleanup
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes cursor sizing and framebuffer cleanup bugs in
kms_plane_multiple.

Patch 1 queries DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT instead
of assuming a 128x128 cursor, which fails on hardware capped at smaller
cursor sizes like 64x64.

Patch 2 stops leaking reference and 2-display framebuffers, seeds
srand() for the 2-display subtests, and fixes two latent bugs that
relied on data->plane1 and primary->index == 0.

Mark Yacoub (2):
  tests/kms_plane_multiple: Query cursor size via DRM caps
  tests/kms_plane_multiple: Fix FB leaks, seed, and latent 2-display
    bugs

 tests/kms_plane_multiple.c | 86 ++++++++++++++++++++++++++++----------
 1 file changed, 64 insertions(+), 22 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

