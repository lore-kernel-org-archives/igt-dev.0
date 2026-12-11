Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26D3606A334
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AGz0aiM2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 98D5C10EE93;
	Fri, 11 Dec 2026 19:18:35 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B27510EA10
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 19:10:03 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-93f37c94ceeso188746185a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 11:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797016202; x=1797621002;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=M4zYzSPU5Tvgv/B1N/5p65ETUQ4ev6J2u4DytRS/Nno=;
 b=AGz0aiM2x3w4zwJKNiu5QEHuOZWqOyw83bMY6zQofYWnxFSpExujWbDimyFuiC5NmL
 C41+AuYITaKGkCKDTqxbjjQt1mA69TUrzbQQbeePtvrSQ3M+TgS/2EcHhzksHYzs+Eso
 yhg4d1msvDL7s7rIaiRSuhMlFWrr/5KiepZR9hgtlUfyttmWM0RH62n9FPVLpKH+iZO3
 RmnrpTNCqi9EptkJONfDrGtb38jitsaEwe7PT/cp5bOEP2kavq5SpYuLbIqgknQnCuQK
 4QesiMs//4tyCtLsBSvya0v60GdRMvirmatqu7GtOxYmrRYNFOfyhz8j0YmZeD7ZUXw1
 OAAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797016202; x=1797621002;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M4zYzSPU5Tvgv/B1N/5p65ETUQ4ev6J2u4DytRS/Nno=;
 b=1AYcn4VJi/opWJ3nmREZm7HhKMrADwxp+LrDnrWcT68ipcQRkevqu5AMZPtxs4niVp
 yoRYBgMEGRkY6fsZelOidjTAu78uPuh7/L512szjdJZSYg5I9pZ4cc26oITW6TCzodsK
 hNrxI3LAfTrRR1naDg9zAsEvtzh10/JXxZqZgcbMe/S+jFmAPOwzg6/h0RaSGSrjUNBK
 ZGwFTpQ/VKZnssdoS6O4tSKNQqgVeH7ujJT+Hi1j/T+Tvfepv6TmD9ivGuo1lrN2x5Sy
 Dv5EP1b3tPAkkLWv7JminjOPq/ojRv+MpG6ZvmyVfDIHm8LKhuc/ioMGg1Z4AbuyMuLb
 HACQ==
X-Gm-Message-State: APuU4Z9rISPsnjl4LfaWCgbO3HEX4OTn/rrNVf3kTeLStsYeRxO+rL4S
 /JOxBBuEiaeea+IePpk3GCxvd73+wDlKGzYWNInIQ4bmmvZTc2BRyh5TDGZaFCIGzeoAfJizJPF
 fVVreL/VabjT9X4zSQamgug==
X-Received: from qkip21.prod.google.com ([2002:a05:620a:22f5:b0:949:3ba4:de83])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4451:b0:93f:2571:bb6d with SMTP id
 af79cd13be357-94af88099c4mr11883485a.39.1797016201827; 
 Fri, 11 Dec 2026 11:10:01 -0800 (PST)
Date: Fri, 11 Dec 2026 14:10:01 -0500
In-Reply-To: <20261210201824.1063133-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210201824.1063133-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261211191001.2472337-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 2/2] tests/kms_plane_lowres: Fix framebuffer leak
 when skipping a plane
From: Mark Yacoub <markyacoub@google.com>
To: Gil Dekel <gildekel@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

Thanks for the Reviewed-by; carried it over into v2.

Kept v2 focused on the two bug fixes and deferred the early-bailout
refactor in test_planes_on_pipe_with_output() to a follow-up patch.

Thanks,
Mark
