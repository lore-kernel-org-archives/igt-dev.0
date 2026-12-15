Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB8A606A324
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AN+wcItH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 812F210E1E8;
	Wed, 16 Dec 2026 08:03:49 +0000 (UTC)
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com
 [209.85.160.174])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D73A10E057
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 18:20:01 +0000 (UTC)
Received: by mail-qt1-f174.google.com with SMTP id
 d75a77b69052e-54492d8a988so2441cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:20:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797358800; cv=none;
 d=google.com; s=arc-20260327;
 b=GMpLjA+jLtLSnZkK2UzmJMN03XcWcQGYP3JVZQsr1B8mYPdd2hZNxgqEeZ25xl+Sqg
 mqS/BPGswK6X0oXhbN0NHbHPvKqGXacb3J4F3NpsIahkFNMII2QkSzy+yQCiqVilhV5/
 JC0JLAbzMdaeub6r/1kOXRWlavLN8X7kx3Zzykp3yn0325bTYkn5Or9UdfiSRIGEDM3I
 yuN6fksO0f4sY2DMhuy3YEm2Aha4J5G5A9C+iXqnhrJCmUmZbHYNscQcFuIUQvLDsKz+
 i5lk0GYmwtTGojasC/j/7IOi8ifhZ3uMtFWozdL1hoOfEaZ9P5TrFjGILPSmqRDJt9lT
 DSLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=URdKDiyvolekvXnG9Qot5eIrbwwnnVGN8uDUKMJGC84=;
 fh=heEEXeXjkYkikmMddn+AeRGwT19MrsIfRfo0lL+2dC8=;
 b=DI9A7z+tK5qxJkWQR/mOJu+PDWrKijbw8PKGwXapkO9NBUu6K8XhBsIFm+9Eflv7nn
 kBejqd+odxP8TONMDc3ahbcv3VtoEMIIwQNxOBQZ6P2+VL4K1dKwCJI+h8o8ym9G1XGB
 jadzIQQdJJIs04V0wadyoMxQnERR86vLCl6GgmkVYuqKVokNwwe4+Y1wIbgEMU0ms0kh
 NQJCwQTotjJ43gFpyLIw11mFwUTml3G63A2nbajyPvldylOiXPPTcvOuK7gBFgXHCTCJ
 XMptyUbPtJQjjCrioIwm3B1h6fq3Ll0WaGKB63nlW32K2nzLvs/XA4Qrzzz1ZbpaxTzY
 BLsw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797358800; x=1797963600;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=URdKDiyvolekvXnG9Qot5eIrbwwnnVGN8uDUKMJGC84=;
 b=AN+wcItH6To0lRQ7IoKzr1KNVmZCNXxBw/kTVqs3BrHlWXhOpXCpY5AhC7JpO+QAkI
 OJ8wfYy2anjXw/vs6nnwqAgWgb81SVgKjteYAqEAMISD9jBT4s3h1ncBSF5ZJSv2KJ2k
 lH8nbhPwV4NHX/lymrCMgoeE3IhSrohW+wjsBBedn6XmdVTyRd/VfTf5NKyfmXaffFUF
 2oPFrZigGy5Xs6sFWbYmwCcUD6Cp9bLLD26glygTAxOBIhWyG5Dpr/2fwkS7HlbtgDE2
 Zs61HtIOsjXj2dscScLduL51KGpUgLv9GTWmgSucFdNpLpKEQrGe296DX/K1qWilNC5T
 scvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797358800; x=1797963600;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=URdKDiyvolekvXnG9Qot5eIrbwwnnVGN8uDUKMJGC84=;
 b=eBC4g9/zpBySRqoLDczoMaKBfGdvAMzOxmR90ACzx6/HjyULI49L+hU8m16M+n8CZV
 fiUrIHkDf/JXqHdiFoo7xKLTnrBHVsA8BYzDPXawLqc6gZgKt9ubqcLTl3y6Ga1kz/Gj
 m6ufssPIn3dIF2Y0SlXOLER3nsCFLal9UZPrsUkUa0kxzqAH7BbGQhKS9xRVegHd4Rsw
 tEPwYPW4vwMnJe7nJHbwZmTJTfPMzIJOPUd3ujd6dlCm9wy3UwfUlriat2G1+qbYqJb+
 /4h0BVJWVwGoxh95yFxAumyqRqoJlGgyqZSaGk3MKiyOa+PFjLc2+M6TWAlTpfd8Gdt2
 UUEA==
