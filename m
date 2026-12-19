Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0BE0606A32F
	for <igt-dev@archiver.kernel.org>; Sat, 19 Dec 2026 13:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TkfDeqJC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 56E3910E16F;
	Sat, 19 Dec 2026 13:53:58 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E84E210E16F
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 13:52:45 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93f2005ce21so553285885a.3
 for <igt-dev@lists.freedesktop.org>; Sat, 19 Dec 2026 05:52:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797688365; x=1798293165;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DZ9mHFcVtZOqhXqbC4c5S+hVo7jOvanl9swkBZhWB9o=;
 b=TkfDeqJCT8psZbGRfAATfD5iw0WdYVTuPNdtlhmSU6WKmZg6tnuWWfXRjLrdteUcZx
 7ARwvFxNYwoFG1/9DtlJSz9hwmMw/409evK4gztvJRovZkwOJ2QXg8JJ1yRUoaXSdbi6
 oleNwtR/QZYFH6DyMEBDXJk+4Eoqe93nURnNWLQ2E/VFpD+e74UmisRAjdM+1DPJ+iN0
 JHO/iX8OSXMvMuHxfuu/5J3ZscZ1xcKOmEtZOyp3SVpsAXGneNoIEoCF/JIAPzjbfAJp
 hp3U5jVAOls0F/4sUpLU/tOxsCKjRm6KZ1M8n9BVsDF/CVu1hkx0M7yzxqlBl9aDecgk
 DLbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797688365; x=1798293165;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DZ9mHFcVtZOqhXqbC4c5S+hVo7jOvanl9swkBZhWB9o=;
 b=emc5/uHorEtLNRyfjB3l79eMPKOFwY1MvBvlt7mRzXoh3tWXqiTQZvoi/lovtNv2kn
 9gaIRUT5mkexkv/qfclx5JU1V6YrrbLeu8VskqvGdQ+5q0z07o/4Fxuq+yyLjmYpWd3Z
 zlQkNq6BgkJSTLoNtgxhdaMD2eTw4SnHVNNzphInnUkszLY9JCmv/f1eWG0Be+od/AP3
 m2UqualctTcNpy+jBe5bOD3Bj+zkwBbvrTpLJZ21xIwLNiaG72w3cIs+nc+/yohlr+/L
 FIzqUdklNqaL4hhS+fOqOD4cqsjNM5lTb5w7/rC/x61KNgd1sfcikrGYs/goQKbHoW08
 DMfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjRs+bfvSC3l+uI1/0A4wK6NyTqATU9MooFJpozWwl4fb2zT9aZxl3C40aRwfj5Z56T8fioTlO@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG57QZcwzIhyz36JwTPxFGHiuq1+4K/5avwKa90Dso33jgSSwoy
 lY6nJycv2cgmMfQZTHiEWtHlZYoYIRQyKGuib9fegSWpJTK5pknsEDZe0GpXXlD/5Z5l4KqCFbE
 FBsUnaRhcFwcpvgqE749OJQ==
X-Received: from qkms8.prod.google.com ([2002:a05:620a:308:b0:94c:a6cd:f7c4])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:4449:b0:952:6667:bbbd with SMTP id
 af79cd13be357-9526667bceemr127386885a.32.1797688364587; 
 Sat, 19 Dec 2026 05:52:44 -0800 (PST)
Date: Sat, 19 Dec 2026 08:52:44 -0500
In-Reply-To: <20260731-b4-unigraf-hdcp-v1-1-495df88ebbbd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20260731-b4-unigraf-hdcp-v1-0-495df88ebbbd@google.com>
 <20260731-b4-unigraf-hdcp-v1-1-495df88ebbbd@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219135244.1625056-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 1/4] tests/kms_content_protection: Avoid using
 internal pointers
From: Mark Yacoub <markyacoub@google.com>
To: louis.chauvet@bootlin.com, igt-dev@lists.freedesktop.org
Cc: Mark Yacoub <markyacoub@google.com>, thomas.petazzoni@bootlin.com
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

Hi Louis,

On Fri, Jul 31, 2026 at 08:21:54PM +0200, Louis Chauvet wrote:
> output->name is an internal pointer. Replace usage of this pointer by the
> existing igt_output_name helper.
> 
> Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>

Thanks for cleaning this up. Four `->name` uses in the MST helpers were
missed:

- `test_cp_lic_on_mst()` still reads `mst_outputs[first_output]->name` and
  `mst_outputs[count]->name`.
- `test_content_protection_mst()` still reads `hdcp_mst_output[0]->name` and
  `hdcp_mst_output[i]->name`.

Could you convert those four too so the whole file uses `igt_output_name()`?
With those updated:

Reviewed-by: Mark Yacoub <markyacoub@google.com>
