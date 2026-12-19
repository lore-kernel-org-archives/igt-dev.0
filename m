Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CEF0606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BJDmm2GR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C70E910E797;
	Sat, 19 Dec 2026 13:58:05 +0000 (UTC)
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D15B310E797
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 13:55:21 +0000 (UTC)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5383d650f2dso54864011cf.0
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:55:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797688521; x=1798293321;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=J0ld07asMjKW3mw7oKi1nYQFpqsdtJM5giOxomC+HBQ=;
 b=BJDmm2GRDcXinF1A/709rq6b5XumK8Ds1ocVrpR46rmpIkMoDB8PdmxD2N29ZEcxnV
 EoOx4/WzhFjTI7+rNIalpJi2emjCNFtigM3hXoYHbsWw/gD9Ka6b9MJm4aCkgs4/nOPA
 2qPDHInwE9lprqFOgYUzO2ZJF4nv9kFK78ynUop2DWz2miYQmdxJCRuuhYYJsT4/ASSB
 DGtQloqmCqsnCPJkayAhT/QsErkvHTzxGVcf2Tt2L+7Ju+c2ZqaPObEGhbVKHTekswVn
 wwtuG1aRrKaE52nkmRzZPTlRLa2dAenOSWNPCN1WnkgVuGTEBnqSykIIU+KVVRrruhGK
 YUTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688521; x=1798293321;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J0ld07asMjKW3mw7oKi1nYQFpqsdtJM5giOxomC+HBQ=;
 b=gU83SFMkPPxJQ0QMFBjfVZ3y+hNYmS14/zXtfDx/CDESwZ3IrvGQimFScEm5kRmaj9
 EKjSgSZH2mIWETuHs70SQhhRsbbR6azEuZTztk4MgkPI9rVcxmRTRbuq69F5nZhFOsCZ
 YfYESe/E0XgblQy6sA6pCigLaQkL4++nE1LHa/QUxaDAQZk9lpP55dps0czZg6Vii0UC
 09R5uqzlKYrLUBwcDgA/MPv8pUGAiaSdJHsbvd5R1gegPjBU8vMN3zYKC7EkEvatm1Ss
 zqen1OvGl501RKVD+AHrPYWcK4SEY4luIO0ZPLEWC6vMLHsJScuHbIgEoB/TqlKHUfPF
 8uiA==
X-Gm-Message-State: AB4q+uHsHBv9L55bvjHnqskkHvYrqLPpmOfht0y6epXhAz+NYeMxx9Zz
 dcMTRREGunRVugWXxPcgEY6rmW2WTVY9yB3gbCLlFHsG3WGnm5tZxL0PkI8O0B/M3XOIq7GtxS9
 dhRuKfZvaqdTZpis+LANFfw==
X-Received: from qvbny7.prod.google.com ([2002:a05:6214:3987:b0:91b:f268:c71c])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:5d48:0:b0:55f:9c94:d39a with SMTP id
 d75a77b69052e-5606c4b799emr18574031cf.71.1797688520512; 
 Sat, 19 Dec 2026 05:55:20 -0800 (PST)
Date: Sat, 19 Dec 2026 08:55:19 -0500
In-Reply-To: <CAF60PtwNZ0_H=uTd56JM4pPcz7YVtvj6JBtXPO6VNGPS4x9u4w@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <CAF60PtwNZ0_H=uTd56JM4pPcz7YVtvj6JBtXPO6VNGPS4x9u4w@mail.gmail.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219135519.1667065-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 3/3] tests/unigraf/unigraf_lt: Enable output before
 querying DP link state
From: Mark Yacoub <markyacoub@google.com>
To: bbrotherton@google.com
Cc: igt-dev@lists.freedesktop.org, louis.chauvet@bootlin.com, 
 kory.maincent@bootlin.com, kamil.konieczny@linux.intel.com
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
X-Spam-Status: No, score=-21.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:30 PM Brett Brotherton <bbrotherton@google.com> wrote:
> nit: Since init_output_and_display_pattern() starts with
> igt_modeset_disable_all_outputs(), if the second call later in the
> dynamic subtest fails midway and longjmps out, output_enabled stays
> true even though the output was disabled, so the next rate subtest
> will skip the pre-HPD enable. Setting output_enabled = false before
> that second call and true after it returns would keep the flag
> accurate across failures.
>
> Reviewed-by: Brett Brotherton <bbrotherton@google.com>

Thanks for the review, Brett! Good catch on that edge case. If we clear
output_enabled and re-enable before the next iteration's HPD pulse, a
lower-rate failure can cascade because unigraf_reset() does not pulse
HPD and the driver still holds the lower rate cap until HPD runs. I'll
keep this as-is for now and track post-failure recovery as a follow-up.

Merged all 3 patches to master with your Reviewed-by.
