Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C480D606A336
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 17:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UtvOoH2O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7509810EA90;
	Thu, 17 Dec 2026 17:33:14 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51FB310EA90
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 17:31:59 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5363763b556so18248351cf.3
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 09:31:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797528718; x=1798133518;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=RTBrp5ToybzqWWerKSPP2E7/pTDYuZmIXmXPD3Dbt/M=;
 b=UtvOoH2OW54PsE14laU3GSx/xrZcmciLu/XMBj76m/A2/QtHgAko/7Ii4yL2qtEq9a
 O0VP/AM9pezhorzklImDMMJq7L6TgtEyQu3xmtNDQbv3fn1Qdm5yBSsDMkG4pFcAcWn4
 vJGzYi7+SHvHydpNMEBXg//n5jWK3PpoNyD19sTXoeBaaYVtbzLvyB731SMUSauSmAZB
 RBnEj4uQ4+b1uzbhPef1RygtZYdZpUdBPzud/sKZB8nJeg0WqlJuVRQIW6ux86wuHy+o
 XXFfcj4NQjwexgcOQpisCSwaY+p2585Vo5SUUDez+QA9lVhJX5iphM/14Es53jF46Htl
 bTpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797528718; x=1798133518;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTBrp5ToybzqWWerKSPP2E7/pTDYuZmIXmXPD3Dbt/M=;
 b=y49+srx4Dw34Mb2b3+hqsfvEWtDE63V1bRIhR7iFyB/s45PIoV5hlh4/GRrKmGKP3W
 yjb7HyS1svC1LnC6GmCjnTPRUri96NG1tqYr+nJHveRmvpeA1QBUUjYv3rWZraHoMmqG
 15wYQsf93AMri0FlYm1QwLSFYDAn6KX6go6dsfrxR/rfK/+IYxVgRmDnkLJkWpy3ure6
 8z+yQp7XVTwBeEoy6N9+6l/JwX+wg1XF7NvObTrnVUhAalbx1+GmzEHH0qgA5MU7C89n
 bRKMA8DMBqk3jpHt1jKt1vPEUy0bz4+dX/INzMkP+Q+RXrfZOThW4EGCjpSd+TSbIZXn
 geUg==
X-Gm-Message-State: AB4q+uHeuLAG9ka161q7UV5HAsNHUVMOk+bJWayUkmBb+WzFdhN4WKS+
 3UsoeswwT/08Bos3+wQw1+QleUqEEnh42Ze6xVcWDiV2lMk7BBsJW+AzX7I44sZcknVBMmQqxW1
 fGrxSViSy6HGwh4gMDdCRFw==
X-Received: from qtpl14.prod.google.com ([2002:ac8:724e:0:b0:536:18bc:b19c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:490:b0:560:3448:5359 with SMTP id
 d75a77b69052e-560508ed557mr38636931cf.5.1797528717651; 
 Thu, 17 Dec 2026 09:31:57 -0800 (PST)
Date: Thu, 17 Dec 2026 12:31:56 -0500
In-Reply-To: <aldigffpa64xstxf36tbs7hdzsfu4en6jrratucuvnfxu7cxxo@s3kevxvt7vyo>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <aldigffpa64xstxf36tbs7hdzsfu4en6jrratucuvnfxu7cxxo@s3kevxvt7vyo>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217173156.2191362-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] lib/igt_aux: Use pm_test=devices for suspend
 tests on Android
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

Hi Kamil,

Yes, please drop this v1 series. It was superseded by v2:
[PATCH i-g-t v2 0/3] lib/igt_aux: Improve rtcwake probing and pm_test handling
https://patchwork.freedesktop.org/series/181871/

Thanks!
Mark
