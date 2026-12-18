Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87315606A331
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 20:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F5gSurps
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FE5A10F099;
	Fri, 18 Dec 2026 20:30:11 +0000 (UTC)
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com
 [209.85.160.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B090C113A94
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 20:27:59 +0000 (UTC)
Received: by mail-qt1-f170.google.com with SMTP id
 d75a77b69052e-5605ae666fcso46801cf.1
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 12:27:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797625679; cv=none;
 d=google.com; s=arc-20260327;
 b=RJ6EcHJSxJqESxpKc/w5TTN5xDb50sBKVRFMd1Gfp/wS7TPXQnlRkb0iuaT32j1Vw9
 wFFjOHAXUKAs7G88IrkypHQ9SJfFvmfXLRXp4dsoW0E69uVngyf+2lOr14/W0moCdoB2
 a0wJ+NxQmiAmrnHQsAFbMM5VSGYWJzIV8toYP82s+5bPPiHDLDc6Y9SgMiQ/eal5y+Q4
 5rhYb86+98YCqjgM+zMerDFfzFrikis8wl8I3R7eBlOYRYYgP3H6MzKsuofa6jqprsOb
 k3Yfxq2of6O2EiMNnxwLx6Fu6s3TkKQUOVwpqH+FLKisGFHDA+lY3YbVtVcgn75mKMuJ
 Hb9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=s7ETZ+Bd+rX9CLfl9ZhjfLYKiFIqJDZNDsYCZQGueSc=;
 fh=AYJzy7/O5ThbbMamkgqEWHGyirDISW3Ayu+Bo0PExho=;
 b=mvoxvj0o+wtfCaW9hVASlzcQoeJhvBNofytfDYampsVlQSnjtO42Tp4y6Ra7mExX2U
 iEpLWUFthKqfztxyphJWZ9hYowwYLvzXK73Qn10bBDZO0jkiVM2H85138pAGS6FOpeEo
 dyuRccAaNTKDlfuYnoJVTerb2wCulBL+lBFCZC6d4NbEhUhEdcMfZvAGXMZ4JMIXxNcD
 plJFX0dzYjNLOcDg4zVYUsria+4Wlqc6k0aTcGNMonlZNTGFrcGoQRh+XUuI8AoWyUuw
 RVq2GMprvnNuBQUkkN4CGHxcTt1H6T3AJbZTAFLndM95RHvE+6IZzgrxF6422HJsHHsO
 K5kg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797625679; x=1798230479;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s7ETZ+Bd+rX9CLfl9ZhjfLYKiFIqJDZNDsYCZQGueSc=;
 b=F5gSurpsk+MCvQyEE2PDvd8HKgolvUb+O2Z+8H9tRglBgak/VFenekULOkbqoIE+C/
 XN6fni3QZeJ+kF+h39ZRW0HqwlY6c1zjZ2SKx9eYh3RRo/afc8W8i3BDj5NvjSeEcR6W
 5gmy6wFouZOFZIJ/0IbehGrEUKkp1CHZvujs+6BiQXnWd7XajqeruXfZvDxcZRDwxJlT
 aIjXc0hL0DLsL3jMLpl3rzdrRhs06fexe0iX5m2djXY4+rx+zIGN/2xFceR02iz8nG77
 CMZrhlp2SoUJC4osvnPEsgDEZCynIjHAodhafoaqz3bUaYLx+0zyngwQiE1AD7NI7vW5
 cn0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625679; x=1798230479;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=s7ETZ+Bd+rX9CLfl9ZhjfLYKiFIqJDZNDsYCZQGueSc=;
 b=IWY1F7agzqKLIBDA8vEgNVZjBeE943PxIqToaY85BRVho9G4VTME3YL2eVQtgf0fbF
 Ec+7aNPKEVddQeNr1UpPYkiGXb9Y1juISYcAsScCqER+FrdEJmCMO9/33pg/f6w27NVd
 cuxi0IbPH1JHpf+QP183SfzBn5e106n4AElDKP1+naiumoZbBPOQDE8Smv8ve2JH92sh
 jxdh/8semBE8GldcCS9/MLz650ROmZUcR6HgvajGL0Q3igwpPLcIdF2uWVKrQtOOKJjn
 kTSVphHZvlvcqlvQPslsi3j0MHAgdtZvnvon+TNM7zsYYqqEkTGQOwTR6b0USMOhmwJ3
 iaoQ==
X-Gm-Message-State: AB4q+uEkjqvUjNz8sF/7+cpPdLjqxN6O+DjO8nF9CZHpd9gAytJB1JFF
 3GRvYQY0m86WcG/1h75c8htmGlccBOL1WL0HcS0v8FzKOXXkSCjlBo199nik0J7qFE3TUITqzVt
 eBq3YJ1Yzo4TJJJQgSefK75GNX2nqEQ3BzEG863X2
X-Gm-Gg: AZFdTZfe6aNMoLFDy5U+NrfSLuCy32DdrPNs258xK54Q3QlvjZD3jzsEkO63LbWI5zz
 W5z4qpAQ8X2NVrwtp9NC1JEb11yUkM2L5NjYkZKTJSp1slEPOmvIGdTjCF9o9tSCD4lxsXIzGaX
 3AazMzfbaUM/aORzcI+rjvtyXt9oq8ivnvXqTpp9/vEnA6H24DRLFm/IZUcdOHHn8DErnE2AiRM
 vIYZUqekcxuUsdkuRjkESIgzrqZ0o3tFQRKLN2BqPOq62xnogCSashbSNJxz24wjfgvd/NVN2sB
 VPkjvET7IRClHJs9boRZQNxrTE/160Hc+6yYw4GSIoss3bYv8CMzV6eOQ+s17mDtI/R0Hc4eVSJ
 FHT2HysPIFABF4RgiCym1bk3nfNfDVdVIR70WMEQZYd5lcn6b5K5avzMtsZRDMUf5MlJVA3k5ij
 NOT9zntHbMA4PhRF+7TSHGHR8G34LydYaKryqbKvw+idHLr7Kp35r60F/an+CvYIAl
X-Received: by 2002:ac8:610b:0:b0:55e:36ff:e0bb with SMTP id
 d75a77b69052e-5606836222cmr1418171cf.27.1797625677759; Fri, 18 Dec 2026
 12:27:57 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 22:27:56 +0200
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 19:18:27 +0200
In-Reply-To: <20261218164323.1371258-3-markyacoub@google.com>
References: <20261218164323.1371258-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Brett Brotherton <bbrotherton@google.com>
Date: Fri, 18 Dec 2026 22:27:56 +0200
X-Gm-Features: Aa3M54pbQVXtqp83luld9I41gmrrEbF29JA5sl5pLDCtwgcBYIToc_SNYq34Im4
Message-ID: <CAF60PtytX-8mfAnhxXfxUVx5p4Qit5ujY3=i-Q1D-XXNs0iVzw@mail.gmail.com>
Subject: Re: [PATCH i-g-t 2/5] tests/intel/kms_joiner_helper: Support
 non-Intel pipe assignment
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, Kunal Joshi <kunal1.joshi@intel.com>, 
 Karthik B S <karthik.b.s@intel.com>, Swati Sharma <swati2.sharma@intel.com>, 
 Jani Nikula <jani.nikula@intel.com>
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
> +		idx = num_outputs - 1;
> +		for (start = 0; start < n_pipes; start++) {
> +			if (owner[start] < 0)
> +				continue;
> +
> +			out = outputs[owner[start]];
> +			igt_info("Assigning pipe %s to output %s\n",
> +				 kmstest_pipe_name(start), out->name);
> +			igt_output_set_crtc(out, igt_crtc_for_pipe(out->display, start));
> +			if (!igt_output_is_connected(out))
> +				goto fail;
> +			*used_pipes_mask |= BIT(start);
> +		}
> +		return true;

Checked this against lib/igt_kms.c: igt_assign_crtcs_for_outputs()
walks all connected outputs and cannot assign a caller-specified
subset or honor used_pipes_mask/valid_pipes_mask, so a local subset
matcher here makes sense. The fail: unwind also safely clears
pending_crtc, CRTC_MODE_ID, CRTC_ACTIVE, and used_pipes_mask even when
an MST output disconnects during igt_output_set_crtc().

nit: On the non-Intel fail path, setting idx = num_outputs - 1 causes
fail: to call igt_output_set_crtc(outputs[i], NULL) even for outputs
in outputs[] that were not bound yet (which triggers an extra
igt_output_refresh() on them). Harmless after igt_display_reset() in
kms_mst, though unwinding only the already-bound slots would avoid
touching unbound outputs.

Reviewed-by: Brett Brotherton <bbrotherton@google.com>
