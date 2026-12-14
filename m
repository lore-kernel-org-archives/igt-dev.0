Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 050A9606A327
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 16:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OdjyPcwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB55E10E81D;
	Mon, 14 Dec 2026 16:35:33 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F0E110E81D
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 16:34:25 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-9493e89d4f9so491937285a.2
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 08:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797266064; x=1797870864;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=X4tNSY5OxRqQgPAuiXNzQCe1uoOI1r8hIgpPyQJFrmg=;
 b=OdjyPcwjr8RKKDXPyBxm+PdfrymwajyWnkjwgB++iwI2ysh1kUOhrIWzwAX6YftlKR
 GUKME0AnM8IzSHK+KUOhPp1g4ZVzEIJYF+BsIqiy1/L9Moc4or8mFGfrMcVOfeHPHt3d
 ThxJ0PLvX2lIrnOnhVevFAJ4GhuiCi0vzNJhV0bNGXPbRGk97xOfqrOjnkbJV3GDxJX9
 QiXZSj6vIt/8inP+q1s56XUBtGK5nhyuZGjdXKlg9OnMTv1OCNBmV4ufg1QvjNRR6h5n
 rD2KlA4gcIDNILhinKSqUSh2Bkl8Dvmro8EJhw5rnKf+LZGO2dco8oe83FcrxI0YgW9j
 7u1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266064; x=1797870864;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X4tNSY5OxRqQgPAuiXNzQCe1uoOI1r8hIgpPyQJFrmg=;
 b=JAEjACmjJKsvGKjcDUfwep9JIHFQbUbwkiXbsTiEqy7LppoERfsYj+YbMBpK+iBx1h
 YRE77VvZccqEUye1Qs/vdLuUy65hAUN7Rj9oXCsSyeOSBxxRpY8DzDV4Nw6mIPobrH+5
 UdO4mscYvX/iLslMKpaxru5eG/fNb+XnkkYC/MqZh9HHumgfVH5Dpe0QeHfhGLinMJeK
 tX66cSxdv+0Oui7dgj37DWnlRCSP7R0EdbJaI12nIKc+IHqtmSSR/qke/FOQqNsOWPZB
 JS2oogL/I/8l4sp7kv+xFx3Bd9GT6sCrsGbYvXA8BsByinaimWvfM4kUmsXAwvcn4Wzz
 TaAA==
X-Gm-Message-State: APuU4Z8HaMpKc0W89jfSPWzImxrER+mMDdRj5G38FN6CdTooEuvLhG1l
 rNDmzSTqyuojN3nrNAc4bbv7ZaWLNmjCk1YxPVinO2xfXpb5F3dh5ni8cDZCjbGeze/wBHaoWRt
 tcFsS04Xtd40MlSvvkbjicQQx9gpuBXe0mHsXIcNhMqV4LmqmOWtKhH0kbeZQsWZCMKzZcJu8mA
 1XH+/dMITISf9I9ENfRZ1mYVH5bLPf4/XSIfTAgY00hv7u4CO+BXwdSLUHf23WJTMr8YY=
X-Received: from qkkp5.prod.google.com ([2002:a05:620a:1125:b0:94b:a29:3ba2])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:25d3:b0:949:6027:7580 with SMTP id
 af79cd13be357-94b0044bee6mr1268086485a.83.1797266064021; 
 Mon, 14 Dec 2026 08:34:24 -0800 (PST)
Date: Mon, 14 Dec 2026 11:34:23 -0500
In-Reply-To: <20261212002043.4118429-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212002043.4118429-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214163423.1388872-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 0/2] tests/kms_rotation_crc: Unblock non-Intel
 drivers and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, santhosh.reddy.guddati@intel.com, 
 jeevan.b@intel.com, Mark Yacoub <markyacoub@google.com>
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

Merged to master:
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/2353f2cd1fdf77ea5c25c650451151324381a7d1
- https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/3690b5e6d8ee5026d5f4b969b7bf308ddf180a4a

Thanks for the reviews!
