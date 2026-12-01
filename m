Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDE4606A31A
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:27:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UvDTRkVY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9B81210FCE0;
	Tue,  1 Dec 2026 20:27:17 +0000 (UTC)
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6710210FCA2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:10 +0000 (UTC)
Received: by mail-dl1-f49.google.com with SMTP id
 a92af1059eb24-194d0c31715so118c88.0
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 12:26:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156769; cv=none;
 d=google.com; s=arc-20260327;
 b=QiKHKwY6jS3hCeLfCaFP5556m5+ACv1sJvAz3CikwnI6gVww4GX8FUCoMsVxWKVaDk
 eurUdPoi8a4QzmWhrv/PmSvwcV8Q8qPQgxD3+xXqutiPK+tt0TA0DkHxaSDzeg1CrRPO
 kOp79SKeNHPVG82aQH2RHBB0xQdwPkXhEFgd0Kbx/kOTC/cDtGXh9q1yML0DtwqbuNGq
 UqlUiD0Ym0oNhZEihrZLhIpCZQKyL8SYU7NExFVm45ofH1cDMSQmzzOqMgrEeCXAzHWc
 qabUPWHUdQkn2Ij7xRsBUqPDvbNnwwTe58tymQ5MqySaxmeqAqloSL1SEwbBAjsPI4m2
 UrBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=d38gpyVceQKwv3tZF7UgiJy97rPnLnj2nstUX+aPMhk=;
 fh=JyXPOAuNHPP1NCZE778qcMov+/HBZ4ewg42L7rcEtNc=;
 b=Kz0XvjoujyN6pGgxiL27RhMjhdc/ZAsVG3iO979kvPQ9sIyzl0exZNfVQ4v+EzpsIF
 DPg3k1K2egFQLt6BlOuJnHTkE3RI+HzoOyUrSHRJWXWZZ3i9v0uonLUUregwOR2xaVxf
 PcNE58rgWCXJLP2NivWBGngLivE6z4rfkXfvJDi+xeuS8AYMp5nZSX2HtVL0U64YDFU7
 71L/D+HkhIagKWJN7B40Ku9JG8faeMm2FQ55mcwSQDwD5LHX3prwzRjUYLPmOnEYdBbJ
 rWxwZ8IFWcazupRCgaEGAUnYlaw8Ij7BbqqJUXO1fkaNa27TAMZTqLaLuq2CkowV5/Zg
 34Lw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796156769; x=1796761569;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=d38gpyVceQKwv3tZF7UgiJy97rPnLnj2nstUX+aPMhk=;
 b=UvDTRkVYy1TM+xqABR1x8iIqNsdjAiiFcXqGyHvZrf/QauWQvutWWCgYqQumVV00T3
 GGphudQRMjNvoXbJvT2Jys4Fm30XATXwf0bB8dRvp9fKLZ3i0mTrF34l0RjNcjVuZ6P/
 8/jAv/5sd3NMas0XTDKlAlFQFzA22250fWRFHWDQMVDbBzwPpNSLZaMi1SJtBYUexnk/
 F5hLgk69Fd0Gq/M7Z9K+eknCIAWPQjdKaN1BT7ymTuSK11tdDvO6tcoRcWRAjHHc8Ysz
 LBeYVFofu/ocvZS6nkZOLDOBeNYhATc2d4v6E4TcXXMfhAnAOldjQNQqTLFrfxeMZhzv
 5fYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156769; x=1796761569;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d38gpyVceQKwv3tZF7UgiJy97rPnLnj2nstUX+aPMhk=;
 b=ZSMpHjC/QeuYEfvOiz2SuHxDXp1icOQ+u5JKssQl20f8bYCoMG1YrUEIjAm9jwov6e
 b/a++CerGeMc+k4EnUWHD6UuoVWzCEcVAMOxFUvv6Suv2wzxtvRJ+6mq8DEUUl97wI+d
 uB5icwpWRHyT9VyKANmqsJoz3VO88Aq0VDcsnGrRJq+n36fKmelv0B/vahbg0dV+1Y0Z
 K8tZ+hSbxNgZXhBf6lXRPaNZNfRoQUlAhTIzSOhjnH6+1AP73wW9X/vSG6brRkr4hbPL
 VR21tB5diGvT/zJZHiomrTmXeLU/2PJ9aiE6Sn1FemOtjFSXRdfonXCMtiiiBEOisb5t
 RVkw==
