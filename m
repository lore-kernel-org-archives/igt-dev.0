Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E96606A31A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 20:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XCRF2Btn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 07A0310E07E;
	Thu, 10 Dec 2026 20:20:27 +0000 (UTC)
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88F5D10EDCC
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 20:18:28 +0000 (UTC)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-9496ff065bcso24567385a.3
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796933907; x=1797538707;
 darn=lists.freedesktop.org; 
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1PJ9Ed9TbDD9XhzIhPdAGxlzaBvg4af9Z0wCRThyQ9s=;
 b=XCRF2Btnm4g5Vj6NZTzZLnkFXe6Fwlctw7oZCGTiTf1w08+lLKlpqh3y0xDl8xpW3M
 VplA0a/iIuvlerH/Qc5R5CCl3iEh0EqC63AXp6geFxX3xe9GMX1QQlZ1I6XV64svPuLZ
 91yxhA2yBPVrJYQbgp9z7VKOMcf+pNGIK69WkVmzoHp7WEiwFjMi2hEev3XB7Z487yRi
 uJZ42JSG35qlpi+1I5ylkXFJ1AD7zPnPiia91W5AIWd5homP+kfhhUCIGnUdpZhWy+4N
 IF/ZqcNTe2Lrqw6cDZB/eILDXE4A1FGg9zNuiYuPU2AHLGtnhofFzQZuUA2nVBbcI0tt
 GPBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796933907; x=1797538707;
 h=content-type:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1PJ9Ed9TbDD9XhzIhPdAGxlzaBvg4af9Z0wCRThyQ9s=;
 b=n75jq8+iQFnn7gefXPQxnzvK13BJzxBAdlkyzLlz3sT0TQ5kv88IcSag06floRKLyY
 efHHybLzSVcisu955uzm7ZiiP7N5kFEVFUsoRDs/3gVVQDa1w9SReV+ZgxqNh+UuDcYW
 WMs5DSMRAeeXz2oeU3U0xxS8uDffXUAh0vUWbcsImeGN1jRR9EnMLGVeIK/2tPOdLIQN
 KDNdB5b+mNEO3J17A3iX8Cpma4CSb5PxjOHNaDlZaW6VRi8UfzXfWL5UAXuFD6s8PieL
 W0Mp5Q8wbHa5FIatzW9IvHsyIKfBFwMeir8Nl60i41BIFo1mgb1enQh6g8hiekkd9dsH
 qvjg==
X-Forwarded-Encrypted: i=1;
 AL+hErERxtkva1Y0YJwulV20CoHJZF0XeaiF6gXIMLRBAVzaHPmEPNPZh8q97/Ajov9NXdV28DoLEW7N@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8mvw3KU64aI0Wkxt1RnxzUXWY5LvYlBs5pDKGg/GaddWEhPQwj
 T5b7iB2vN+r22Xtm5sgJI8McY7QHaFXM8JwMZet2+08E3XfxBr8iXZzWMdcIjuatAPNf6/tRU5E
 Tr2SWQxckBcy6Rw==
X-Received: from qkci4-n2.prod.google.com
 ([2002:a05:620a:a984:20b0:945:c41b:315e])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:2699:b0:949:7b15:95c9 with SMTP id
 af79cd13be357-94ae6e021e1mr21286885a.39.1796933907209; 
 Thu, 10 Dec 2026 12:18:27 -0800 (PST)
Date: Thu, 10 Dec 2026 15:18:26 -0500
In-Reply-To: <20261210154619.1682993-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261210154619.1682993-1-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261210201826.1063530-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t] tests/kms_colorop: Free sw_transform_fb after pixel
 comparison
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>, igt-dev@lists.freedesktop.org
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark,

Two minor nits if you respin (or as a follow-up):
- set_color_pipeline() -> set_colorop() can still igt_skip_on() a 3D LUT
  size or interpolation mismatch (can_use_colorop() matches by type only),
  and the commits/out-fence waits in between can assert before reaching
  igt_remove_fb(). Moving sw_transform_fb creation and apply_transforms()
  down to right before compare_with_bracket() would close that leak and
  also avoid the SW transform work on skips.
- Using igt_assert_f(match, "...") keeps the failure message descriptive
  (vs. "Failed assertion: match"), and "on both passing and failing paths"
  in the commit message applies to the comparison path specifically.

Also worth Cc'ing Harry Wentland, Alex Hung, and Kamil Konieczny so
maintainers see it.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
