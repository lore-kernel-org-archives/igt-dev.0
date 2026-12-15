Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3044606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Qkurw/FG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D33110E1A5;
	Wed, 16 Dec 2026 08:06:51 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6850710EDC4
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 20:30:10 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-55df91cf1e0so49361cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:30:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366609; cv=none;
 d=google.com; s=arc-20260327;
 b=HDkO9sStmF9Df+uuaKQjRs6N08ywW5nrNRTenmZoKsVG6bnszyH7363udy0Q4ahzmT
 A/+oNmdMCyicTkQTfjPcl78+M+nwcb4V0USoaI+m4r2Hpzj/129CnJ2fsY+0xmagewof
 f4vDJ2/0J16pTdSbRBVANZaM9TN3esmONaDIgnH4Byin32J6zeu9dwPlMs9wzsgMtd5Z
 C6zEusKn4fCmPkATzLJzjA0gUU0F1bRySOi9ApeXHA0MdnPLLNwgTKqfxLGLW2tr5VYb
 N+XH2Is34RdaB/yLYhpJpeRKwGVZU83XSVVSXxxF9G3s6c2vxcY7SJHFBwy2xaHIZdFd
 Plow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=kqQDaltLpfvYIAz5QdfMh9bvD2MZKLHcGqNsV7WEFA0=;
 fh=00xJRoh46DZ2YHFn9J1bawmYzcrLnLzl7N2YcpA3O40=;
 b=OOIUvMr4mQiIkBsxgAfN1sDmBBbfx8aj8hDkPoyzbHGhVgqOWW0VhKqYTAbbRzO63l
 0AVr4FelLH2OWyDoVo5LWR6dZ364LZ6ghGE5n1jutrr2woQNiW4uqOCM0tPvL49zp8pq
 J1fFYPJ6+Lc7D4qklhwCpXOxvoFfMKdzHfs6jGr9OY2p8xHq1jrXZKLtQ2o7eKfdOPlX
 LOZRqRhVO5KX7gD7QJiP6jiUZt101eA6HdWElyPv+LWyUplPyMSFnG/ZoamHA5cEUdAB
 qqGAIfcKP+M7xjPbBFIGXpk5K2SPE9PktRKOlWeIVfBguJGmIJoVeAXmcW5IXg4s0Y15
 t3Og==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797366609; x=1797971409;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kqQDaltLpfvYIAz5QdfMh9bvD2MZKLHcGqNsV7WEFA0=;
 b=Qkurw/FGI53Zfg0HkpMDMLr1UmokQjqxko/RRlHVo3GS0DdH5yFk/xiBgSXWM9OAH0
 qBou7T5QVJqtj4JKpkHYbRVynUkeQ+k8swHIPw1Ee2TTvQEfsIWu8kVIcCjtS0AAywg+
 e8ObOO5y/I/Ua9TwVDeEYQE6SrBDAUm3Gmps3HSY468d10wdvFf4QFz68pWuZ0FKr7Zp
 Yx/L0CrWRHslyDKo94gfLtPxCAlLjyHDO+d2fTTXPcV4Z+SxfxNST93mN7sSym4cCjw2
 6QmGIMLAomhZW6s98pmZpbefMA7VjeOXhf9pkzehwND6/0XhPhoTuUipXFDuO4+/KdjW
 Jv8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366609; x=1797971409;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kqQDaltLpfvYIAz5QdfMh9bvD2MZKLHcGqNsV7WEFA0=;
 b=p7LuOecZLMFbKaxkQxbwDizQiF/+pUKaWQSQRvqcXE40IENCaeOlheiPxcpoAHfzkH
 WQZGd19UOY/bAcxg1aDUotn2VFRPodgAS67LiXUhLPeGL79mq+DZRPzcb7HxU+IG0u25
 gJa1uzUdF9XuIA7IICZAUvk06dpB5fy3KzPB8tjkAuab1glL+4HDW0IcBMyHiMaY/RI2
 OyLJ34OspaRrYlDIfeGbryR4z/bOI/vu5n6XjVwSWW0nhxpxi/C0LpzTspqpQjkYypF6
 ImcYSzyxwy06ba72wlgA4y3zpYZLZPgpwGq1xTILK7svSSpawPcr9YfqWs/NN8LlhyBl
 7G4w==
X-Gm-Message-State: AB4q+uGS+OkuRU6uXgfmrrbIL3s2N6aFsQaY2KxsPSH1juHnA1Fd3bYz
 eTRLIxit1kw9Clc/qLaj8s93XcHZ8pmTeFBnA/dmSuGRes2+hWdDw7jQ33Dimt3N8nS3g3jOe47
 SioN0RCALT9p3A/h5oaSI0mN6VAcB+ePWnipq0/IW
X-Gm-Gg: AZFdTZd1wi98Zs78JvPqgmvci1HbXlHdpCvrsDaQLWFe+lzJHSGWuOP5hZ+5ELKOILl
 8gkwOkOlBvH5lFycZvxMniLg7dMvrONZZ21tMMdypTS4zBwLL1kI/LGD8+ISZODyO83NFsFWsn4
 1JMJh7Kmw3tqGzFzWQrGKqRScBvvrdXlGoMQYFF97qpXay1dDB4e5QjwHK4ad+OMC7Oqk9eewIn
 DErZ63Hc7fyeAnPqbwOBoDJJxrSS/fWDB9sHUUlDYMHXg7PK77zLxxIJV1lNseZEoYhu+0rMnhp
 pfNJcshhgIXEcXgqVsaRZX2XMDwiNvvBJsw73YvkoI9rwVm5ComqLvmdvH7MT8ygK4z0s0WuIqB
 V79WDDVQz2JpQvtQxdDq0gpN8NeXp8kUn1sRQVOE7ln910uXxlLIpHfMCH84bF6GV2vI7xJRPt6
 P2PMJn4H5W+Oz29GT9O1jyPqnmMKMt2EUHs7LZnmernA==
X-Received: by 2002:ac8:6f1b:0:b0:536:934f:7da2 with SMTP id
 d75a77b69052e-5603d6773fdmr3211741cf.2.1797366608508; Tue, 15 Dec 2026
 12:30:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 12:30:07 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 11:54:10 -0800
In-Reply-To: <20261215194349.1047045-3-markyacoub@google.com>
References: <20261215194349.1047045-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Tue, 15 Dec 2026 12:30:07 -0800
X-Gm-Features: Aa3M54oRYN3vRycO6ZwqxWfO0ElyqHXCy53TVmwhY0F6371mhsybdaAn7SuVkXg
Message-ID: <CAF60Ptyi9nGvbCmgHJ-qrHEyxmWhf795_9u72h4AXtxAnpSp+A@mail.gmail.com>
Subject: Re: [PATCH i-g-t v5 2/3] tests/kms_multipipe_modeset: Use valid CRTC
 routing and add partial-pipe subtest
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exit teardown looks good now using reset_test_state().

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
