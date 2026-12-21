Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86532606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 20:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VU6kSkmc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33B4610F9E5;
	Mon, 21 Dec 2026 20:38:45 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DC6710EECF
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 20:36:58 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-9248cdb1a9dso1026486d6.1
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 12:36:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797885417; x=1798490217;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fBNzSH5VFm2oPStCIqxK6JU7v+xi9hb0gT7DTONJs6w=;
 b=VU6kSkmcxs08JX6mO/7SgR0hZ8ndmS1Fb/K3GPwLH4nblMtjSP5a5ANRXGvarPiRxs
 BGoUEvcPzlccUXk7B+5liKadJOaATdU0yDlfjrNWXtt9QQg9ncggeV0zIPxJO7Jac1fW
 2MqiOn7fFItSd45xk7MgvX2D1k+1pBGBh8nZzN7S/CG16oyyBM5IKtZQgYnBrV+R7E3H
 NDf70PEgvUoD+08bjz8HH6zv3J8Y+rpSiNtJWZ9ajW6ikkkGupVvgYyBo132gklRuDQB
 hFj06+DJmUN2t+mWW7plLfyDdLcME0+fpYagrSCDzBu+3qjOLtORYZpRBZRcAfj1QUmo
 oE2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797885417; x=1798490217;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fBNzSH5VFm2oPStCIqxK6JU7v+xi9hb0gT7DTONJs6w=;
 b=kS3B1TLJFrp6Jo+xcURustmaTEe0ecvFk5p3CKlf0ZbMlIY4hWL2mBpyQrnNiIDpLs
 qR4cL4BKDj74b3lEYWEtXonhC0agjyIYaCKi8nyL9iNdDltudmJvnxzcWz7zICszoBFp
 gcEjH4ONfIZXe+5quy+JGaMKiNgLlqVFvAPiHZCHSU0VXAinRkm9xs8tqvc+JuJpuZx0
 BmWmfme7svmlU7gA6A0uPWXXVoVcuxB79O7E/fYLszHqFgyyklt9sr00SqY+Lwxy6/HG
 q1vXxFOHls5d/+P+BIoHfWA6RWr7rxvegiFlu6ga3R+i0s31cXT732OY2EQ8zMhh943N
 IAIQ==
X-Gm-Message-State: AB4q+uGaXt1pMA3GP8wAmUZngjewuA74oSX28Q+s9SMmo+0zr2IMV6iI
 bGtEEyUXJJqaVNmm8P9ig0LhOeZBAoou7oflgap6296wO9YY6RFcMXL1MlW0mtEh+DTTpBV/QZb
 Oy7AjF7aztn9HbASFCnxlAeUMueBDR1c4CwBoUFXqY2cKADBiYRikyx5vVLBIFqDPYTmhVcTdqm
 nP6lul+FfCW/XzztIGWD8KyCbdbpqbnAs0YtuoedMtenYEZE9hYbJlfpMuTp/O9YnxiVE=
X-Received: from qvac13-n1.prod.google.com
 ([2002:a05:6214:820d:10b0:923:b615:d524])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:43c2:b0:924:86d2:3a77 with SMTP id
 6a1803df08f44-9249fc863f7mr1018106d6.23.1797885416836; 
 Mon, 21 Dec 2026 12:36:56 -0800 (PST)
Date: Mon, 21 Dec 2026 15:36:55 -0500
In-Reply-To: <20261217165116.1236297-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261217165116.1236297-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261221203655.1591321-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t] benchmarks/kms_throughput: Add KMS atomic flip
 throughput benchmark
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This v1 series (Patchwork #182055) is superseded by standalone v2, rebased
onto master with upstream maintainers Cc'd:

https://lore.kernel.org/igt-dev/20261221203629.1586565-1-markyacoub@google.com/

Please drop v1 from Patchwork.

Thanks,
Mark
