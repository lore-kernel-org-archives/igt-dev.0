Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAC0606A320
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:28:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lHlC2Spe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E408910E97E;
	Wed, 16 Dec 2026 18:28:36 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F66E10E97E
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:28 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-946038e22f5so539435185a.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445587; x=1798050387;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kS+rcVyTN1nztL/vpDTw6zmpXjsaltwvcuMMbIiGWnE=;
 b=lHlC2SpeAVgXcTcnp3UdNUp2O9FtH6XSGj80P7ksWBdM5bqgrEBYIMmqeO21VVooyj
 qVeMinWJhXywmLI7enA9erD2qml0x0hXfXGspOt7hKUS5DhZuIqKrmFDHmGNx3MDcReE
 qrG9qV58PNgX8M2VAkwiv1B+FZLAP4Pja2TQiUcedbcfqIxUD1Fq3TS8VCsk25r454KF
 C/Va3pUuLpcGGUuCInc9IYWfgVK8wriIcrDh8hvWJxqjOFPutQnkZqEfPj4aAzx7Y5wr
 rADOoP2DNdkEXB4p6GlyQanpW0bJSM5/yvyrFFx59Otuo+C2Ttw/0O8mr/yW4CshRMva
 92xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445587; x=1798050387;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kS+rcVyTN1nztL/vpDTw6zmpXjsaltwvcuMMbIiGWnE=;
 b=ka0C/GASlemxIHdj/1LE1/XwX1fkHknNAzn6XYp/rGQeiqJgOhap6mNX/b2JW7PpgV
 45nblGBc3FzIocxxjaWuq7oXoYCsgvCgGYb1nB3c/BvCV3oqhaGj/vMR2Ahl/KeZTCAv
 SRrNAcRrTkBP9k/4BmVMBtCKvH1zK+ITk9u2V5OmhH5gnMDo5HdP/ggqeEwcDU4oFPQ9
 FQdolcLN8jS10zXYhwbSvU247eznKjmbH2S/TP5+G04YNr8LKIlgfnIlYw3gE1bKtVhz
 xDbQRDwV8ECsJABhUWDRXgOloWDGxgKkzCq0BwTBlMdxlFKM13lSnx2CejPi6urKvN3j
 iW0w==
X-Gm-Message-State: AB4q+uFxMgeaftQEeOUW5macpRLdj2PGMSrEmI508nWAD456TKlNrJXn
 cbNVfyzP4j7FNMzeSOcEdXayeAGytfWPz27NWck9WRLoslBDzvGBSD04sT9YuP+233z/8flT/14
 TBG9CwXWoPX00brfbUbn1JQ==
X-Received: from qkzz23.prod.google.com ([2002:a05:620a:8d7:b0:94c:98a0:f81b])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:5383:10b0:94b:5b55:59a2 with SMTP id
 af79cd13be357-94d466b8e7amr456306585a.31.1797445587483; 
 Wed, 16 Dec 2026 10:26:27 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:25 -0500
In-Reply-To: <CAF60PtxiSygxiNGzhxV_94yTax22sev4Hd-7NqB-gNg=QNYvAw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtxiSygxiNGzhxV_94yTax22sev4Hd-7NqB-gNg=QNYvAw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182625.3503056-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 2/3] lib/igt_aux: Fall back to pm_test=devices on
 Android
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brett,

Good catch on all four points, especially silently catching
SUSPEND_STATE_DISK and masking hardware sleep checks. I redesigned
this in v2 to match what you suggested:

- Dropped the compile-time #ifdef ANDROID override of
  SUSPEND_TEST_NONE and dropped the tests/amdgpu/amd_hotplug.c
  workaround.
- Split the rtcwake -n probe fix into Patch 2: check whether
  "rtcwake --help" advertises --dry-run / -n (suspending the signal
  helper across popen) and fall back to "rtcwake -m show" only when
  -n is absent, keeping util-linux behavior unchanged.
- Added an explicit runner opt-in via IGT_SUSPEND_TEST in Patch 3
  that only applies when test == SUSPEND_TEST_NONE and state !=
  SUSPEND_STATE_DISK, still requires /sys/power/pm_test to be R/W,
  and updates both lib/igt_aux.c and lib/igt_aux.h docs to match.

Sending v2 as a fresh thread now.

Best,
Mark
