Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54F4606A32C
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+WPPymo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5DA2210F7D0;
	Mon, 14 Dec 2026 16:27:10 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6112610F7C8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:25:07 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-92179251e32so58935586d6.1
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797265506; x=1797870306;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dZ+fYZ7SvNcvxcNXfSYTG3PHXqBuZGIJuKjBoZi0cYE=;
 b=S+WPPymodjxkbr9xF1941PZETMAg41nFV+q4DOP9BbxfsL7ZRwA9tUWUIEt6k+bG88
 dSjnmz+2MT9sp0F5YHbXXOEC2+f9gYNsvoe01AOupGtsedZFtldam/Yl1V3FjobG7RRZ
 2PVDbVrAc/oNrwZPpnXxf4AHTXpy+SsS8FO5qmpRg/kL4sAFS+NZ7QOguCAbvBvNN61Y
 ZmG8DgRlZ08YZTDRvrskNg10DWgUaE46p+GUYpBU9F5/jT1U80XDYyZ/RSQNg/iI0ssy
 ZyX4hMT637LxMP83Um+BHAosveftPIH0j9PV5V5bFTrlD3xx4gs3JiF1e5M9U+uwapjh
 iWEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265506; x=1797870306;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dZ+fYZ7SvNcvxcNXfSYTG3PHXqBuZGIJuKjBoZi0cYE=;
 b=Z3XlmRpHGM/QW3KcW1P44rmAiY7+ROBx7xa4TI7JkleAZGSaZU8X+HKZsKAWEcNo5E
 4kkpgmZwJMzIfl+8r3XriU+vcLx6nL88KZp2ixV2IAkDSjtEJEHv5CkFwZ9UwlFvpDuz
 m+OjBAVFQ1ybYcTtEP7CmBqjM8Wrkao/ddWwBq7kAZp+d9BeKD8DVrj5i8rOKbmBLE8B
 hK+oSVzoFbkbo855IKPtZAIXpnfNCmQrO58EglJfB+6SNT+bzTXitod+ZoVGyCKKNCIb
 vRpEJ386Xr5YbR+STojzILH/COvhU2mJBfY8yA1xUDEA3XESVx9yi3mQM0yMZzjaJESm
 +XVg==
X-Gm-Message-State: AB4q+uGiIZSD/Far5o+t3aTE+utyWYpCDtQuCp/vQpylusK5zyy/a4X1
 0bGDHxdzwXn3c8d53AOye8AQSev5ECtR+CZIz3tWAj2CrXYHaA8Ix4uRqBPq8x7oAfymJtsLqRQ
 vq+7puCRLmXT1hjmqxc1Wt4X+tsTp7Y3YuxnHC8F+QoqbhY8TeYLZecJQ9IJPdRRXVg684KtfNJ
 5/UvHPm3CB1WdqdllEfoLE7yEVOFA4Hzyp0E0Y3Vdnd5JWtuX6gJ5ljk4JTnv/nJeH6do=
X-Received: from qvbec20.prod.google.com ([2002:ad4:4e74:0:b0:91e:fe23:63bf])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:410d:b0:921:6356:aee0 with SMTP id
 6a1803df08f44-923f5e1f9f1mr147590006d6.21.1797265505750; 
 Mon, 14 Dec 2026 08:25:05 -0800 (PST)
Date: Mon, 14 Dec 2026 11:25:03 -0500
In-Reply-To: <20261212001922.4111813-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001922.4111813-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214162503.1270025-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 0/4] tests/kms_multipipe_modeset: Cleanup, valid
 CRTC routing, partial-pipe subtest, and BW fallback
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, karthik.b.s@intel.com, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, juhapekka.heikkila@gmail.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

Friendly ping for review on patches 2-4 (patch 1 already carries Gil's
Reviewed-by).

Both i915.CI.Full and Xe.CI.FULL completed on v4 (Patchwork 181283
rev2) with no kms_multipipe_modeset regressions:
- The new connected-outputs-crc-check@2x-outputs dynamic subtest passed
  on multi-display shards and skipped as expected on 1-display shards.
- basic-max-pipe-crc-check remained SKIP -> SKIP on all shards (only
  the skip message text changed).
- The only other flagged item in Xe.CI.FULL is an unrelated
  xe_exec_sip@oob-exception-thread-enabled-nosip skip.

Would appreciate a review on patches 2-4 when you have a chance.

Thanks,
Mark
