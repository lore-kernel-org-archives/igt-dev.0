Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7AE6606A329
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 16:49:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=cGbZnAdh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83C4510EA1C;
	Thu, 17 Dec 2026 16:49:10 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E322511322B
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 16:46:00 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-560369c1dbbso25951cf.1
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 08:46:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797525960; cv=none;
 d=google.com; s=arc-20260327;
 b=hhHZ7cJHrYALN9NXeN9C04vRvRoCRce73RL0UKIWstSHTClqZt7HCV7aO1HEtgd4FW
 h1ivXDhCk+fnIHzhZ18K6UWKWAfR7f1P82zcrF2z1JcPN7mV6Ew0YNS+C4oVLsNbyYp3
 7y9GUDHRvmhH6RcpFrR8n7jQdVhTuwQe6uy4EhnPMEVLQP/aerKjf4cvpTn5DxtIHKz4
 AQqyv9mnxvUL+7gTFmfOuBAO07uCbuJzj0orea06xPX7586Jm9H5Ot6RkOof6EPgy3vd
 AelMhx+4zduj3xIY87fSDRfJmnnvth+mcbhwIdcbcf9mB/vmOJVPYiMu6Rxn1/32uVwo
 go9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=vY2hRVjYh2sIy8SK9F6DN09Z8W2dJeocdI3idkzjnOk=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=l1PqwLfmbvgBAB1TIgPhv1WhK+xQaUz1tVipIrWo7BFjFkRDNNU+W7tDOeBMkYVpMF
 3EdG/9QUPioMfJoiA4d+8/XdG6NzOtF91shXArmQEY33sszmfdAtrvgoCasYN9NvZpr9
 zAaCiIc4V1NOBqtkuMOwOQ1mpahUUf+tDxjm+esLU21tnG3ZTh1m5xgGsRMQjtWwW2/M
 0/NgpunYu3FFAYUvwDqm/I0+8UW//IzNJRP6IERo3BcEv0WT90YSaMuwez0MrFh2z/im
 m9YB8KFvfikH6H90MzqakdWhP87KQEX+ldABmUySWHt3iTX/XqhV0EfQ4U901mf+ZkbC
 XKfA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797525960; x=1798130760;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vY2hRVjYh2sIy8SK9F6DN09Z8W2dJeocdI3idkzjnOk=;
 b=cGbZnAdhnh+aUJKoGa3jO2dBM6xGKxJ883D+zxZhFgv2gpalG7sui3ZzLA/hrx6FjC
 UAzJSH2TRy6hQP9WQ6jplX09cfkbYYTieepeMf++gmmB7gabrjenR0YzgypiapA9nZIy
 gQ9CfcV3OXIgx4n4kJ3BnmvzO3RKfZ1OnTZu3lARIwH0WRyJZ/o0zPPW1YgJNcO5BFmO
 dfzSBG45z0itp4t1gcewOBqveYzMkfA2boY5/DwxPuNP+8FtQ/YOgOmgU7334aa25fbc
 Gsu0RVsQtuhFwR1nB2by6IU4/X7/b3W/Xz/oqIIu3rEx75oX1sgqcu90mfrxSEGYRAoV
 J5AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797525960; x=1798130760;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=vY2hRVjYh2sIy8SK9F6DN09Z8W2dJeocdI3idkzjnOk=;
 b=rJHSoqrf9o0yMT1HtV8ftTaXZLK689iMLdKDE/lIbToYPPwhxCz4BdWPnqxeT4dUEt
 cO07AEMgKTvxy0tU6/Govy8taICWx03//XcwsWDT2JXuE6hOdUlJMtQ85jnUZYFBIT0K
 gwpxjV+ebqvsmcQPdH9HLHyHkqTaRZwLVFKzP/TRgwss6lbbyLp4fvJh/8bN+vAXGuFw
 8tImnzrSEMg0FyqN8yUo+MTv+VgHYD2yc8pqaFZsZQXAyCorq37c4QeSVDW8jsGuR3CQ
 VsOSceB3avNE6bG2Xp+izoI0UBVP3hzxx+UUAk0YAWXxEGJO+jfjtB1chVNPEx5aX51+
 RknQ==
X-Gm-Message-State: AB4q+uFJH2upqr1fkOU8I4gwGwn/7E4+dssUGngRYoxYjBZkQ0HkKWvt
 /l3gy02QHduWWm5Kiy9wEiZSrTtf1S8irmkTFwv7QhLBPe8PCz4kRyvB8/qgXrTtoic+xBD6xIf
 s+ETcPAqa9IxrTfBEjcXoOUnyJTy9nXxgcjpkO2ir
X-Gm-Gg: AZFdTZcfnNlFtAu3DlbYro7ycgeEghplkK3b/mT3bA8cpRvLFVq5oO0ahWkul583fdv
 rriShRDJD5QSQ4RwVXfOwaFDplT0/sN1QFZ+pHKTMIWitGnRymdbXQm5PkLfmVwfR3XAYBi9JSO
 JKLh7HwpQgSvwIBh+MZG18Fdz7H/zCxEoXLuV8zKAugdg8zDE0fv81yv1MevT1B0/RLMc3ZrI6W
 qVBqQfiCfus568RXs1Lok8Xk0C+Mo+tsd0Po7+iQQl8yxoiHvbFr6ifCTMtl7+qJbhrREl81rrJ
 GNVz76i2YnMvPfNepWkzTuz6xhBW61DAlv2ngau5xreYxHYJge3EARk9PtEMnd3ufQvhbNeUYDa
 08rDgiulE12yYqH/A5XkOlqP/AKJDYyzQ5PtNq1460G2lkukYzVcVGq4zeHbkff6s/Nxp0IQX2/
 8m8Lzt6hhZkoTK9Mf+4FxicD7JZeQ2JQOp/acT8zEzxw==
X-Received: by 2002:a05:622a:418c:b0:55f:fae9:3b69 with SMTP id
 d75a77b69052e-5605a92dffcmr789481cf.12.1797525959423; Thu, 17 Dec 2026
 08:45:59 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:45:58 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 05:36:48 -0800
In-Reply-To: <20261216203436.1998960-4-markyacoub@google.com>
References: <20261216203436.1998960-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Thu, 17 Dec 2026 08:45:58 -0800
X-Gm-Features: Aa3M54pibCpRLw3uMYTG1ICnecBdstY_MPvlRQFlHdEkfc5X0RVV46opS1GibwE
Message-ID: <CAF60PtxjwCUEtVq6xkLZWcEG+6SDPTVo7F_HprN4CJhbaicvEQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t 3/3] tests/kms_color_pipeline: Move to common tests
 and open DRIVER_ANY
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 16, 2026 at 12:34 PM Mark Yacoub <markyacoub@google.com> wrote:
>
>  	igt_fixture() {
> -		data.drm_fd = drm_open_driver_master(DRIVER_INTEL | DRIVER_XE);
> +		data.drm_fd = drm_open_driver_master(DRIVER_ANY);

nit: `Driver requirement: i915, xe` in the top-of-file `TEST` comment
block could be updated or dropped now that the test runs on
`DRIVER_ANY`, though keeping it matches `tests/kms_color.c` and
`tests/chamelium/kms_chamelium_color_pipeline.c`.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
