Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75366606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aWaJK6Zi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2835C10EDAC;
	Tue, 15 Dec 2026 19:43:09 +0000 (UTC)
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1C19510E03B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:41:57 +0000 (UTC)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-5602bc25cd4so16071731cf.1
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363716; x=1797968516;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2KWDPvdWt60gGHvRUBGfCwStXDwWTC/byPPa2A2RPSY=;
 b=aWaJK6Zi6+mbbCfm0ASNyeoajw2ET1zglCQi+C3Sm2kdz9jM2hGqzfT3+qWAE9m/fc
 3xRP2Y5GmactlKM+WZXH8GFbDL4kgfQHbTXXl/PQt6FN8fBVd8NpORNBMqtLdCGaEZ54
 FtYKe/Y8QCvuVIEPeZG/gu6gm49j5AwG73VLUcmn8IYSeMaVhC8ykPTp+0vVFwuCCw9t
 IOdELnF/c4EBHI5FjXswkbO5uYxH93+wamyKkxhXwyKBsQkclrCHHqZEvwlFcGDIXazH
 vIeDGJ+bjFN9RJ9fls3sGYpt+B/qXEPjaYVgKvuCUtEXVIGfRo+Q7EH6mYsLI+XacOh9
 StlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363716; x=1797968516;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2KWDPvdWt60gGHvRUBGfCwStXDwWTC/byPPa2A2RPSY=;
 b=ZS+WbqMAzKydYhAjL8rJf1XKjUKME34+AdqIeUAUuvi/cnYCOLwmZE9db1ylmwV3y8
 zd75PVioLJqVJf9Z45jGv1eNGHGG4eq73Zz8UTVNiKi4wG96bRqUZ2N+ijKwevCApL/F
 mZTalwdM6lg+kXGYLMrmOEGuV1S0y0uKblr0W97oCMejUBY7YdLvG4z7TWCwzIwGekwB
 otA2mLCnvh9F+swFC+wHtMqBX18hXZkNeuaAWV/Q+4fN0ypsZwL6+zf9UDvrHXFMXycG
 hALSTcuxz5SPeKjSfc8zqcrnIeVXbuk+2rq9TcYts6fNteVhD2fopXfz06IjCdJPQXF/
 FzGw==
X-Gm-Message-State: AB4q+uG0eFYKMNVNbk5MXf44CEkZyS9oH7PvKmoUvIKTx9zK45SUm1bv
 /4y0j2OjwXZR9ibZe5jG40pQOqtYGLMkBkfd3JfXhf4pzWmMchKFI6jD+7UyJE3qq+o8OPViLMm
 7v8OYE4yvJ5FoM0aQelxIsvqLUq2Vs4PTfVXVk5TAwey7TEBgnNN/ybfQE8UOM9nHIPGESpCqYj
 zFpnhuk3e5FQTcQ/Ks8DJPBbrFkqm1eiwHEZw8phoikI0mvJy65nY1+lZh1tOWrD8Iu60=
X-Received: from qvbef6.prod.google.com ([2002:a05:6214:a66:b0:924:965:1595])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5a13:0:b0:55d:1944:a2a8 with SMTP id
 d75a77b69052e-5603dd37bf7mr8487051cf.50.1797363715534; 
 Tue, 15 Dec 2026 11:41:55 -0800 (PST)
Date: Tue, 15 Dec 2026 14:41:54 -0500
In-Reply-To: <20261212001922.4111813-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001922.4111813-2-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194154.1034731-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 1/4] tests/kms_multipipe_modeset: Clean up CRCs, 
 planes, outputs, and DRM fd
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, bbrotherton@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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

Thanks for the review! Merged patch 1/4 to master as commit
b7f4ff841ce5 ("tests/kms_multipipe_modeset: Clean up CRCs, planes,
outputs, and DRM fd").

Sending the remaining 3 patches as v5 shortly.

Thanks,
Mark
