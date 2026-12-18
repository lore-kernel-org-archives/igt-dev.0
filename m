Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864F3606A682
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 16:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=fM//1VNc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3119110E751;
	Fri, 18 Dec 2026 16:28:19 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3B569113878
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 16:27:05 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-947a607ec40so224112285a.3
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:27:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797611224; x=1798216024;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=YAuQTSsxW/215UD2wNfRGM2qPdEdLVhSEiP5zEcAVhk=;
 b=fM//1VNcMoNcHyhRqYjB71ptEsjSWgXwO7OU4TQYeBLUvzQ+CnKi6aQKKVHK7retpz
 6/WRgXfQw2FJfu+oMk4rIYOo3ajeOw1cn/NiTGd10HIEuk6k7UbYrYHCbaZDwVH8svEd
 A9cpsZg0aKlYWSWdsa+wySV+L0Kz4r+8Nk7v+kFU5PXkQrg5Zy7+dhY6xtSdxm4xkH8v
 Wk30EoMdGqT4JUImHuKok2h1CBcjXM5kruTUsH1PmnlGz2z5xh7NnpnquWDhptyrev1s
 tXIF3uF9CK/7Fl3CmvsGn73fxPWrlvGhGvIKqdjq+Erx7h5VHBXSPcWGMZ9HkSs0k1qB
 fKPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797611224; x=1798216024;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YAuQTSsxW/215UD2wNfRGM2qPdEdLVhSEiP5zEcAVhk=;
 b=x47HdQaAwrkDdI0VCCrySxFib12a5mA0UVtjUnyFM1aXVdraPho+0TCwt6ffPj8/tW
 YfcXAtcbgvOVwl1LksAgOGF5+GETB8i3MxleLCK8/jLG9qqkynf4Fu4F7+ImovpjLfJR
 GYP2vRn50BgEAfl0S5zi4rpkp1EiFQyXEqmEjacpu9abnaZtXC5W77Oh+cmdVwL8rjTx
 9sfNx0Vko8W+DpF9FXYihND+R00Z8rENY+dlWGyOEAOziVl8X6TwDmhdzcabEHZ62J5/
 wICXDYMLEZBk18RyKwQzxwiPK+r4GWjNhvfnBAAEWYvUPElBtQkXmduF6JvZwMlAvPPa
 C3Sg==
X-Gm-Message-State: AB4q+uE2Wy61+JMWMbNO2Y4qaYZx8AHlznCLK1vQHNo+h/csY1VvUhr/
 /r5Lff7xDuHS3SwUVfJoQ0WhMLzas68msXZOHYKHpsH1ddfO+Go9QT9a01JMA8G+FXpVCwOjjCi
 BiGmeCz6qJLsFBwtU/lIG1g==
X-Received: from qkak6-n2.prod.google.com
 ([2002:a05:620a:a0c6:20b0:94e:c78c:f792])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4116:b0:94c:b888:fdb7 with SMTP id
 af79cd13be357-94f124d799fmr1192404485a.61.1797611223787; 
 Fri, 18 Dec 2026 08:27:03 -0800 (PST)
Date: Fri, 18 Dec 2026 11:27:01 -0500
In-Reply-To: <j2kxt76haoyjxmwnxo7qlq3wwb6wwnezai5lwbfpq4apa275v6@tpx5dkzoimsg>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <j2kxt76haoyjxmwnxo7qlq3wwb6wwnezai5lwbfpq4apa275v6@tpx5dkzoimsg>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218162701.979811-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/4] lib/igt_fb: Add igt_fb_supported_modifier()
 helper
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

Thanks Kamil. Sending v2 as a standalone series with the AMD and Intel
lib/igt_fb maintainer Cc: trailers added.

Mark
