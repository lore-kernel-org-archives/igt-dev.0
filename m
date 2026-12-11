Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675F2606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 18:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VroBq0u2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A91110E36A;
	Fri, 11 Dec 2026 18:44:25 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 090B710EE83
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 18:41:17 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949dc497896so156084985a.0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 10:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797014476; x=1797619276;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=828tFnt2jM1mEafoiuj+UO36e6lxXFc+WWAGm6JQ6LY=;
 b=VroBq0u2vkms3a1WKKu25s8L1wlyX6vWHUXza1g1ZRpPPF1c04XPfPR3hu3AuCXIJn
 3iq4aJnPNGBx9UeEBGEAC9R6UPvlb5oi74hx64X09QkSXMceJ+dAVx7KALVvgquGEuzA
 UBesoLqAoIEM6DRNRQ8fFqd5/XTPUeqtEqR7GsYpWYn1lbZcOzj+C/73p5AioTgJGpLs
 QLhsb6DJ03EQ2SlmubHCBakfQix44vC0uBPoIxW47gyQBtD0STkBwSf7+we5JgW4qFDS
 CCDinUVhNPtT69jGMeEVVmvizxnAIIfsnrJBUTvyG+NA06aGFnHztsmPb+JcvTwTQbAy
 +2Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797014476; x=1797619276;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=828tFnt2jM1mEafoiuj+UO36e6lxXFc+WWAGm6JQ6LY=;
 b=f1uoTeYjdmSyaoA6tAeQszvWDMVhj2JTLxuyyPdhEyAslUqvvcTBHVcR+vCPzB8vHK
 IV0AdS3eBIIUo29lBNzdjm95rtvHdh3EZLK1CeZpAONuNVWEJ+GAWQ6Fb6Ru/88Fngc1
 KXmItOvHYC2G2VH+H13CiBC+UEV7IJpTyvIyPCJxl51DfCghzVEw4ZtUleyRInzDCsEG
 I7SBOPSPYkrsep/BjZFwR4UBaYfUbdtsXZnGTk7l36V5c8GQdTyzoX07ahXX+B4TH4jA
 p3a4mn2QpkpOiXBNpkFtu8S//zcSzFIcRJdB6yA49vxcxVxre+Avn4/7eR+XYGEEsi5Z
 27qA==
X-Gm-Message-State: APuU4Z/Jilo9rw4K3nHBLOMmp3BXllK8EXGMU07zS0LOL4flI4eP52A5
 7Fl7nQc4dxPJ1jyDeaORiU/Lj3z3bJl3uAEWHkcIbFekn/azht3pq/NG+a048sj+EnlCpXgTALG
 c/YhD5x66vx4CeQ==
X-Received: from qvnu5.prod.google.com ([2002:a0c:f885:0:b0:921:c527:e9f9])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4712:b0:93f:2cf4:e6dd with SMTP id
 af79cd13be357-94ae6eea6dfmr561046685a.51.1797014475628; 
 Fri, 11 Dec 2026 10:41:15 -0800 (PST)
Date: Fri, 11 Dec 2026 13:41:14 -0500
In-Reply-To: <20261210231733.1754386-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210231733.1754386-1-markyacoub@google.com>
 <20261210231733.1754386-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211184114.3694449-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t 1/3] tests/kms_multipipe_modeset: Clean up CRCs,
 planes, outputs, and DRM fd
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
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

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
