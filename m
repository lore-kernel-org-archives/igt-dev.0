Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC52606A331
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aT9MfvUI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACC9010F229;
	Fri, 18 Dec 2026 16:29:20 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27844113872
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:06 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9211d51dd37so53742536d6.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611225; x=1798216025;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vV4kKcE94bqS6RbfAQiJKdNeucj7FH/cSyzXt5xZmrI=;
 b=aT9MfvUIIy3yOK+AvXjPXDEDjtVJUKY95t8GAPwxdkpTZV/bkVOksRNx3NEA9cU1gS
 rQaqDxQtqi7w592zYQ6arkxU8bu8ufargdeD/l/ve0H7y4S6HTzU+T+uZF3WfsbI72TL
 4ckFHSA0e7h7tkl5wWsNia6Bf90Y/Q5OrhSpALDZ0FO7u/p/TwVjFeSfGwpDvqyvGwY5
 6zZPzFSTgJ9lu0kcwTRayX9ubBp5lLQcdKPNsf2UNm5VS0PfKZbjXUuohSlCMUjan4ON
 BF35EE5sNvNQ+cz+cby9RBWSv1Cu/xcI8SlzaWQWdeUjAwFP/n3/37+s3zMhvA0sllnt
 paVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611225; x=1798216025;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vV4kKcE94bqS6RbfAQiJKdNeucj7FH/cSyzXt5xZmrI=;
 b=RIDTaYxZ+3j0YH6/Dynv106rf1xzthc26gwcNgymHtKj7IChUf1c730LLf+HaMUtsq
 KH5Dx43RVSiI1FtE0MX9kHNiMZwjdUaPpvH6LVyM3fCYTGCN0vA//yU6PHs4VxrJR3w3
 QBNlG8auVqQQoQ0c/89rj4sUHAzq7zvECxwPiYW+YLxllHZfkuBiLdgvDpUuK/zn+Yir
 LXWtG9D593jDoH1SCB3kerOhcodECtvR+GHsKRCybNJLpJV2h9IhUyCFrFaIs5CxQj/N
 DQHj+TqgrJFOfZxyovwAHZJqCggWpZic0g9YQP/blPq0TpoyfZn41w3rUSbSe/OMFIQv
 V7eg==
X-Gm-Message-State: AB4q+uF/ceUeNPq1sCc8SjKl9FM4Ke3e5NBzDiHThcHYdbAhW+u9HAM4
 yT28W6ANLOFb37NUNLUTWavq2qGDfI/lJ2hILIq9f4alFPu+h3UzY/JcvTqZYaMR8I603/Qoa/y
 MP+Opgpt9T+4ufbXfzuCHQA==
X-Received: from qvij18.prod.google.com ([2002:a0c:c352:0:b0:921:db77:e2a8])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:398b:b0:924:2a94:9302 with SMTP id
 6a1803df08f44-9245336282amr117020926d6.12.1797611224738; 
 Fri, 18 Dec 2026 08:27:04 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:04 -0500
In-Reply-To: <tkxesxdviomclvy3yrcqm6cwchcytinhx3xznghicarttj5czz@b5diqeatrpnj>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <tkxesxdviomclvy3yrcqm6cwchcytinhx3xznghicarttj5czz@b5diqeatrpnj>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162704.980841-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 3/4] tests/intel/kms_flip_tiling: Fix old_fb
 lifetime and lost-event hang
From: Mark Yacoub <markyacoub@google.com>
To: kamil.konieczny@linux.intel.com
Cc: igt-dev@lists.freedesktop.org, bbrotherton@google.com, 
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks Kamil. Sending v2 as a standalone series with the Intel
kms_flip_tiling maintainer Cc: trailers added.

Mark
