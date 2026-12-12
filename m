Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 614E9606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FvYmDxEu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A499010EAD6;
	Sat, 12 Dec 2026 00:31:48 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96DE410E5B1
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:21:41 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921df40991cso17523006d6.3
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034900; x=1797639700;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6aijSwMsMOWEb3jjlnN0eBsIZrZWbU5wzhZlO4Hf1OI=;
 b=FvYmDxEuOzacrtFsyzWzfRXC5SVcVv+194cM86oVW/3vox9eONatPuDztfQKcfeaAs
 pt+E+7prceAQRFcRbCxCsB/w15NLe1reHtxEa2JhTnNJXx46BlZaDyQMu5yg90dV5sgm
 Yvi3aCLkBrJYnZaYqF3uNDN8WcwnyOvjvsdbXg/iiXMXa0uioIlAdWfmm0t2g9gktkok
 bAfbA2hZwuw3feLY7cdpeKeimd+YUtsIx0wBnGaW90DBeV2lC/M1e1G5HGjuFSeouf9S
 M8BRs0szDLFL36VCEc+SAYlq4rVTvUdE8I/ssCalyEvyV/3mfzniJ8QEbG2GRxPFnMs1
 90+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034900; x=1797639700;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6aijSwMsMOWEb3jjlnN0eBsIZrZWbU5wzhZlO4Hf1OI=;
 b=oz3fIO3LSnhXfzfXH3O/f+H0onpxDDvzZlpsROaQSoQX6GuPItHQKqOlckdxKOp8Qz
 FAPJ6sD1L7LE8ceCsOKdTXDDTperTsO+Tw0aciu5IcggYmmt8f++77ORHoUe/982XlWQ
 IHS/bCsN0P19lae0QD0fsRDBiOEMZ+u8XlBYXkqSOWm91zAlfx9rRZmj80Zl6TuhGv+E
 9KJMWIq3QN0qMabZmJThb5LxTe5a+myIIi9SQygurx+BgxGrBNg1X07GCh5XLMul01Gp
 0Le97KWtD963Mzn6iQUvjTFuTMuLQQGjbm+tJrDgdsTPcmXBzcP2Ln1jbYbgxNBDNmGb
 zgPg==
X-Gm-Message-State: AB4q+uERx95WNqSYFlJ7Ur37O8NndxDIsnBM+hbqpdYYdJqkF0xNEKSG
 JihCrKGjm9zqEYYP5bXylMHWfTpDDyLCr2x6D8gwIMOt1rSsX1ZR/TAd1+XDKedLZiRZkKFDGta
 0wRJtylr78JxP3986Rc4DBA==
X-Received: from qvbmk4.prod.google.com ([2002:a05:6214:5804:b0:921:be9:196d])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:3218:b0:91f:26c:80a9 with SMTP id
 6a1803df08f44-923e57272e9mr65589586d6.23.1797034900485; 
 Fri, 11 Dec 2026 16:21:40 -0800 (PST)
Date: Fri, 11 Dec 2026 19:21:40 -0500
In-Reply-To: <20261212001054.1298385-1-gildekel@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212001054.1298385-1-gildekel@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212002140.4124116-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t v2 1/2] tests/kms_plane_lowres: Guard
 intel_display_ver() behind is_intel_device()
From: Mark Yacoub <markyacoub@google.com>
To: Gil Dekel <gildekel@google.com>
Cc: igt-dev@lists.freedesktop.org, 
 Juha-Pekka Heikkila <juhapekka.heikkila@gmail.com>,
 Karthik B S <karthik.b.s@intel.com>, 
 Swati Sharma <swati2.sharma@intel.com>,
 Kamil Konieczny <kamil.konieczny@linux.intel.com>, 
 Mark Yacoub <markyacoub@google.com>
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gil,

Thanks for the Reviewed-by. Good catch on YUV-only overlays; I will
keep that in mind for a follow-up patch.

Waiting for the Intel CI Full runs on rev 2 to finish before pushing.

Thanks,
Mark
