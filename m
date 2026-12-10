Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BEF606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b7C5k194
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0D8110EDBE;
	Thu, 10 Dec 2026 20:22:24 +0000 (UTC)
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0B68C10E07E
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:18:27 +0000 (UTC)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b501e92b97so2147907b3.1
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796933906; x=1797538706;
 darn=lists.freedesktop.org; 
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X+ldd1Ps5AD9u9lTK0/PvbpIUfuPlbRLljtXP0ZKdTo=;
 b=b7C5k194eFUm/jckMXmLxERx1OKReGY47OUKKXd2/31bwx+qUGA4BnNz7OmsvABKpg
 0G9Q09tIu32B4pS7Tb8Z2ycCBmWDHQYdCN0z6pS6ZHlWoAcCsaAp9t5R4lu0q02SzwV1
 i7rcGmn8euslyoXt6281v8WBuKS67/I6NqVISOkBjn28y6JoXdiH2WfaQ8XuDpO9mPOH
 +4P4eBPZ0UQLrwnIr//SvwTaebv43dhsb1KHqJK1hF7HckJjrDeFHZIDy8jPr+85B7f+
 tHWJCk9jSVj5PB+ZqF+oQw2sfseDXg/gylpbU+KKpaPH4aES8iY79znB1pqkDYMpqhop
 aHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933906; x=1797538706;
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X+ldd1Ps5AD9u9lTK0/PvbpIUfuPlbRLljtXP0ZKdTo=;
 b=2YUoiPhmOqtN5c6DoFqAlHDa95xuXieDc6dhNGqkIzJUslbHJ/MBo30dGIKiABWnhA
 2Il5B+MTCAOhJA/ppaFj5H9/5YPgSVnQ89NOdpnBrx6LS8AuciRKmcbvpKS5ZD6zl33t
 c3rK2EG8Se8QOZ8G4SVJ2TMWIb/Ovz9qY3seDncato03chh6zoCzEuSFsmbfrBRPr8N7
 mxOzjQ1oF8yqamjMeScReRL1+TiVZx6qJbsJnugbrJCKfvVNSXhQUaaeml412bYg7eMx
 NiCw26n/dwnLcak4D0EKKFkqu0oJqiVz3T2K8l1wr+jKWuHIG0o8juaxZXZIzTV1Xbgu
 ZwvQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFOtMUkapNezyrR8XPKHXz4+hq+N7Zgm6xAenJ3MOrGa7QeUB1wqJk2kNg343F3Ku7smUAk0Bj/@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8I3pv40NKbUk1r4zV5EF2hbsugzoa0Kduc78LuT5anYZbbfuzL
 22MoC3yy9ht3JvtjjECWEm2QXqIdpqPL0brnlqEjUbXye8hgT8CoW62CW+UFM+vhBeZQB3eUoal
 LMm3fiMvUnZbEkA==
X-Received: from ywa23-n1.prod.google.com
 ([2002:a05:690c:9417:10b0:8b7:4e86:f7ab])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690c:f04:b0:8b4:cbe3:278 with SMTP id
 00721157ae682-8b75ea90332mr965167b3.22.1796933905548; 
 Thu, 10 Dec 2026 12:18:25 -0800 (PST)
Date: Thu, 10 Dec 2026 15:18:24 -0500
In-Reply-To: <20261210151908.1206970-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210151908.1206970-1-markyacoub@google.com>
 <20261210151908.1206970-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210201824.1063133-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 2/2] tests/kms_plane_lowres: Fix framebuffer leak
 when skipping a plane
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

Optional for v2: the plane type and first_sdr_plane() checks don't
depend on the allocated FBs, so bailing out at the top of
test_planes_on_pipe_with_output() would also avoid allocating 5 FBs and
running 3 commits per skipped plane.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
