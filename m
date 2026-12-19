Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A40606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PRIwwTBp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF4FA10E79D;
	Sat, 19 Dec 2026 13:54:59 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 76F1D10E797
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 13:52:48 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-5603f5a58ddso42119401cf.1
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797688367; x=1798293167;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sb/CvjjHXMUfy0VSqT0cw6pspqwJJ1mK/iZrmlHUFTE=;
 b=PRIwwTBpf+R2tcvZ7oVVl6KzhYszKO4C3nOtj3QRFiwGL16830NUW0H+j1jgh8eqYQ
 uES4r3peMIodEMGDBACbD9SOOupCf99whCnGzfsLXQe/lsr0ll+M0H/uWStsXK8DhOaj
 8ah38OZC/0BtGial0ZNiPgd2l5K4uVGsg3POt2m7IrABBWsxj+dEE/mwh+FPI3hjzDyD
 Tna6ARvOqsFsmIt6UNMXwGGM4H9VoTeie3083Ei44BPuacaXTNm8hlQM43hS7BPMGPH1
 3qbyfL7N5wefUJr1z6N0G3IveHUDrMMwKJaiqkRv58i3Qc5vrd/kACFkiCfm/exqFdFG
 gnRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688367; x=1798293167;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sb/CvjjHXMUfy0VSqT0cw6pspqwJJ1mK/iZrmlHUFTE=;
 b=fcrxV27qrFZJ9uN6BBlXsJFxkU6I7IWV4MPl+7GlBmw198n1Y/Yfuavxu38iHkblc0
 rjMKcF+zXeTm5WVMMFYeXh9L7Gok/qOOhvq0tXhvfYSp3ZSSPYuMD//EHLeWsy7bRshI
 dVm1tuKFxFU7kk7A1v5dewnTUKYFBGBkZKDJpBhRp/Um57uER7url7/i2nuJdT40sYSn
 /GahNnHMwjNDUeg8SJt2ncDgdZiOTYLLT5ACP5wjNJQUf9GDAxL5L7PQuOSQgfoOG+U1
 vTgaDiKwsNSjZaLnMrsHXru1MBLd2k5fE9cwG+q8o/to/BO6loBsaKZqRO5S/G4/Lnvy
 yZiA==
X-Forwarded-Encrypted: i=1;
 AL+hErFLOf0YEaREQ1laiWzPau7G7lYGZ+j0Br9qq6RQRYtme4tIiUsgN5dJJjMyTn1fKmwoYmmKEhMD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEhn9rcXafkrLsNVFUeLVqeJRtY5FcqYZJFKOD0YYeRgG3gtwmM
 SQfhkICsftkQ/79xXmqNJVMITHZiEYFWGoUT4r/PxkkMaJEb1uj8w9v14m719V88kAOJORb6Bub
 lda+mo5JYV7qrECHaQ3KP5Q==
X-Received: from qtcoz5-n2.prod.google.com
 ([2002:a05:622a:e3c5:20b0:55a:2bce:723])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5dd1:0:b0:54f:783a:f8d2 with SMTP id
 d75a77b69052e-5606a72c190mr31558001cf.62.1797688367041; 
 Sat, 19 Dec 2026 05:52:47 -0800 (PST)
Date: Sat, 19 Dec 2026 08:52:46 -0500
In-Reply-To: <20260731-b4-unigraf-hdcp-v1-3-495df88ebbbd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260731-b4-unigraf-hdcp-v1-0-495df88ebbbd@google.com>
 <20260731-b4-unigraf-hdcp-v1-3-495df88ebbbd@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219135246.1626057-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 3/4] tests/kms_content_protection: Enable HDCP for
 unigraf if available
From: Mark Yacoub <markyacoub@google.com>
To: louis.chauvet@bootlin.com, igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, thomas.petazzoni@bootlin.com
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Louis,

On Fri, Jul 31, 2026 at 08:21:56PM +0200, Louis Chauvet wrote:
> +#ifdef HAVE_UNIGRAF
> +#include "unigraf/unigraf.h"
> +#endif
>  /**
>   * SUBTEST: lic-type-0

Nit: add a blank line between `#endif` and `/**`.

> @@ -769,6 +772,11 @@ test_content_protection(enum igt_commit_style commit_style, int content_type)
>  	int hdcp_panel_count;
>  	int i;
>  
> +#ifdef HAVE_UNIGRAF
> +	if (content_type == HDCP_CONTENT_TYPE_1 && unigraf_open_device(data.drm_fd))
> +		unigraf_enable_hdcp();
> +#endif
> +

With patch 2 enabling HDCP inside `unigraf_reset()`, `igt_display_require()`
already opened the device and enabled HDCP before this runs, so
`unigraf_open_device()` here returns early and `unigraf_enable_hdcp()` just
reloads keys.

If we move HDCP opt-in out of `unigraf_reset()` into `kms_content_protection`
(see reply on patch 2), this hook becomes the real entry point, and a few gaps
show up:

- Checking `content_type == HDCP_CONTENT_TYPE_1` leaves all Type-0 subtests
  (`atomic`, `legacy`, `lic-type-0`, etc.) and `dp-mst-*` subtests skipping on
  Unigraf. (We confirmed `atomic` skips on our UCD-500 rig.) Should we enable
  HDCP for both Type-0 and Type-1, and cover MST too? Note also that
  `output_hdcp_capable()` checks `sink_hdcp_capable()` ("HDCP1.4") for Type-0,
  while `unigraf_enable_hdcp()` currently only configures HDCP 2.x.
- Calling `unigraf_open_device()` inside `test_content_protection()` happens
  after `igt_display_require()` and `create_fbs()` already ran in the global
  fixture, so `data.display` won't probe a newly attached Unigraf output.

Opening Unigraf optionally (without failing if absent) and enabling HDCP in
`igt_fixture()` right before `igt_display_require()`, then disabling it in the
cleanup fixture, would cover both SST Type-0/Type-1 and MST cleanly.
