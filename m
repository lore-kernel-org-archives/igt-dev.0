Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13A6606A33A
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FmxwX7uO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7481710E7CB;
	Tue,  8 Dec 2026 20:58:29 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9A0010E122
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:54:28 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9213659143bso6056616d6.0
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 12:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796763268; x=1797368068;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PdWJwn/ZkRVPK9kT2pWNn0Re9JNrB2w0R17oUkWLXNA=;
 b=FmxwX7uOAVKL0a5CLoXbf2EijjPTz5aLu4ePw2cPxoknnfk6WYZiualct5sR8x+sDl
 7swx1UKyl00RZsiIVIdeLCVn1mjFnyFLx/XU7ZHTqJ919d3VoA1a9upjljENxMyAbyoU
 DlzfvPpGQ8kqIz9e6FL0NpvnNhXHI0EjB6VSuS8BZISqvKCVZzLFOII0ijau2HwSD3nM
 O+xi/RKSs1NFZfLiuvZPVuqyeO8x6q48hqWpNXNrAwxX9xkn9fVo0FmTHTWVHZJZLv+r
 QOfZ7U8wgQPsjqEH5OpPf7WVIPPjv/2zWwbiC/gTz+vr4ONKHzrttWO9Y0LAkG7kIVtt
 Vu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796763268; x=1797368068;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PdWJwn/ZkRVPK9kT2pWNn0Re9JNrB2w0R17oUkWLXNA=;
 b=abss3MFll0qsw3JRqGnV84JNyIW9LL2kGrAXDZzKjtPIzQdXw/2HQABM/Ll6rn5nqo
 TDeFm80YnnvxJ4Vt5MmTYhyKTxQGx0+iSjsUQpVgLDTtD18Nqe1ea6jTuiy9hxbcByLG
 bbnySZzlXNtJqPnovaKMrqqgUwRwnH4N8nQBdlP+zd3NvN5VI/XcazPXnQGJGD+EZ/8j
 FyWU0mVlC70lsdd5x1TEmIr5u4EIeoQWE4Q72j6xON8qWxR7IC/hovoDthTmCFi6A1R7
 15jLdmphUtWfMOnUcUDorg/2hjjuy3jSKuu6nhygw9N8j2h3b4wu+QR1BGrpeqjSEuUw
 +OzA==
X-Gm-Message-State: APuU4Z+3HqfQFQ0vX9bWLDgqon5cPrbMHlqbIcFgpcW9eP/EH+Cl2tKU
 XwmOonm1sGLKEVjmkDChjz+vAk7nBcKcndz981xWkenT8EAOf7p6GeQQ7PT1TiDtvje8Glw49ex
 CEZtFKV/TEBk0Gw==
X-Received: from qkbbn20.prod.google.com
 ([2002:a05:620a:2ad4:b0:93f:18ba:bf7a])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6c84:b0:949:7497:7c22 with SMTP id
 af79cd13be357-94ac2f09eb2mr120564485a.80.1796763267657; 
 Tue, 08 Dec 2026 12:54:27 -0800 (PST)
Date: Tue,  8 Dec 2026 15:54:26 -0500
In-Reply-To: <20261208195503.975381-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208195503.975381-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208205426.161625-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t] tests/kms_properties: Pass tests[i].atomic instead
 of tests->atomic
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

On Tue, Dec 8, 2026 at 2:55 PM Mark Yacoub <markyacoub@google.com> wrote:
>
> The dynamic subtest loop in igt_main() indexes tests[i] for the subtest
> name, description, and callback, but checks and passes tests->atomic
> instead of tests[i].atomic. Because tests[0].atomic is false, every
> *-properties-atomic subtest has been running the legacy
> drmModeObjectSetProperty() path instead of atomic commits, and the
> atomic capability check never ran.

Nice catch. Switching to igt_require(display.is_atomic) also avoids the
bare continue inside igt_subtest_with_dynamic_f().

Since the atomic=true path in test_properties() and max_bpc_prop_test()
had been dormant since dynamic subtests were added (and
colorop-properties-atomic had never exercised it), I tested
plane-properties-atomic, crtc-properties-atomic,
connector-properties-atomic, and colorop-properties-atomic on an xe
laptop with eDP + 2 external DP displays (and 4 disconnected outputs);
all passed cleanly.

Reviewed-by: Gil Dekel <gildekel@google.com>
Tested-by: Gil Dekel <gildekel@google.com>

Worth Cc'ing Melissa Wen, Chaitanya Kumar Borah, Swati Sharma, and
Kamil Konieczny for merge given the colorop and Intel CI coverage.

Thanks,
Gil
