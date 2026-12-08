Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6D2606A330
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:51:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iA9t9VwI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 93C5E10FE97;
	Tue,  8 Dec 2026 21:51:35 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4957210FE9C
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:47:41 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-91b937ecbb4so5459176d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796766460; x=1797371260;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZvmFh23WtO+JWpbhXLlUGwrp/qm+M4haM01buis7wWQ=;
 b=iA9t9VwIZTf2a6Mj/XQvXxE6c9qdrkV4y49H02wnIuxetL62dTl+lwxZykE9WMI473
 iOWV+zY6GHM1GGiFBfsBeA/1gH+09EdZxpO5PREECrNLvKwDqX+w4F2nhtCXzUbH7E91
 Bcs5Yg3BAX0qFVG5hoXli4MBk3ReOC/ceBIlW4nb6hiVncrB52cvDAQGpbC5UEo4Nb8m
 AmVttYo/BGmkzx99v7hi/9mM1A9Zs0zF+AAmKJ5ZgfW2Bdaoq9F9MndmkWqVJdHJB0tG
 y8tBxsf0lPl8TevjigaI/SKPquo/ENTEhc/y8Vq4t+zdSUtPoFHlcxii0fzvfpyutdz5
 iY1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796766460; x=1797371260;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZvmFh23WtO+JWpbhXLlUGwrp/qm+M4haM01buis7wWQ=;
 b=XH2DgHMZwJDAbZ7IIS6sQyHalgB8Q+Qg4h7hnty/M4HI4dh+e51Vn/GDKV4DVAV4mX
 7+t2whZAKZ+Rg1R/yrYLUDt//NyphWfU1iETJSI+TDwo0l1JCYp24hbi+xpuq1dLa3kZ
 3m7Bz5USAvdqjbNyRlr5ctTNvI74JfkxO0WnIzt7cL/O2sHBKAI8+58JVP5TWzj8Me6Z
 WAQsm6q/PHvFvLbQatxxBpHeghyhrXpEWVfbh7vtp7tOLGQNbFBGIaFBQ2NPfwmtoxYP
 ocD4VEm0CnswTa7suuv42oRB7cTTyyZsB457Nyf3oW5rM0grYvLfTFBgD74nhX6lOVyM
 YU7w==
X-Gm-Message-State: AB4q+uGB6tVE6EZx6Dl1CHOYo8hSxsUVRFjkiUa7cVb+RMP06aPaXZ8W
 DQw2L41Gh2DsMBOov2MgjfoRzyc9ZI3AIVNqP/GJQ5aSC+zBOXSYzzzjj4TEX4UTMHimCSdrAuT
 wc/3R8Mc1/cvIPcLuOepiTQ==
X-Received: from qvso2.prod.google.com ([2002:ad4:43c2:0:b0:91e:9c72:99e3])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3c8c:b0:921:dff9:a102 with SMTP id
 6a1803df08f44-923c36e8b67mr7194086d6.57.1796766460017; 
 Tue, 08 Dec 2026 13:47:40 -0800 (PST)
Date: Tue,  8 Dec 2026 16:47:39 -0500
In-Reply-To: <20261208212724.330951-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208212724.330951-1-gildekel@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208214739.2125985-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v3 2/3] tests/kms_plane_multiple: Fix FB leaks,
 seed, and latent 2-display bugs
From: Mark Yacoub <markyacoub@google.com>
To: gildekel@google.com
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

Thanks for the review and testing! Good catch on calling
igt_display_commit2() outside igt_dynamic_f(). I addressed all three
points in v4 (dropped the redundant igt_pipe_crc_stop() calls, switched
test_fini() to igt_display_try_commit2() + igt_warn_on_f(), and painted
from rect_x/rect_y[primary->index]) and carried your Reviewed-by and
Tested-by tags onto patches 1 and 3.

Best,
Mark
