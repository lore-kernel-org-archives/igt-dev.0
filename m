Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A211C606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 19:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TbNPQk7V
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 583E510E80F;
	Tue,  8 Dec 2026 19:18:03 +0000 (UTC)
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5118910EA67
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 19:16:49 +0000 (UTC)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d3e7ba879so2217751cf.2
 for <igt-dev@lists.freedesktop.org>; Tue, 08 Dec 2026 11:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796757408; x=1797362208;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=VnzOc6iIQL+9MM4HmryEefuyb9uG4FzfGWEoAnwB970=;
 b=TbNPQk7VtPwxJlSi6NLP39DrHpu0SoqQeQPfrQt/5kClsov/JoZb5xF0UdZ4sb0S7L
 DATql2dDFDXwn6T5rfUr1bgvdi2vLNKhTc68RLJZywrJ2+85SVBMpPNae/2GKyF/SbL/
 tvcuE/nI39n77RSv70jWdAeYN5zA3qTXjlNSoDTPzyb6sWF5Oe3SHT+Uoc4Zk3TfC5FV
 IFY6VHatPMPGSdztWkLPQGP3U+qmTOKsO2tr95fCHtswwNdLBIAxfiLy4AmSrl+P7aAe
 aSiAT8KdBLeZGm+icCj6ZYdse5Yopp/KCpqO2w7TcxVtrJ82kqyiv+aLFhjJJYESzc88
 3A3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796757408; x=1797362208;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VnzOc6iIQL+9MM4HmryEefuyb9uG4FzfGWEoAnwB970=;
 b=C9VLvB60+4e14dtux0ahC9ytWIt+mkOrS3s3A/knuRWueUKGtRwghFAggJ4EDiqTMZ
 sLA6GT39HGz7Kd10wbk9TJtJ/QzmX4oPI5bb0m7wVp2VCcb5Zgyh5P4SEn5cX9DHpLNE
 xVFXK0hUIFLHKTx7jR03f/QtxHWpyqvciO8IZCBB0a7VxglwAqck8RehsyxYY+9fJcJs
 uXKK9t0hdWTh9hwQ+elfQFIUzsfnqMTsNkI4IbPOKRCtBg+sylBzSLS9+HKRLdhcNA0q
 FGpcqiBlgAgUnZNc8MN6LEavsrDlYGhhtHr4mMZscGFb+13tSKDSCtoFyqfnWcR5XF6L
 SsnA==
X-Forwarded-Encrypted: i=1;
 AL+hErH/1dfHqkLZxjhG+JRS+II4zeVhUMd6A/if/4KHi0OMAnONaWTHMSLMT8/RYROL85L60jbzD9Ab@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/V44SEWTkg8alWHp94ow3IynFk3U5wSyPFa+5jLrmA3Qv1ioha
 /wKthD6PdY8W6mlLc+ILbmAojuogGPKyLYjdXtgVmX9J2Vgmn0tdKFXGmbOXPi/VNJI6DdphQTF
 t3/rTp+K1ZtDgMw==
X-Received: from qtxl20.prod.google.com ([2002:a05:622a:514:b0:536:29e6:695a])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:622a:2609:b0:536:9743:791d with SMTP id
 d75a77b69052e-55e7da7728amr476641cf.44.1796757407674; 
 Tue, 08 Dec 2026 11:16:47 -0800 (PST)
Date: Tue,  8 Dec 2026 14:16:45 -0500
In-Reply-To: <20261203232516.819283-1-contact@emersion.fr>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261203232516.819283-1-contact@emersion.fr>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208191645.3907612-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v4 1/2] lib/igt_hdr: switch to libdisplay-info for
 EDID parsing
From: Gil Dekel <gildekel@google.com>
To: Simon Ser <contact@emersion.fr>, igt-dev@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>, Swati Sharma <swati2.sharma@intel.com>,
 Karthik B S <karthik.b.s@intel.com>, Mark Yacoub <markyacoub@google.com>, 
 Kamil Konieczny <kamil.konieczny@linux.intel.com>,
 Ryszard Knop <ryszard.knop@intel.com>, I915-ci-infra@lists.freedesktop.org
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

Hi Kamil, Ryszard, all,

Friendly ping on v4, which still LGTM. I also tested 1/2 against
libdisplay-info v0.4.0 with kms_hdr on a DisplayID 2.0 nested-CTA HDR
eDP panel alongside CTA-861 external displays (invalid-metadata-sizes
flipped from SKIP to PASS on eDP-1, and invalid-hdr now properly skips
it as HDR).

Tested-by: Gil Dekel <gildekel@google.com>

Patchwork still shows no CI checks for this series:
https://patchwork.freedesktop.org/series/180480/

One build note from local Fedora container testing: neither
Dockerfile.build-fedora (Fedora 44 ships 0.3.0 < 0.4.0) nor
Dockerfile.build-debian-* (bookworm lacks libdisplay-info-dev in default
repos) installs git, so meson's [wrap-git] fallback fails with:
"Git program not found, cannot download libdisplay-info.wrap via git."
Switching to [wrap-file] or adding git to the containers should avoid
that.

Could someone review 2/2 and check why CI has not triggered?

Thanks,
Gil
