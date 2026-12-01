Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E73D606A33B
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 20:30:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IpBYfa8U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4E53310FCFD;
	Tue,  1 Dec 2026 20:30:09 +0000 (UTC)
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D117910FCA2
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 20:26:16 +0000 (UTC)
Received: by mail-dl1-f51.google.com with SMTP id
 a92af1059eb24-194d0c31715so119c88.0
 for <igt-dev@lists.freedesktop.org>; Tue, 01 Dec 2026 12:26:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796156776; cv=none;
 d=google.com; s=arc-20260327;
 b=lf5o4y6YY4mYrtsCBu7ntFV9Nio11hgvKzKRW2uK8uypRJYhXm4/Y95p6lgqLOqWUm
 9a3WCWsJUXQSk0XpI8TssaDzLfCByjX3R95MguSldcWFzJx6mO5prDmul+YsPQw0YXME
 ROsF6EEBscFJnl2KhKTWDBP5DM5HT9Q6PQiteABoCjeHC7LcXnN0pZUr8zkVLcNrphiR
 AkZHJrYTErmK9dzZHoRuEx2eCafZq4l23jbcLyL88wBzr4k6rVrwHdOVd+009lO23mox
 osi5Civ4pb94vEfDtwQ2RpQLmEpZy8sJELT+860BG+e+H0F1H0qJ1pSWS2oLvjbIp95R
 4anQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=JXAuO7qQyOiYlXhq8BefVsqF0SzjzMNWwyRgnWH/RgQ=;
 fh=JyXPOAuNHPP1NCZE778qcMov+/HBZ4ewg42L7rcEtNc=;
 b=Xo3QiLgPiehPK4aetKYtXNWGmDxwuwARQOjeTxjhBKvpflSW9zrTbJdhfgHze0RIyM
 oDowPvAmP0f+wkJr+fttN49uNu1x5xB5IVndJT/hybIs+VGmL228eufOPVSPF+RmAh92
 TFOHgDeu2N2YnbkWRiZjzYlgA9ouLrI8ijtNausJRDEUgPEHGi+FqO452NhYeOcrS5KO
 s3gllJcCyzv5+gUq5fwnvcVjSl6MNlTdPW5EBrN/kxEqg9zOHmUNGN+E3xxNsjQ+OLGw
 O2kDS/LiGVvqlY846DJL+ir3c6yj5R3DftsROA1rQyTIfhbzWOAh8kuZDYXfgAgJsuot
 dVpA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796156776; x=1796761576;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JXAuO7qQyOiYlXhq8BefVsqF0SzjzMNWwyRgnWH/RgQ=;
 b=IpBYfa8UX2Cii6vVoSYg4f8bq1FCPM5uog5VtPuvGju8VCxS479PrA1zfgf0zjDCp+
 qizM7ZiNCc1kwUx5aQbZoZVRbV/qiebYCxlP5i1siBkmqsroKBjKEOIJbyhcHcZE2yjk
 3FLlGcGTmKTdMcpg7fc8VoHMhaEeapshkNKD6q7eBsUUbE5429mdy7Upqb9UX78Ez8S4
 iEbGW8ZdqS640GA8Kk29osdWDSOnuLc2SPd+3HHATLYYpTAhA1cCxvYuViu9sceSzpbQ
 woGiFMkm6+fXawnjja8ETM7nZ/VGa+S/xDloICEIPZPlEUmS/bBdCdPlt89ulWS5KucF
 cYCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156776; x=1796761576;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JXAuO7qQyOiYlXhq8BefVsqF0SzjzMNWwyRgnWH/RgQ=;
 b=E1TVb8KaHJPreDuXKVFLvfp3EKE2o45X9G25R6OfJfyMt++OvIOXSnprYZjXrAxa3d
 CNWhKMHfGftSSNt6rRMxTz9ovkPYCuoTh0utkADnwTa1UWCGNnuu0LVL6m3h80FO7onG
 Pc8IyWqVetG2XGnhbRH1NK2PNwsZJmzTlf8+MGBEfh97t1IC7f90JzCSxGFNcXUCTkmk
 VaF2mrs1rFpt4DKmj6hX10lDu54Kqyvduwfah35fJTDP96N6zxmVwOKtG1rkp/eYiQ4u
 hf5aArb3AelRbFBdubOIM9w00ZtCmP5R3PfRukU3WS5Q5iqg+xqzaGci273BPTs071K9
 lvRQ==
X-Gm-Message-State: APuU4Z82TTsC3q8xWd18goFsbrMI+alS53cuMWXjNObltdjayQWHF22z
 EaDvJal7jH1BPYz8bhHyRmLu3iBFelSFPaIOkHE7329LCtkafd5YrdnnCN2aoevsN2zh1I2GcJW
 /ndu1JSaGYQw1waqC4GSlJtrKO2XviAzVkYXW2ZTt
X-Gm-Gg: AZFdTZfVqKot4yaUrOc093rBDIT3gU+qrd/FO1HkEm7pyKwoG4UhY9krqowWwKeOak6
 1qVB2S69l04KxPifi5Vbvs71iPT44iUCZAWutNHh9HYHAxXHmS620PFs/sMin4/N/gXWZM8XxEa
 yUDsahce6cDqjwVRxi8iVt2bgdKvFYJ6J9wBdXlAJ2zV4f7GtxAAEQjyHV2yi0NPrOp1hMWW6K/
 e9hvBA0ZqOqJJS4b1qGKPxreLLXV+1MmTFSBFbCERH5K63cU1b6fAbYmpyokMARtQ+vfeX2qpmb
 477cXcFkkoE32sXysQQlG2CfEQQR/6R4Q9fnlW+TXjNBE8+f2UK359mDUYApF28IsNrN7TzAjXg
 wijBIMNcNg7OyVzO97RLnS/ryvZwjJXOS7YbVGLXchyMKBZfAcXDoDCoY1M+ckS2zBT8=
X-Received: by 2002:a05:7022:1584:b0:143:89a6:9e9d with SMTP id
 a92af1059eb24-1b563e0a1e4mr138470c88.5.1796156775471; Tue, 01 Dec 2026
 12:26:15 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 14:26:14 -0600
In-Reply-To: <20261126100201.606756-2-contact@emersion.fr>
References: <20261126100201.606756-1-contact@emersion.fr>
 <20261126100201.606756-2-contact@emersion.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Gil Dekel <gildekel@google.com>
Date: Tue, 1 Dec 2026 14:26:14 -0600
X-Gm-Features: Aa3M54rLD-7whuQ4jrFAQ54c217UzdY_bbFlRO-y3Dygm79D6WOSy1b71nMz9jY
Message-ID: <CA++eeRMDV96++8_p22VEAR6k5Kp+8-vYC+UFn14YSN_jjRJ8mQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] meson: require libdisplay-info v0.4.0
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

Keeping this as a separate commit makes sense to me.

Once v3 lands with the edid_blob fix in 1/2, happy to add my R-b here
(and I can test it for a T-b as well).

Thanks,
Gil
