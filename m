Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CDD606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 23:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Y6d8605F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11566112FCF;
	Thu, 10 Dec 2026 23:04:38 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAEA810E71A
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 23:03:31 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-920fb8b9859so7921626d6.2
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 15:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796943811; x=1797548611;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=828tFnt2jM1mEafoiuj+UO36e6lxXFc+WWAGm6JQ6LY=;
 b=Y6d8605FtGKlaOS7Jt5h0bFSXOeTeVg9cYc38O+v3VqVPpC6iniR7nJcdbykgdm7YO
 bM4K/k/JSRhVCCDTPI0XbEQ/QbHqL60cU9fwNHI1PBSsYYhilcr7HB/15njd2nnFQWzp
 olMZlxstvxQbNDRKmN83+1AV+aDwynX5+fvUzJxilA1UVt7zWji7vELHhVGHHm62BAb4
 oXb0qD42ods8Etq/IryxvETV0XMRswsvVVJA5WuL8fUKVdh8tKaT1IReSlCEMWC5BPrQ
 a3e6tgpsUwG2bXkesjK5+Hh0soT8Ibn4PutuWCGJAhARzggkL9ARhY6iSz1MvY9k8VKx
 ekEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796943811; x=1797548611;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=828tFnt2jM1mEafoiuj+UO36e6lxXFc+WWAGm6JQ6LY=;
 b=MA3LC/bOUlipTjjsRuQhsSL1MVPGJenYjYitnLCg+Lv9dEc0nP+ROQk90lKKsX8NOf
 Ni5pWFbNOavD0putUFZSLJIHOq9K0uuq1saLacDHGF5UGoXk+aFKHR2Cwbb9NSA0YdqG
 zjjOthp4YOkZcCfR6oWIBAw4+OSj/68Lb/jt69H3+KDUjib4hxbygySynT1cFb2HmXrA
 vck0uTXga6zr5f7k6H4wopUB9SWYawwlIyc1jSzndbvbOq2FjynHo/0nSL/0T17yszZC
 rihvEhdJl2S1xJ6P2l4WmJJDlb59K2sRAn4qsUlFLThwMHBtLDKSI4qAd+mx6cACn8Yz
 n1qA==
X-Gm-Message-State: APuU4Z/Fx7pPZzGBPoJodEM5WNndCi/llZreOZiF2oX3p3YjlI9lM0Eh
 gZdhtAB1dvWAulcEwEeN8XT/MLBCt2YvB2aaxWtZT4Ip74+Q5HTLhwzcnQzyIpKhfGifbQNIhKi
 TVjxvCBRHA8cSiQ==
X-Received: from qkbde40.prod.google.com
 ([2002:a05:620a:3728:b0:94a:d091:a227])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4608:b0:949:6d95:f62b with SMTP id
 af79cd13be357-94ae6d0fabfmr99031685a.31.1796943810444; 
 Thu, 10 Dec 2026 15:03:30 -0800 (PST)
Date: Thu, 10 Dec 2026 18:03:29 -0500
In-Reply-To: <20261210202722.179393-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210202722.179393-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210230329.2314583-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v2] tests/kms_colorop: Free sw_transform_fb after
 pixel comparison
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
