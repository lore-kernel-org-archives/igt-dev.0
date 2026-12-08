Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D50D606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 21:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=d7Bj+rwC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C52A410FE6F;
	Tue,  8 Dec 2026 21:28:28 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BBD2D10E734
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 21:27:19 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-91256a7b7b3so4142516d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 13:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796765239; x=1797370039;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6Ro7cmdbxcbpdl4vPQFrsoSlg6VER07/MlW41tOVC2I=;
 b=d7Bj+rwCKsK0MyzNQ8jocP07E08NQfNtobxzGSfYfjucgL11eW64ozw80pFj5BJUvf
 liJkjvhSgJaSuXlLQcLy3TdeBVOvT0/DGauSudHrZicAZ5Nxi30anwOaZ0tzIfxpU34I
 GsuHrHve5ybtVb8LJidP9fl7668O4vsq+Ba1QCxOip5TId7MSsd4LyfffEMlyFDu6ePl
 yxX/0K3fBW72xh8MBdjRlAskNzT7J1LsvwRfFsx7lMdMJht5+hpgu9hHTtPP9HcLnka+
 Fb1V5Dy58miDlylT1x2yNuAO76H4bnjt+rss+84uR7etEf0kQTadrpnPc55oNIQuUesv
 O9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796765239; x=1797370039;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6Ro7cmdbxcbpdl4vPQFrsoSlg6VER07/MlW41tOVC2I=;
 b=Yy4BseRh7VTaqWO6xVLXpMwa5hAWBJDbr2cT7DvfBW/yXF5wkTVibVjiAMKQ7/OyW1
 1+CB/zFR7sBpv+/5jQbwKOA0JF+P4KFnhZC+bzzCuiJ6kd67gR+ffHrkyOfuxVuIFiNX
 Rfu3lV2rDqTLd167FyDDu1sXdIfXB9bOiqNY8euPs41zS7sEHj6920Q5gccDmSOodLSP
 xNOtAFqWAogxwEKIOjyzGGRiW/EhuPo2qToEX5vdBM54V/oreGrXXtROC4U1uLvwRxYW
 GX6al9xmIYAZUjwCAe0YDFm3jO0zqoK6n1WA4hbyU/xWCPgK1H2NQfVCXNLPWtdgdUkb
 NZIA==
X-Gm-Message-State: AB4q+uFoaWM0zFEaIGX38OvkUaJdw96QbZN2AcfDsb0ZN9wEe07QsjLI
 tbW8gUMV7Fx99FEMTlgrBvxKa5c8rP2r8h96fEw7XJq6JwEuVC+qYTSXrqhBTatIZEtWpvWLGic
 EHw0nISz4gPRmMw==
X-Received: from qvbmz19.prod.google.com
 ([2002:a05:6214:2d13:b0:921:c669:d6d2])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:f0b:b0:921:2a6:c6d9 with SMTP id
 6a1803df08f44-923c371b577mr6870106d6.51.1796765238521; 
 Tue, 08 Dec 2026 13:27:18 -0800 (PST)
Date: Tue,  8 Dec 2026 16:27:17 -0500
In-Reply-To: <20261208210124.1709674-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208210124.1709674-1-markyacoub@google.com>
 <20261208210124.1709674-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208212717.329800-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Query cursor size
 via DRM caps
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

On Tue, Dec 8, 2026 at 4:01 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> Query DRM_CAP_CURSOR_WIDTH and DRM_CAP_CURSOR_HEIGHT in the fixture
> and clamp the cursor plane size to SIZE_CURSOR.

LGTM. Matches the DRM_CAP_CURSOR_WIDTH/HEIGHT pattern used in kms_plane
and kms_cursor_legacy, and DRM core defaults both caps to 64 when unset
by a driver. Tested tiling-none, tiling-4, 2x-tiling-none, and
2x-tiling-4 on a 3-display xe laptop (eDP + 2 DP); all passed.

Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>

Thanks,
Gil
