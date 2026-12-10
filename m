Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56510606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EnVVX9Wn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B992B112E7E;
	Thu, 10 Dec 2026 20:21:25 +0000 (UTC)
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com
 [74.125.224.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 52239112E94
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:18:30 +0000 (UTC)
Received: by mail-yx1-f71.google.com with SMTP id
 956f58d0204a3-6804dfffdcfso310263d50.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796933909; x=1797538709;
 darn=lists.freedesktop.org; 
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L//33Td9m9FBa3XPLu493VvLVpQfIX3SpVx3zd4GwCg=;
 b=EnVVX9Wn1p7VRhkP28z69gydOvmb9hhRxp3cOpHS4b4bfwT4JoxCrsCDzdStnQftDq
 CgjWvXleaxkjSn2efmLBLSIteD/6fBmCVwcbZ0fdmpa8eQy7wz1MyEw7IRlOM2P5tEVB
 c9jaKFwfPcpH9TfwaXOJhCakOlOJfsIRIRPP0tcQ8fJigc2Ab0H9U4pPTEKl0eNzKfr5
 flYat7P9+5J1YEYd+VKejoQB94/h3UqwQa6HwVapbjw5E+279aymoudQdt7wdf3Zxsi5
 2P9GV654UOnh4K+Wulpg5iD5KekBqW2FMSKEcvk1+mBXHmZ8ClDIhWKd/ECnQhD4NuqV
 JYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933909; x=1797538709;
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L//33Td9m9FBa3XPLu493VvLVpQfIX3SpVx3zd4GwCg=;
 b=d8LuaIN76llTZj4Ei2xptbugL8JTTlURor1NpfPFB6BPe23TdmdkFvlCucrEiyEnEy
 rvtokferWH0uPbqBTUrLRW0ks5eHyfv7+ubc6j3kpqCo7ETRsysEXjaEEr4RH3w8FTiC
 +txBi180s8K36b0cuY2hXurMCnAwXhKoK2Gx0EPtx3/Zwxypf+mvZStlxCEs7gEOy5xa
 2PCU7vxApto20SJlbcCjXMqno0J9/eZ5BvQdbG8/drSZW5Z98Bnw6yV4ge8M0NbbzsrV
 ZxJdbz277gmlEUjl3eD+pEE+Y9LvQpT9F7/nnwcX5w7JfLiGwP/6LJiwCqFb0/ZD7l6m
 /OKw==
X-Forwarded-Encrypted: i=1;
 AL+hErGt0GvjGf9kbEclm1eXMOKoSyplU8NZLV5fcFx67/4x0X6ZKJSaL/42FQav3+u1Lp2O6NrM7dyc@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/v4KTQd6jqjTORVpgD5Kds3VNllG08++tRk2o89iumJVIdfl5R
 sviRIs33fmupzZFoTjvu86hLHWioCOu64iKRh2PSbwd2KbQdTteYfnGI1XgS1dDoKzYRyl+nF5n
 DVuR8Xwvh7qYghg==
X-Received: from yxsk8.prod.google.com ([2002:a53:cbc8:0:b0:676:8cb1:1273])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:690e:812:20b0:67d:b08b:ef96 with SMTP id
 956f58d0204a3-68050234243mr184826d50.81.1796933909010; 
 Thu, 10 Dec 2026 12:18:29 -0800 (PST)
Date: Thu, 10 Dec 2026 15:18:27 -0500
In-Reply-To: <20261210154922.1710566-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154922.1710566-1-markyacoub@google.com>
 <20261210154922.1710566-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210201827.1063793-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 1/2] tests/kms_rotation_crc: Scope Intel-only
 requirements to Intel subtests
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

Two small notes:
- Worth a sentence in the commit message that drivers advertising 90/270
  rotation only for specific formats (e.g. msm DPU inline rotation on
  UBWC NV12) will move from skip to fail on XRGB8888/linear.
- Follow-up idea: now that rotation-with-cursor-movement runs on
  non-Intel, test_rotation_with_cursor_movement() skips on <= 64x64
  cursor caps after creating two full-screen FBs; hoisting that cap
  check would prevent leaking them.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