X-Gm-Message-State: AB4q+uGEMQbEKF/sImL6IWSMxpM32nrEFzWpg2kzJTZ3l2BwwXiMXIvT
 x6amouSa5o2JqQVYyDyFtuOKc1zVrgz0pickdFSOgrzF133o0gTm6ckxz7ibwLAuUb1RVOjzyhp
 mTaBXueQBDNSKTy2tJTS3ZPPqt0NAKWhM897/iJFu
X-Gm-Gg: AZFdTZfagq4Vo/1ETm81on/k4epJNJDyCUM2J00htLx8Xeu/QKgtrAuCyIlswv94i9V
 zA3dnvcHSd8kU+GxXJdA8SwxdON5mBhDl9nMA5WvGHavB83QA7JhbsxZTzR7fQzLkHuNPV9Ux8C
 DefQFOX42uIiR9pfQSy6Il+nDhknqq2jX1qz2yNMDdqQtQWQOJJ6Xx/0SyTGx3TzPTafI3WDELY
 cD1dAxAvWcYHFzTXsbNyYXZQy9w8hrDamO0dRwp9RvALV4FbaPxOeUW5lIcnxwi8+/pN9P3ucrP
 u+Pmwx4td2i6/ZTN1CZZ0M3udsfGAxdMmuRZIIqQDxh5GMg09tU8Hn96Zh8mDEt/M4e5w1Z/xr5
 dF+u0bBH8JFeYdx0qcnV7GIo9IBZBA0SvQknZAc4B6d9GAcrp3y0mS6gwJksC2gSlgfnG+brmAs
 F14Zg/IpZC4rW90YNmRxmot9ErVDkBgG5boh2/1z6kHBAT
X-Received: by 2002:a05:622a:5a0f:b0:55b:ab4a:6fad with SMTP id
 d75a77b69052e-5603d75a587mr1572651cf.9.1797358799667; Tue, 15 Dec 2026
 10:19:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Tue, 15 Dec 2026 11:19:31 -0700
X-Gm-Features: Aa3M54r50TIZE_FZ_-vMY9o9uc5q57_4_X85IqCxBT9eOE9KkEcdTxH5osACrFc
Message-ID: <CAF60PtwPqWORoqxjDTOe86P247V+cst-52BZNrZ+yMTBcdAy1w@mail.gmail.com>
Subject: Re: [PATCH i-g-t v4 3/4] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Gil Dekel <gildekel@google.com>, 
 karthik.b.s@intel.com, ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:00:43 +0000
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>       igt_fixture() {
>               free_pipe_crcs(&data);
>               igt_remove_fb(data.drm_fd, &data.fb);
> -             drmModeFreeResources(res);
>               igt_display_fini(&data.display);
>               drm_close_driver(data.drm_fd);
>       }

If the last subtest fails mid-run (or basic-max-pipe-crc-check fails
when run standalone via --run-subtest, or on a 1-CRTC setup where
connected-outputs-crc-check skips before run_test()), data.fb is still
attached to active primary planes here. Calling igt_remove_fb() before
detaching planes and committing removes an active on-screen FB and
triggers an unintended kernel plane/CRTC disable.

Suggest calling reset_test_state(&data) here instead of duplicating
free_pipe_crcs() and igt_remove_fb(). That detaches via try_commit2
first when data.fb.fb_id is set, and is a safe no-op if no FB was
created or the setup fixture skipped.

Thanks,
Brett