X-Gm-Message-State: APuU4Z/dtP974xckUtefN5EO7g751Bwz42ESfwNpwpgXoUxbBy7dwwpT
 leZEStW0yZH/lLEYx8NlTxUlT7Vcq9AgR/a4b1/+Oe3r/fy9bImDNrDgRBuJVtIPtwFVEaTvFaC
 l2NpNCIa/F+rPs8FaNh+3MO7FSxYt9LKFo1c3gCE8
X-Gm-Gg: AZFdTZcdSpv0Q+I0oEv5BdWGtaihn62S1ReSYdMRI2Po93U7IifR/Dv5FJ8oeevVYqK
 rVgClroI3+kl7ECwWw9tXT2+L+A5Jel6zMRXotmJR0Z7od2ljmK3T3kra68RaNswmztD6T6Hrci
 /MwXZ2i5vwfa39S1KOhQEKGURqhY8iK6ubQlXs+A3/e9KuSePFjP3Lvi4hWpYKOaCFfID8/ruUB
 nR//6NHcrOO6i/hnyYITVW0ZjV1Ydo8CrhJ2DKcvEt3p8aWKl5HJ12WZTvg7vqslHsKCJ2K6QgE
 GaYQbCnpUgme1asiNTgYvq/EjdUH60lpkw3+w2NaPckU31VAZxr0v1OJgZCnYg5X+CvQPamlaK1
 CsIHvDD+2ShvILI+P7G+hdMYQJi3/BirL89hKOdyxsbPAfOsXwkloNyCkOYXCaRLlh9Q=
X-Received: by 2002:a05:7023:a4a:b0:149:8916:defc with SMTP id
 a92af1059eb24-1b5c565c210mr7759c88.0.1796156768645; Tue, 01 Dec 2026 12:26:08
 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 14:26:07 -0600
In-Reply-To: <20261126100201.606756-1-contact@emersion.fr>
References: <20261126100201.606756-1-contact@emersion.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Tue, 1 Dec 2026 14:26:07 -0600
X-Gm-Features: Aa3M54oeKWx_JFJl1hoovFy-JP8DvdhC1vQaGH_i_1xBpMhZnOwHOoNHG6u1Fdo
Message-ID: <CA++eeRNy4W7NuFXWwi1PX32a1toc5VZ8zYixv=MUEGtd1tOH_A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] lib/igt_hdr: switch to libdisplay-info for EDID
 parsing
To: Simon Ser <contact@emersion.fr>
Cc: igt-dev@lists.freedesktop.org, Jani Nikula <jani.nikula@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, Karthik B S <karthik.b.s@intel.com>, 
 Mark Yacoub <markyacoub@google.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Ryszard Knop <ryszard.knop@intel.com>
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
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Simon,

Sorry for the late reply -- I was out for the US Thanksgiving holiday.

Thanks for addressing the v1 comments. One small leak spotted below on
the !info path; once that's fixed, feel free to add my Reviewed-by and
Tested-by.

On Thu, Nov 26, 2026 at 10:02:12AM +0000, Simon Ser wrote:
> +	info = di_info_parse_edid(edid_blob->data, edid_blob->length);
> +	if (!info) {
> +		igt_warn("Failed to parse EDID for output %s\n", output->name);
> +		return ret;
> +	}

This returns early without calling drmModeFreePropertyBlob(edid_blob).
Jumping via goto out (placed right before drmModeFreePropertyBlob)
would keep the cleanup in one place.

Thanks,
Gil
