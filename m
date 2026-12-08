Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609AF606A330
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 17:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=PO6CGfuV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D18F10E7C5;
	Tue,  8 Dec 2026 17:47:21 +0000 (UTC)
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com
 [209.85.160.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7977E10E7DE
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 17:46:10 +0000 (UTC)
Received: by mail-qt1-f180.google.com with SMTP id
 d75a77b69052e-55d846e884eso83431cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 09:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796751969; cv=none;
 d=google.com; s=arc-20260327;
 b=a9tDpk58bHoOXIERnAyybKZwkCQjlkcjg5LKhIL8VQEAxLfmXfb/dZL8KQOEnzlR2D
 nIneRh19ZN7AOFdt2olVMZ4Q02nh9Al0P0g6ikUfmELgMNsqWm6m2QNd21ttpVqc8qhI
 AMUQAqVxPMhASO3LMLybAzAKskTk6bKrst/a7zXlT5Ncor4h97iqOWd+Tps1dNXRWxwt
 JaBWuC5AWvTeErBjgorYpgpT5vZGeS5Ac2HAmf3sfTdH6j3YhUeT//NLQVwQ+DT+Slsa
 Y4k013J8xQVG/COIeNLagjC4+XPArMT5LFYnVrYlpl3dgBO0MJSwyRPcLrnst2pXKLr4
 n1Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=KjQXzFRS1VZvLNPhNeQzGDNWA4Ypw4iVPKfGh2I3vCE=;
 fh=J2mjpJUvl5jLH0AivdAjanrzlPtWXkqGl5Pz1oBjoT8=;
 b=eXAXU/Ad2vdtQoi8Marwjndg3D2t53me806LPkKJ5qtKf0iJSQGRwqTuY/r7aJpii5
 VspXdhz4C2lEFxHxePGrhYsLSR3v4qxc4LtZyHydvldTmKPQAVxM7Xu5Wuw4P5fJa4oN
 yios4Q4bJTS+FKQPPzOEEjPJcLwfP72NH9vNVGmDM0AqHoKMN4drEtjLGiTmhMHeuUos
 //MPagrDsc9n3otS6Iszf7Rah1vLfQWf55onmWPkDIIqoYhz7xEJfrbAa8ToujpkoFd4
 dOk5nBpb0d+Q6jqlEIszDUCPq17Xn3vSymArzW0Ep/9URBsUxRpkai4uR5dqfTmSBkAZ
 nrmA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796751969; x=1797356769;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KjQXzFRS1VZvLNPhNeQzGDNWA4Ypw4iVPKfGh2I3vCE=;
 b=PO6CGfuVVPq1mqIfQZODFd0zKwE2qy/NYftPlvs5Og7ucN3QNMcX6pVSRsQjeIHR+z
 SWJVNLjT+6d5T+Bsu2taBWb+AbJHw45QL79+rcfA3YRBAHMBgGRxnLSLCDoCUbHqcJQ4
 vNZhS6YOE++M0iXRoTBKoKjOW7b6xfQ8WxoobEpnx6FL4t6syyFrsWLT9aizNe77LRSV
 pYd4dpp7O99l0jBAlbGwCz9/vCY7qa5Nv0HfarIp7dowFaS6pk2dQFuV5RKmD8LpIv2p
 /b0faErrnRWo2I83QxIVR60VDt1YNvyMFunLkgOIjltUc43G7Gb1e2pJ9UzeQnNHtKHs
 nNgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796751969; x=1797356769;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KjQXzFRS1VZvLNPhNeQzGDNWA4Ypw4iVPKfGh2I3vCE=;
 b=Pr1fyL0OhiQPa/WB/HCZXbF/ytrmoM9T9luOciyz5l8vnfaSdkXo+erVO198J/dZ4U
 54+mheTvtNxRWoHZESs31Y7G+7iPqGDEBNo6DJqdsXGu8dS8ysvqOcVv1ZfZmWED+5PW
 h2B8IZtMe40jz+vtDfAyFLTwY8LvU3WCJk5WUPwdMHfbw+KPuV5u8cPrNQdvRlXKqU4w
 vJp/dKHLs5bPHgTFxkRedP+LlinAbzCpr9VheVJrFU9s+7nHfK2vDlBvdX/5e42Qu8BK
 zC8nkdKRGSGtAv2f01af8hkSryQbgJjxAxj7QIP+DjgHe7E5xGcAaA4gTY718LrnKY//
 qvBw==
X-Gm-Message-State: APuU4Z97ztiNSmDYq1XUmn0gi49oWMna9xf49/Vwvvbp7O28IyFGSshv
 4De+2kBjZn5jO5TrP2Nhwivv+miILAqf5ZqaN/cvCSqgW/sEMm7CRVVP/0t1MQ4sM/HAWxJqXMO
 0dgVokfpwF9L3eSfefxgJ3pyPpsctCngmuoEWYnWa
X-Gm-Gg: AZFdTZdwli/b0JYjs6Xc4nKST1bvDcuD2UEUSqiWO07/9+AbB6N/gy2FPf4GuA3OrWo
 EzsG1u5pUT09/63xPp+cf5tMDzETcCdK0tGY09SBBsGvYnLM0ik1i7nhLZ/DWJIVrN43gTfwvza
 sLOH47Y/Th2youGoSaIFMDvJ06vnxzm5DVvv+8WWVE77/L9Vgcp8kJHOFK7sXApGTGa+gt3GBO1
 deMcc1pdK+kgEz6dreL/9E+LoQEBxoHM6cne8ncqNxKvM+nZFgpHrxd2Ne5hm/KyGEWNPDNMwL7
 +PnPKCaXld6EKozAzb8kjDva8+5SStqyD3v6iU9QGgHtnuw37H/aBBwx2QJ3PHboA/utPf6B6n+
 UMNNgAmZ74WB4v10y08rxccoOy2Pi2vTiYsiEGyPbI3kn82zzYI1hEXeiDRPDsDE2y4WAg3WVy0
 DixM63HOhCfNcB
X-Received: by 2002:a05:622a:1e0e:b0:55d:330f:e2d5 with SMTP id
 d75a77b69052e-55e38972c65mr231185871cf.35.1796751968735; Tue, 08 Dec 2026
 09:46:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205040312.350521-1-gildekel@google.com>
 <20261205040312.350521-3-gildekel@google.com>
In-Reply-To: <20261205040312.350521-3-gildekel@google.com>
From: Mark Yacoub <markyacoub@google.com>
Date: Tue, 8 Dec 2026 12:45:57 -0500
X-Gm-Features: Aa3M54pKaGEqMsNW4U4rhqQJwPdYMoEpkRh8lgdcj3b6urNSTLEr3iFlnFddwfw
Message-ID: <CAC0gqY5+h4=+=V32SsKnBiUVAi30dpKaUXrT9Z_ihe1uRPRcHg@mail.gmail.com>
Subject: Re: [PATCH i-g-t v4 2/2] tests/kms_setmode: Skip non-scanout sinks
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Jani Nikula <jani.nikula@intel.com>, 
 Melissa Wen <mwen@igalia.com>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Alex Hung <alex.hung@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

On Fri, Dec 4, 2026 at 11:03 PM Gil Dekel <gildekel@google.com> wrote:
> Initialize a temporary igt_display_t once in kms_setmode's fixture to
> record output->non_scanout_sink for each connector ID, drop
> DRM_CLIENT_CAP_ATOMIC afterwards so legacy setcrtc behavior is
> preserved, and skip non-scanout connectors in get_connectors().

Reusing the igt_display_t classification is better than adding a second
copy of the probe in the test. Matching by connector ID against the same
drm_resources that get_connectors() indexes looks right, and dry-run
still works because the array starts out all false.

> +     igt_display_require(&display, drm_fd);

One small behavior change: igt_display_require() also does
igt_require(DRM_CAP_VBLANK_HIGH_CRTC) and forces VGA connectors on, so
kms_setmode now picks those up too. Neither is a problem in practice,
but it might be worth a word in the commit message.

> +     igt_display_fini(&display);
> +     drmSetClientCap(drm_fd, DRM_CLIENT_CAP_ATOMIC, 0);

Clearing ATOMIC in the kernel also clears universal planes, so this
puts the fd back the way kms_setmode had it. Good.

Reviewed-by: Mark Yacoub <markyacoub@google.com>

Thanks,
Mark
