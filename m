Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D688606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 13:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I3ELo8cf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1946910E2BC;
	Thu, 17 Dec 2026 13:17:18 +0000 (UTC)
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 11C15113056
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 13:16:08 +0000 (UTC)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-921d44e2cebso9091766d6.2
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 05:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797513367; x=1798118167;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=5LN/GMaODNX69h7E2oX0n3lD2i2oJ3PMOQUXnnDokz4=;
 b=I3ELo8cfJ1VGX+OcYwwj5B5dbk/5gbNJOJty8RTYigW/FKC+3lj22xCrmRbhYxRc7T
 Zns5jN1nJb81Rr1xYblIWsQy2U4ftUbF5nmSAOSdorPhaWHF1mh8kP4g4GMQXnxGNw1a
 7u55zRiYPZpTJTy+jEVogg6NjcIB4ZGjhEZO+yGC15AlHGVW77jy0vfqTQHXvhiActjW
 45usjz3XA/jGCDldmGk2KJkadshOkYwjRkrzYV2WVl98MEGtBI8vBhej+XCnKzohXogv
 bhnA2VCIh9hB3xzCHj6F6dEnNhswD5FrOki0FNiId1kxeehD5ZTZxTo3jZVtfDTc0H+C
 9j6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513367; x=1798118167;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5LN/GMaODNX69h7E2oX0n3lD2i2oJ3PMOQUXnnDokz4=;
 b=04mKEf9EsBzV7hzaNoM6rvCQJjCJZeY1QqkfOduuGZDkXA2JU/D7rjDHAJa89FGqIG
 NhBSOrLWbAdrysUauzdHei8rlwdypkEGdX/HvuA/7cQrn9M+PNCPtztGZI/h98kKRve6
 v1yQvqo7dxiE6lt1LDNpj9ztvz//DCNBiW4nd78uPNDVUDSh4qaznDVQFMRcBK4H6ll2
 kz+rt3qeg6cTOXRZPCNR2X+j7FEap1OFaG5tHPX67xLeTJKZnN8XoYjmcxx5l05goPem
 iziX75Dd4DN2+YZFQOGeahRBP02QQgtjCXWNKWL26n425Wo3cryblHB2MeloA4ZX0SZn
 27ZA==
X-Gm-Message-State: AB4q+uEyVunC7ZQc2cy4Zz+Ow8scMMRSiQod0ayDUwsSKs7Ks2TnPaQX
 gEz7H5kC0D1sYxOd2EBf4RjJGMNXqamkfy+hAX2rJM57qscKDa6uWqEm+LGXASooYfL1g63aie7
 QZMOPe5DaVoYVBNPm3kIDn1a4xYZ/FEUdhvSnG0hS97cGc7e2+yWmxFHpSWsvYJC1mNc14iJ7wn
 t+pHgH5fdDxmD4oINBaUtFTaKOWEXRJsxqgiyFxakKFd9dUJJOTOmmz460aEKOqjKQOTk=
X-Received: from qvng1.prod.google.com ([2002:a0c:e741:0:b0:924:2594:432a])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:2f12:b0:923:f861:400d with SMTP id
 6a1803df08f44-9245336f84amr32801726d6.28.1797513366345; 
 Thu, 17 Dec 2026 05:16:06 -0800 (PST)
Date: Thu, 17 Dec 2026 08:16:04 -0500
In-Reply-To: <20261216142758.3713717-1-markyacoub@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216142758.3713717-1-markyacoub@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261217131604.1758790-1-markyacoub@google.com>
Subject: Re: [PATCH i-g-t 0/3] kms_hdr: Fix cross-driver bpc, CRC, and FP16
 format guards
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com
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

Thanks for the reviews, Brett! All three patches are now pushed to master:

- 663c9bc01 lib/igt_kms: Skip unsupported drivers in igt_get_crtc_current_bpc()
- 24e04e5e0 tests/kms_hdr: Call igt_require_pipe_crc() in fixture
- afa9adfdc tests/kms_hdr: Skip unsupported formats in test_hdr()
