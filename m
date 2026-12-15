Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AA4606A31D
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HzYdzeFN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA64810E1A5;
	Wed, 16 Dec 2026 08:08:55 +0000 (UTC)
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com
 [209.85.160.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6F98F10F66E
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 20:30:10 +0000 (UTC)
Received: by mail-qt1-f175.google.com with SMTP id
 d75a77b69052e-54492d8a988so35001cf.0
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 12:30:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366609; cv=none;
 d=google.com; s=arc-20260327;
 b=S9+ltniKt9u+0DFEjno1z9ewg9N6COL3DVzKvY1lRm+OMrCd5QWD9ijAYMKjeys8Q/
 C2ZrKU6+f++9JhjquyucB7cOiS1F4osVgpYln0CkYw+1atrfkOn/XA4gpqR3uFbspXvF
 LXxeMAaRFAzDnQ8QlQGvHg4OG+z842EA67Jmhes1aRhy0ZaRxcmlyVpHVaYgqc3+/37x
 q4FQfUgBk0XOL6qhS8ZGyn6a7x1d0QTlxUi7zkHhYAUSW4f9dtoWpuMrO7HsJZDt5Irh
 8/in+9W+YsM0Bvf4dM33ZdUNJlMae9xIOL6S14xx0xxi/4UY19MVWTTPahXde2oz2wns
 eNTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=dVMBlbhMCa2nOoTrxftmyjBW7uhzWlcrgjb7JjVa/Og=;
 fh=00xJRoh46DZ2YHFn9J1bawmYzcrLnLzl7N2YcpA3O40=;
 b=ZbraBmmqc5qGofYv8MMACan+Rtx4skOpStAn0w9N90hCYIbUF69Mnn0F1PDr1HYbdW
 vkmcYzKTCmBsALRdYk5NhbyLscyzeWDlg8WJoCGW43Cq39/3oHApxe9RG5yIoIOB3dxZ
 Ia1ThV+n1AkPt+jWL1SI4fvclKWtkNvKFcsK2BR8jFlPCcHlGlTM6V7dFw9alkQKjTFt
 usRvRNt/wd10a5jMuJDYFzsPCNBe8twEIrn81Lbi+3rn5e8HHgs7kDwOigOPXiQXyVyK
 HJlR+Dc9ag8l2mI4RJGDruDES2pDumMsaU/0733ltGTELuSNkV/O2j56OFNpvtPc85NQ
 bGzA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797366609; x=1797971409;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dVMBlbhMCa2nOoTrxftmyjBW7uhzWlcrgjb7JjVa/Og=;
 b=HzYdzeFN7VgSBaxSB/gaIZ2RHkDr9vz0bRkELbYySmEY/K8jwVJaOjHa3sY8RItrYP
 pAWLVv7FbqPBNVA85FOaW4FUGaQLg+p4twbx8IZw8EQNwkAWJzBq78pMkSIKL5LJpFdV
 NgHCDAJl4CGX4lN6T/i6DU26oE6ypeQl1v9yszo+7T8oN9pX+lrpvEqMkuclUFMp0GE6
 qidt5T2E4zq1gVVZBJvX9PyTAvQkY2VyXiK7i+ieSJUJmiwE6MvZ4EAY4BCErOYyhAYU
 pbUWphi1bJR3vY8UzJEXbFpSEYr/nFYmqp9ELJXU7xK2pMH8VhKeAJEBvYgWDsMFKBfO
 qgiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797366609; x=1797971409;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=dVMBlbhMCa2nOoTrxftmyjBW7uhzWlcrgjb7JjVa/Og=;
 b=B8EWu6X6cIcdzWz28H05FUNMmPpns+FeM9AkGkGdCkL9OvNrBnrmak7jfDqsZXSvTK
 eOk2RCJuJYvpNNCGPdh9x0vBH7WrN84KjpyRRGUkv4jTOYiQPFnPEVMcsIOfrIAoQinf
 NQV4dawpwNuQOenR3d5h0b15T1iTIeeRnfMOMP9cnEIDN9wTuCOJLDHMFgIiqjQsVRde
 ltwzRwKgGSLHnS764q79kp/VD2fFSZAsIMYQgIAafjbpmbZH8stn+dZWDm9BgvwRX36l
 axgm4KAdV+yNdSJYoCglC7OlFhgMuXL68QmB98x4ZUf+hkhKTbaCabzHJQBTP7i72y1j
 4H3A==
X-Gm-Message-State: AB4q+uHOHouk4RQmnol8tmyRkXBa+8zkzkrKLEHv35jza67nKzIEtr97
 jrySPSjs+ttD6g8D5M9mo6NzNCF8r6wFe6KmGsEXx2w6xgI+YsjzqRTV6FaUU7nMtLq47h9G9iS
 8HzYhGX2Ep5ksUE6ugTOGf40flDljtH7Bi2ArgOtJ
X-Gm-Gg: AZFdTZflz96SxKN6fLzqzCYUWxSj0YxGsvg0yO2S9HYx8lsYGTIfr7ngVpgd9o/OLSN
 tvOpLQEB42STLG6JPe3LTkPdsPaivY7BIDET1BG2sOBJH8Ze/Kz4BAMvdlxotlTshDNdO8Uk1wx
 DxIxjQODPpO67pblnNjTa3lZ/SsxNyA7g/jgCCytx8jaw6whaA+tOeJ9sosWuk47C5fZotLGqhE
 Uq4fp1toMONN/5PI9+fmyyS73KduRBxvVynwhO4TLSeay+ZfmSVZ/O7Gud0xDqnSjjq5oFHQbr3
 mlKa7BPwhccamCqJQ5QXscdjTK57FFm0cUUFEmowHfVD5DJ5bp2fY9LwngA1VeX9yu6UHcLsibO
 u0fuPC+Fqq++N+fMYgGLkkxCrlaPpGPrJpezBXPaowxkVCog/jp3PwwXePMTUajP2fkHHMPaKy5
 N5/7BmOm92nGoY+1r9ylvLlD6jcrkaQaan3OhzgCSHew==
X-Received: by 2002:a05:622a:989:b0:536:3ee4:81cd with SMTP id
 d75a77b69052e-5603d622015mr3407361cf.4.1797366608654; Tue, 15 Dec 2026
 12:30:08 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 12:30:08 -0800
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 15 Dec 2026 11:54:10 -0800
In-Reply-To: <20261215194349.1047045-4-markyacoub@google.com>
References: <20261215194349.1047045-4-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Tue, 15 Dec 2026 12:30:08 -0800
X-Gm-Features: Aa3M54qAGqQmw41iVyYwV6L3p__jdYry0qEiHauXmlYK2QZhzlQh6lGEZCpebAs
Message-ID: <CAF60PtysjTVyfYvj+CqKbYw-UnQv6=W1eUUFXb3UkbX5fbALuQ@mail.gmail.com>
Subject: Re: [PATCH i-g-t v5 3/3] tests/kms_multipipe_modeset: Fit
 simultaneous modes within bandwidth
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

Dropping the pre-fit plane sizing and checking combo validity before
asserting looks good.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
