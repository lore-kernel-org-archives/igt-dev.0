Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F72F606A69E
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 20:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q6G1XU2i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0CA2D10E9D9;
	Wed, 16 Dec 2026 20:27:39 +0000 (UTC)
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com
 [209.85.160.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED42E112C2E
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 20:25:35 +0000 (UTC)
Received: by mail-qt1-f169.google.com with SMTP id
 d75a77b69052e-56020306a65so54101cf.1
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 12:25:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797452735; cv=none;
 d=google.com; s=arc-20260327;
 b=DXJy4r/qKiPaBDBOeUO/bx2i51wpPahvcncWvv4ufRfo5FT31SW8aheRonnjS8oKPK
 4LWfqfZ/pD/N+aTEhR8pBaK0m3Tkne/Awsvip27XowwvmC/sjd/rjtYQewP3iAIS41E3
 xUiPpYCPtLqCqKM6uZWohVePvqYjvQeqA1GRqjFSO8+QEWssu7UljUl8TvBRyQ7iFI9s
 4jn2oQwlatKwDVlPFjIQ0WwDD9VUUHlu05ylw51j/DSqYtCsfNHefU/2DrX+jeF8LOmh
 1GJWjyQ9uwtZLTv6ReH74f4alVf1YjXN+T7mSa8SpnEoaF3J+yJljTYzygKzMbxj+1JV
 ZPiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=yXF+Ywlevs1yvlliFk/EasazrEZUgPyT0kEGxs8vUbI=;
 fh=GT2caCyQl2dgMORzzuRraWHbP4qDQ/nbT6815916rQU=;
 b=c0IK+5HmGFsfpn2IXnfnczwKMxAsOnMu5jXOTcyLQKij+WoIAb694F5CBclOdhw6JK
 WcyUd/EslrA+E0PbZ5c9ZuX+aYXOKT4AK7Bm6RzX8XzRNDIou0OR33Kj7kVovBcVAdo9
 hkIVDFoLV98aOo0kFS0DLsXhemg271jvyrB3rkWYPfqc4IKe5On3smcUWVfZ0QUVvtW2
 DUzjUkqDvddDSwg/mlEg0pIgOC8yP7Q2YSWDLhNvbR7RDR9p6QHMx5BA3Aj36PdlVOAe
 f2FX+maEGUoWCoi3B8ahPmuhppRc2MObEy1qdRmgZT8IpD+36MstVer+xhp4mGQ1nLKO
 Jv5w==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797452735; x=1798057535;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=yXF+Ywlevs1yvlliFk/EasazrEZUgPyT0kEGxs8vUbI=;
 b=Q6G1XU2i2MyxuJ1QGdKwb+rH+8pIR6m8EoTCJdzlcMOg4PNYWgiwbyULxXs3Z6zpLN
 ft7pHwpruwjsGkFnZtgW2VE71sy8BfQikY/ZCIjsqS5TSD+k16pdyz1E3/4JTsPzH/3j
 JLQkucUdFV62UaDpS9xsJfOvxyS4g0vz+kN/GU8luIimjz/miLI5zNFQXqDKmtVGu8An
 N8aYS0VnSOImAY0UAXiocC0FiQqOQXFVBKUVEBSBcwjpwgxSE7COj+3bS+1DvOhVf8ov
 stGu3Ob4a6dbiwReG/QC5/T9vL/qZips9AQ45lqdUjXO7sBFfq6E7Xs0GigjTvf/QtpJ
 J0dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797452735; x=1798057535;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=yXF+Ywlevs1yvlliFk/EasazrEZUgPyT0kEGxs8vUbI=;
 b=cY+/03w6v0GADv43p5dNwxxicVhjWNj0uRLt9otK9a3XSxZ9TxGJEWJBr1PyeQDeze
 oQgCfosk3R5DC1DaqaBuStre0TyUPiM2v/6E+WXzFM0bLv+yNyA4+J4VOS/P6+uOghup
 xLHizzCY0dZKXUbQq4aqzia3ZBuTLzkRfFM23JyAVc4Y3y+zY5jcXotCulppMFIaopx+
 p/O+0DvYWsra8IJmSVHmmt+jqYi8nlQGDNl/12U8EmD+X1Vf67Wbxq/2Mz1fXxS83aI1
 xNwc7PK8Jzb3MbWfB+b4OKKqGuG3P7VYfHsGPiHF+Ubm90LgNRTyxRU7+CBtOhMWEu4H
 2Iyw==
X-Gm-Message-State: AB4q+uF6YU1JxAVccWoTvcgCc1PSDEOn0vmet7NfzSBgPo2SWvJQE4nq
 1iBu8FMRc0kRMDFy3VL8GlrJwhpna1obapGdNV5gmh4QvGRApO4YQ04jhLttezShYtjouTM6gnh
 rtbxSiiSVTLkBLCZGwmNF7XUMKgBhzH/igogOdcT8qxrcHP4nEXZA8UqF
X-Gm-Gg: AZFdTZfKx9pbtB2GcVEE3hTkfgXATsm0k9HWe6TYH6ew1GGAHDu4EC1T9CrbJlvRHN2
 TTXdCcXp+olaIx5FvqnG1mFCH3rPEnLkBniOfgFBptIRsSdm9yYkcRBxdncORgaPKz1bALtYsLy
 ML6RCCdHm25tK9euJb5mVqOw9x7VPd9ITyFpm4Ni9Jn9qi2VC6r1I0JBbAEhBhFe+m+1CRoF+O2
 l4Z1QhBtdnwluRLsJ8RRSAzrzCmHikcZXhsaw2tQczEhSwTGYaCxZgIF43HgnHEqGI/SZtfneww
 U2R5Wxeey4Z6Ayn9cg5U3kKu0VyHC4US5LH6ziJ2/Kcvo6Zw0wwYolYpii4rrDOLrSEkNY0msUF
 SuPQvfJc5VhrDoynhZkiBjA7gmhXgHmM0sHuG0aDHurCc6lNVyo77IzVHhtTpbtvP6XS/YzEEnL
 O5lbVL8vROttkZS2mpaeEHyhs1hy7s6zYw369of3xCVg==
X-Received: by 2002:a05:622a:98a:b0:55e:36fa:b641 with SMTP id
 d75a77b69052e-5604aef30d8mr1603911cf.25.1797452734118; Wed, 16 Dec 2026
 12:25:34 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 14:25:33 -0600
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 13:04:19 -0600
In-Reply-To: <20261216182628.3504071-3-markyacoub@google.com>
References: <20261216182628.3504071-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Wed, 16 Dec 2026 14:25:33 -0600
X-Gm-Features: Aa3M54qG6M-h8fSgtUKsOAP46Z_Fm5MC6d0LrBGkYB86EV3yjlwnEK_Bc_WEugo
Message-ID: <CAF60PtyqWQMO+FGuzvtcjY-hJb-FxrU=EBoqW1sQ9hmzi9OAPg@mail.gmail.com>
Subject: Re: [PATCH i-g-t v2 2/3] lib/igt_aux: Fall back to rtcwake -m show
 when -n is unsupported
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

> +	if (rtcwake_supports_dry_run())
> +		snprintf(cmd, sizeof(cmd), "rtcwake -n -s %d -m %s " SQUELCH,
> +			 delay, suspend_state_name[state]);
> +	else
> +		snprintf(cmd, sizeof(cmd), "rtcwake -m show " SQUELCH);
>  	ret = igt_system(cmd);

Verified against util-linux, toybox, and busybox rtcwake usage.
igt_suspend_signal_helper() around popen matches igt_system(), missing
rtcwake still skips via igt_require_f(ret == 0, ...), and toybox
"rtcwake -m show" opens /dev/rtc0 O_RDWR and reads RTC_WKALM_RD
without setting an alarm or suspending.

Optional nit: caching rtcwake_supports_dry_run() in a static variable
would avoid re-spawning popen("rtcwake --help") on repeated suspend
calls in a test run.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
