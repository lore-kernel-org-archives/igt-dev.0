Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F37606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 19:44:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c0tESupB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A1E410E185;
	Tue, 15 Dec 2026 19:44:08 +0000 (UTC)
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CBF3310E03B
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:42:17 +0000 (UTC)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921e1950a0dso20229086d6.2
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 11:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797363737; x=1797968537;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L6uRiVYftAF5ffSuR2CpbLbPIERq2G7hmwhuGGBxM0A=;
 b=c0tESupBzQTto19uSCawL8ph8rreZesZSHX15qYo5yNZEoof/Z7pp1XjHihsWTKbjQ
 cEI44Fhv+7e9BALHsw6CmhR3EcsoCe7qFa8R1fIixanxjB0IcSvUicpN+6ZGMB8fgSDH
 1Vdf2+ORd7xcYQ11vUXBqZ1aLc3VvygMZ+s07dm8c8mmW2lSpwJYqMG5pbfIqHrqzp1k
 PrxV376F0/wzxUYZk+/9c0HTDT6THGEhqaSalq7CZNdglHXtlvdB3rJBLShoIZ9Ng9/7
 cxc0WE2O6NzOg1e4SX55iu35K0i9B0ouIH5iz4DpB9kWICP4jSHpsH8kbOq775FQBP3l
 YVDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797363737; x=1797968537;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L6uRiVYftAF5ffSuR2CpbLbPIERq2G7hmwhuGGBxM0A=;
 b=0Et2983Sl5ytQzDJ6TBPjNbW2JG9B31SxenwHOU7ECtMWWUxPlF3yTe+m6pe/BOjz9
 efciJj5dUjKTAz07YEmpEdZii+ODVDI0TVwJvsDpBGRNWA9c08KwGG0+fhmuuUPvFm2O
 SH11z212qv2Rm6+W2gVUwJJ7ehkPmXTWeHEz8fyor6rYPNzFwfzUVx8BVn6B4z2Ddxyy
 iCHCckzUZHG1UOazMJjPZ+OBkibhBzpP0N4DAO0ftSzJYYsmUmU1vKrtTy1pyExOLNe+
 /jWsEBL4FbKGEh0pr7iqLNOrNcQofGH5e9sYEhxYzCNTGyvhA5XkAv++Tl+2oxrOpLfp
 M28w==
X-Gm-Message-State: AB4q+uGn3v4N5WA+zDc2MLhS8B6FUOO1r8DbcMmfxtYlCmiuHV/15HmA
 Wh784UD6gk7c6nGZ0S6hhNFyn7vH8NzVRWUNpvaXHrAKVdKKNhtJmvweEqsQy9BcvhjhzBlvc1h
 ds8+sMnsuQcuYKkyerz97Tg==
X-Received: from qvar24-n2.prod.google.com
 ([2002:a0c:f158:0:20b0:921:dd77:66a4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:250a:b0:921:33c7:9c36 with SMTP id
 6a1803df08f44-924358f733fmr4953596d6.39.1797363736374; 
 Tue, 15 Dec 2026 11:42:16 -0800 (PST)
Date: Tue, 15 Dec 2026 14:42:15 -0500
In-Reply-To: <CAF60PtxwSWc3M+H9ChbWF8-USt=aks_rDfQNBOkUaefvRGPNJw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtxwSWc3M+H9ChbWF8-USt=aks_rDfQNBOkUaefvRGPNJw@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215194215.1037283-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v4 2/4] lib/igt_kms: Add
 igt_assign_crtcs_for_outputs() helper
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
Cc: igt-dev@lists.freedesktop.org, gildekel@google.com, karthik.b.s@intel.com, 
 ville.syrjala@linux.intel.com, jani.nikula@intel.com, 
 juhapekka.heikkila@gmail.com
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
X-Spam-Status: No, score=-16.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brett,

Thanks for the review. Applied both nits in v5:

- Added _Static_assert(IGT_MAX_PIPES <= 32, ...) in
  match_output_to_crtc() (matching lib/igt_kms.c's existing
  _Static_assert style).
- Added !display->n_crtcs to the early return check in
  igt_assign_crtcs_for_outputs().
- Carried your Reviewed-by on v5 patch 1/3 (v4 patch 1/4 is now merged).

Thanks,
Mark
