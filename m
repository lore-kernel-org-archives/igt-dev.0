Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B10DC606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kW3MDNNB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 682B110EAAB;
	Sat, 12 Dec 2026 00:14:50 +0000 (UTC)
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15B2D10E96B
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:10:58 +0000 (UTC)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-9495a1f5e47so260355185a.1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034257; x=1797639057;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=d8hKVOAfMkC0ApE6KOjw0kKhrTRRGwVTaM20IIyEfiQ=;
 b=kW3MDNNBtlDX+zp4LCvfxS68/ulQhXSzQGBOemJhECzE4YmhxqZCXJIfxKqYDuddRg
 gT+DOtN7wwycPR5E8rQmsHdsbo0qjt+bv66M/0lwl0XDGZIHRzI/PS1zV2lXJXvDef8R
 I0Z5Fy88yZ1Y/DNsTajrnOzjnJrzsjb5kOoDobHAQEauiqcwxzVoJ+4Fxls9l4Dk4mUN
 eNl0cyYJk6OPEtD1VlAM9Dq3wx/QCueR1ZkYLil2uG/+i0EPjiAb522KjFyGEMhl9kiI
 RF8sowcar477iP2s56RPyhoug0Eq5P9WQqwc81as3ncnTr5U26tOu8hPfQROOSDmaoIe
 LPPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034257; x=1797639057;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d8hKVOAfMkC0ApE6KOjw0kKhrTRRGwVTaM20IIyEfiQ=;
 b=HgPiUGNKVFfi/rvcMRe5TW14ZVKD4H9q7QO25wdmZc6qCAkFNRYjlO/hPKre6cBAPT
 cCb4cbCZI/dXmbKRtbN2PFIqaX90giaM/YepZQUlAzjiSTzGDNlzKazvUNbRaZOpbu9e
 mZZRIikhwr7/r/2oTJjBZS0LULRR1sU8nWOKIOpyBhvMJvLwsV5lCcu3cu3XuiNQP53V
 Czi+lc8U8D09vuRedkSI3nTrt7XGhmZp6jVSAy9RZQU1lSAUwhKVAN0KPgHEFeFhK7+K
 iwPRkmzYhByV2SIu+BpBxNAN/6q/ld3uYu2aoOJKf4B1Egfhks8FTBB8x0Xyy4CBLmOD
 CoXg==
X-Gm-Message-State: APuU4Z9i4jPNepTFGvuvC31z+wh3fWSRYct4PvzjGvzz1HWL3+M4LtXo
 SPDlhQQpVY89HYnB1lYQZypGWgId8uQ0trqHuRkxp/2gSUYhBw7DAIe8vMBODxJjEkDf1Uq8eXL
 tVKiaOtmD26TatA==
X-Received: from qkpv20.prod.google.com ([2002:a05:620a:4414:b0:946:346:7fb7])
 (user=gildekel job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:410d:b0:93f:334e:df21 with SMTP id
 af79cd13be357-94ae6edaf36mr742419885a.62.1797034256879; 
 Fri, 11 Dec 2026 16:10:56 -0800 (PST)
Date: Fri, 11 Dec 2026 19:10:55 -0500
In-Reply-To: <20261211191918.2569150-3-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211191918.2569150-1-markyacoub@google.com>
 <20261211191918.2569150-3-markyacoub@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212001055.1298687-1-gildekel@google.com>
Subject: Re: [PATCH i-g-t v5 2/3] tests/kms_plane_multiple: Fix FB leaks,
 seed, and latent 2-display bugs
From: Gil Dekel <gildekel@google.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org, ville.syrjala@linux.intel.com, 
 jani.nikula@intel.com, swati2.sharma@intel.com, karthik.b.s@intel.com, 
 kamil.konieczny@linux.intel.com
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
X-Spam-Status: No, score=-21.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v5 ref_fb cleanup delta looks good.

Reviewed-by: Gil Dekel <gildekel@google.com>

Assisted-by: Gemini, Claude
