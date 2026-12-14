Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A5CE606A327
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 19:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TbFCkDB0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 04D0D10E83A;
	Mon, 14 Dec 2026 19:25:54 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC50E10E83A
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 19:24:45 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923f6e82993so42154096d6.2
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 11:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797276285; x=1797881085;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Yc+gcfDRUZ6H/HFelwke/4cKmkR+0frDcmpxKwkJX/Q=;
 b=TbFCkDB0kBUbnHyLmDhgg0qg28vWBs/dSgo3Lxg6Sdm6rBrOgdAqsqW7HBMRJAN8rN
 Gr1kcJVOrJb5lb2QVAO5zmriivjd2CrNwrEQgKRNIBHLk4tQ6Wj1DIOlhz6fzWvLkktc
 gJbdSyKQ3B7jDPG55E3cvILFyGBd9n2/mPLqjPantd1gJOJcO2slC4q5KECCtysOFgRW
 ETrp7FQJeViJVFqIqY8bdcJjM2qv6EAyWY4mbZ90psXgqCJ4GaA/aXDv9KsQIL6dZEqr
 Dh8r2yc7O0JdkJZXwubGUP+FnYAplP92cvbjmIcW00UVE5yLg9gWKDSOXJ5f88sqUxJZ
 Q70w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797276285; x=1797881085;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yc+gcfDRUZ6H/HFelwke/4cKmkR+0frDcmpxKwkJX/Q=;
 b=Zez9EiB7LTYcgjn9Mq+hWCyRplE/uvxf+12ezNRASIY55MnMWp0XEOto6cNEGvCyp0
 iCFEHM3UKvHpVVi8lx88xR5QXTcCBSY8U9BUxvpwm/36y8Mtj5DxoH+LX3CqoV0cDTpQ
 KYKh/OcEHX7JmwaHQcSVel+5E7iDEuEuPiXuog/Ch8xqq+TCmYkx6JngjjYf8VigGOdE
 cR2VeUETmao5K6DfFJBwJvhwG2ylxAVa5e9wjogCmnQbRkbkzN61B3Mfgw+SjlYRvR1t
 ijF+UieGhcO2wJ+rPgHOoWII1+sEbiYVusVgb5Syj00Fe48h8RwB0WSnX2hdLo26P4GN
 goMw==
X-Gm-Message-State: AB4q+uFkdAkyaG4cmkJEF3rIVqtN1VVrpLqGnSiLbQT/gV1WZRqnXFff
 RXKFtZFrqQXvQ1WQ7oG6M1UFb4usuj+rkEfIQwXt1/tbKnGM0/hL1WjubLW5LsjiTji8Tou8LoQ
 u2b8mQbcXT29XzV5T16sBDw==
X-Received: from qvcrj21.prod.google.com
 ([2002:a05:6214:63d5:b0:921:7ecf:e8a1])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ad4:5d49:0:b0:921:d99b:d94a with SMTP id
 6a1803df08f44-923f5eabcc0mr163971026d6.44.1797276284320; 
 Mon, 14 Dec 2026 11:24:44 -0800 (PST)
Date: Mon, 14 Dec 2026 14:24:43 -0500
In-Reply-To: <llkedu3chlecmxhde5w7ipcasr34wy77xqtxdlcbjcy5lbpswc@vyybph7mko6y>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <llkedu3chlecmxhde5w7ipcasr34wy77xqtxdlcbjcy5lbpswc@vyybph7mko6y>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214192443.2833849-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2] tests/intel/kms_pm_dc: Load MSR lazily only for
 PC8+ subtests
From: Mark Yacoub <markyacoub@google.com>
To: kamil.konieczny@linux.intel.com
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, 
 anshuman.gupta@intel.com, jeevan.b@intel.com, mohammed.thasleem@intel.com, 
 swati2.sharma@intel.com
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

Hi Kamil,

Thanks for the review! Pushed to master as a172e91cc758:
https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/commit/a172e91cc758e0170e9b40c9eb5540b552c80474

Regards,
Mark
