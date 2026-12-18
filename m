Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2440D606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kssp2CAl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CDFC210E569;
	Fri, 18 Dec 2026 20:29:09 +0000 (UTC)
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com
 [209.85.160.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 336EA113AA8
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:27:59 +0000 (UTC)
Received: by mail-qt1-f179.google.com with SMTP id
 d75a77b69052e-54492d8a988so90551cf.0
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:27:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625678; cv=none;
 d=google.com; s=arc-20260327;
 b=al1UdC5DFZpDUdKKGcHLASkYyBY712NAT2bQKoco+PxOMqNth70Lp2JQEVazuYFxh1
 I1NCmwKPrz1ubj3envWdSw1bLQE/8o7d/K0hLKi2QqjL9pM3gPrMlWtoDDuWwKbuQFkg
 48G7z1MvjoRbIgUW9vg/YqIyNtmsYF+zD79lTaBSQano9pDfZin6Msq8iM25YayDGgqf
 nmJ4fDpjqM89XiNqSeX2E2N6A3ZMrRAt/fcCo5jqUm00SOLLvKSeCem4MXYU+B8l02eu
 F99Cyg8NKEriCa78bMmaQHy6B2RqBpILU2BALbbgCFKQK6Nk8NpRUti6Hm4Ft6Mm6U36
 OrBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=A4nnvqhK18Z1gI4EDbuOtAsBQQmUhHdp2NhTlhz1KLQ=;
 fh=wtMpw9JtswfHhyRcTusmJSXNK2VLO3oDFX9gXP1VNV4=;
 b=CDUL2pqjAPah3NCxOHI/z2OZeVzJLkb4APU4NzGYd3yXkAZiHKgFYwvVF+xjy5UzPG
 zohU0vF7rQ/mLRdjc7P0aJeCvxLYKgUilMKkJhuRmXA7P6/icwIMC5MGYu8tCVF/AykY
 8uuNX10IFAL1/csMYXOUjmXyu7FiN+ygQ7L3SINGL2N6I1B2luc66ePCEsBGJtHLZ2oY
 JYW3AZIk/0aU8oB4teqoGfyvKNMlj4hQyl6661FFPOOf/MEryrov6cCeoNzSvi8xS0B7
 /vvDKHKRhZOsP/tSH7xo5TJz6KtsX14sUOrh906gdKaExZgDT98M267qvhKFEonY+Yvd
 F/Jg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625678; x=1798230478;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=A4nnvqhK18Z1gI4EDbuOtAsBQQmUhHdp2NhTlhz1KLQ=;
 b=kssp2CAlBwJSEitEATlE/BtfbYU29sd+dAtq3oxqRQR1chrTcINmkgIZckEGeXqZZE
 YZPr88Et2t4AKgThrh8/xsUG/EtHrKlITHJLuLSUjKRvXMjjIS21mvGGz/Ngo8AR0c2t
 wpkhP5XomlW5wTmAZCc9lO3ZXCFTNhMPcQUHrZgy/Em9C/QrVd549tDIKKlL58wXOSJa
 bd7bvhg9zLKDfr5AfxZ54MYpPmRNp1twOKeg1mjrYVqHu+R1gZcKZwkycdIhAr707xA2
 4ntXYgQ/JkcR1Iuli4NCTbRCpjG2sVnoadUjV4MnZxpq4IDdfQ2i6Bts6gaSgM+Px/Dr
 hs7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625678; x=1798230478;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=A4nnvqhK18Z1gI4EDbuOtAsBQQmUhHdp2NhTlhz1KLQ=;
 b=cwBdnn/kAmbyZT+A4I9vQ9qRBt0XWzsDq5PG0SCWauUhCxco/atTpDVV1zZfaK3ipn
 ihmc7MgRt69bRPJIdUkIszpm5Hjf20HK3jWgM0na23ffWzb2En06noodEJUbIsV+y/2w
 u9nbTIBKZ+2EXLMCnBKrqLpYlSRhgCAOmG6lNZsdf/GwxCn94Vbve3gkhhg+0Z6j29b0
 FvvXXF2OhFc0BOGDBbPc2KXVirq3GNkI2PQxtT46dH/2d0UszDTKEEh6OkwlP/jlX5JF
 gn0pfcUc0mgpiP/coHFkNSc6Eu7/Xh4OSwe7qS0fDefmvAC7RYgnvuad/iy6NEgm0IsE
 Ux8w==
X-Gm-Message-State: AB4q+uFH7WdJxZCEUeq0POgENwbQg08AygnphOvs07H+YVJzY4v+6ReL
 kXfC+n4Jl4/D2ySbU3vAyij6YZGB4rMcYQ/I92ZBLK5K/Cs5bqkVF2yyJ6DdQBqKRbL4OCVbTfd
 eWgTMlIoGWQIGiRGlEcFIOBuSdbl8Y3dNnjBE+0WG
X-Gm-Gg: AZFdTZcxkP4+PvaD5lqE8CjJ3lW0Kn1zsDyJQEUi6ToqDNMO9V212E2fYzlNkxL/xii
 /45XfhaCqV7Edrhd0ycs8RBX8LfXeMr+ZOnROUBGLbgB+SfS3YeQS4vx1fyS875rh389UlAEL8r
 8W+b0Dm8+zpE28/BT8bVmZ+FJjSeIN9+qXsgYV9fGi1x7VOq7mrlbbEKE7K5cxaTFmBkgBNWeFj
 hW7AzsU7I7i/uwWA9crx/DfNWvsAFDwY9lrlhORuX2ErsbNUXwO8NzKznH6BICO0buSIOF7Hzzv
 rhy7hZ6WF3W6ORRnzjQsjJj2cLrwkIRhkLZ8/VxBdeiTpBSiCmdY3kSRmGYbl0DeYAFdHu/+no0
 ObCCVULG2OiXdgpB2F+6zqkDYx1Wg4pmroAVnRSoITQ8Y4O0wwWLCrS3qdSo5gV7MIzpCxHrKWU
 ZfXWAXoqBkXIc69/7LDRNj/t5oWMBmc2rsD26uNlHAfg==
X-Received: by 2002:a05:622a:410d:b0:52f:9ed4:8d76 with SMTP id
 d75a77b69052e-5606833ca15mr1479671cf.14.1797625676585; Fri, 18 Dec 2026
 12:27:56 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:55 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 19:18:27 +0200
In-Reply-To: <20261218164323.1371258-2-markyacoub@google.com>
References: <20261218164323.1371258-2-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:55 +0200
X-Gm-Features: Aa3M54rLsBRND2L8y8a_hxH63gxbUGqQfWtS7ljf2TbOM9oQAoUmd1yHOq3NfkM
Message-ID: <CAF60Ptwom4hhFhs1kTpYcZZzdzCGGTa3L3FgDNpVCYied=OOgg@mail.gmail.com>
Subject: Re: [PATCH i-g-t 1/5] lib/igt_kms: Keep fitting modes on -E2BIG and
 -ENAVAIL
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Jani Nikula <jani.nikula@intel.com>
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

On Fri, Dec 18, 2026 at 8:43 AM Mark Yacoub <markyacoub@google.com> wrote:
>
>  		if (!ret)
>  			return true;
> -		else if (ret != -ENOSPC && ret != -EINVAL)
> +#ifdef ENAVAIL
> +		/* msm DPU: no free HW blocks; ENAVAIL is Linux-only */
> +		if (ret == -ENAVAIL)
> +			continue;
> +#endif
> +		/* msm DPU: -E2BIG for clock/bw/width */
> +		if (ret != -ENOSPC && ret != -EINVAL && ret != -E2BIG)
>  			return false;

Guarding ENAVAIL behind #ifdef ENAVAIL and continuing mode fitting on
-E2BIG matches the msm DPU atomic_check errors while keeping the loop
bounded by the connector mode list.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
