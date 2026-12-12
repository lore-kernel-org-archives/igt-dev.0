Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F51B606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=n5H3g+2A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDB7810EAAB;
	Sat, 12 Dec 2026 00:15:48 +0000 (UTC)
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F13110E9E6
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:53 +0000 (UTC)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-93f2373e9b4so177709285a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034252; x=1797639052;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6BOwgCnOqiNCuUzZ7Zl/B+w2IcduzSH/mDnvncwkgeY=;
 b=n5H3g+2ALGLg1SmPEPvChGKXf7fyjmjmMeDF8msm0aApbyCYTy3H4Ul4XP2SePmpMc
 9j0mIC2xK9W1NDa+sW092poQAsWmimCVngz64PxuvOPreOSMLonWbQSbSxiPik0O2TJY
 7k48JmVHLRkvdNfmUEea5rAur25idRvCURkP0qziBg/aSzxh0xgEYNPW1VicdiO/Rlg8
 skAjO//kDeZBNJDg0aKLGBQ4frkH27zcFGXSm1bJGL4brd5W0re1uKML+WLuZsG9RwPx
 q6RtZ4+fplxtt/NdlMMWpiPdNW1zFh2cqBNb4DD2dbkgpOTB9boa/MfMArBCjjMLAYyI
 vM6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034252; x=1797639052;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6BOwgCnOqiNCuUzZ7Zl/B+w2IcduzSH/mDnvncwkgeY=;
 b=lIzYRYBULl5n5KpnK3OJw73ik7ZIdWT7kgd2o0gpRW6ULpyVxzANJnUN7myOUAY4pd
 bteCSQwm/BPwkYWN+pADW9XIrM2TB2qSB3xv4eC8PmxujJHW7ZC5SyRNbsbJVBsETfwL
 b9iHfzy6QLrEp1Wq8FzdejX3KCuGp5UVgFg3dVKlZ6g35kxOsbVBl2KK1EOgZuMW2Rt/
 aFOVCZMUBOGe3zC8KzSqOeocmMDkwZBxaqVu2GmMIFYP2Jc8C0z1XTcVxLNe8qD2dXIU
 1YpV+7BVJFyVs6Eh6oQlAI9XUK3Jz+L+vEe85+Radp4v1tXQQ5lDBTIOILkKiZYV5khk
 2InQ==
X-Gm-Message-State: APuU4Z/vNEGCAY9e8lVQknhK0IFJ7dwT009IEEbftdSsJhzC54rkbRKE
 fWRaJjkYu+mpBGZ6vU+NuhfRgalK0jwkWu8J1WjJeVu9GJWG0a0M2gV7duDeJSXjftsflYUidJ/
 PLCm4P42ByU6eLw==
X-Received: from qvns12.prod.google.com ([2002:a0c:f78c:0:b0:921:8023:b164])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:318b:b0:949:60f3:1cdc with SMTP id
 af79cd13be357-94ae6b280b4mr752695085a.10.1797034252054; 
 Fri, 11 Dec 2026 16:10:52 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:50 -0500
In-Reply-To: <20261211195404.2774667-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211195404.2774667-1-markyacoub@google.com>
 <20261211195404.2774667-2-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001051.1297813-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v3 1/2] tests/kms_rotation_crc: Scope Intel-only
 requirements to Intel subtests
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com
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

v3 changes look good; Reviewed-by stands.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
