Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2725606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=o0hE4L/d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78D6A10E1A0;
	Fri, 11 Dec 2026 19:16:37 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4818110E1A0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:10:02 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-923e7acf45aso17548436d6.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016201; x=1797621001;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=uSL1pXnYMo89fhTX9wcTSGboC7zrYsUolY7QYlZnjOc=;
 b=o0hE4L/dwvyDUL71A9ASvMAiYMD8g2Lw8SqEc4ydga+3LVDohO8iWoLfc1FjPwFEzU
 6yzxCNy73egxj2dBIYH1390IR4YMy0ezoinnvVzEmrSDNFoDlNceXDpWnWj//ENa6BIb
 FuBRY16d6zfrv9NOCvb+JlaRsadwbZ8KwPSs6aufwdf3pXvMYC480pPSsDfxo5fV4UjW
 s5xfvpNTC2KTgKvaXftV7PDZDvS765vQG0UqQfK72aYLukRdk7XzTw/qV+5PL63a6QZD
 AaCjpHeETosS3yGzKKlSlXWrwIwD+1LyilWiVNSc3uZpvS15sIhPDheePijPJyHSDErR
 qdcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016201; x=1797621001;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uSL1pXnYMo89fhTX9wcTSGboC7zrYsUolY7QYlZnjOc=;
 b=0RwT4ua4dNnWUCFDe98yWULJi72ltv4fNwnTuh92unGXiFFgL/SFR/LbFslxiFO7yH
 CEE6HiNS+/x9wtXZiZXZX3kn6m369F2jYm3gXE9NIivob7JofKk8+PGLbvILiU9uqxmV
 vmcj0dYrmqHbDhC44aRXClnMLCs96qGV4Gz6BTKDlK4anZEklAJB2rpbUHdRhScbWuXW
 Alp829zzXn+ezuJEYm3eURWt5z5fNkCCTqdHCuz7/Oj2aCDSfYPh9gDh00yuUlm+J7Ma
 Ti1uvLaqQuNwHnaAY7GPpaHvzBjTNHJ+BD3lfP3uGLlf27JEpZRIMaAfj3yQLXd62AuS
 4VOQ==
X-Gm-Message-State: AB4q+uGYjx1xn3jTyBpt+YiChc5l5AVbr56y+E8j88dcvqC2m0HYQIGi
 3J/s6m1ajhr4nFt9/9jI3eVyZxOFoI8Z9dbClOIDSpxNLwY9mDcNVJGKIhpUYpyl/Aly8wVs7TN
 zZhPXxMrptjPQD60JA/yZJA==
X-Received: from qvsm9.prod.google.com ([2002:a0c:ee49:0:b0:921:d42a:a337])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:5094:b0:923:e159:801f with SMTP id
 6a1803df08f44-923e52a9de7mr48382166d6.9.1797016200961; 
 Fri, 11 Dec 2026 11:10:00 -0800 (PST)
Date: Fri, 11 Dec 2026 14:10:00 -0500
In-Reply-To: <20261210201822.1062776-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210201822.1062776-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191000.2472110-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/2] tests/kms_plane_lowres: Guard
 intel_display_ver() behind is_intel_device()
From: Mark Yacoub <markyacoub@google.com>
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

Thanks for the review. Both fixes are in v2:

1. Added an igt_require_f() check for at least one
   DRM_PLANE_TYPE_OVERLAY plane at the start of test_planes_on_pipe()
   so overlay-less CRTCs skip cleanly without touching the
   igt_assert(tested > 0) guard.
2. Updated the commit message to note that indexing plane 3 on CRTCs
   with <= 3 planes skips via igt_require_f() in igt_crtc_get_plane(),
   not an assertion failure.

Also Cc'd Juha-Pekka Heikkila, Karthik B S, Swati Sharma, and Kamil
Konieczny on v2.

Thanks,
Mark
