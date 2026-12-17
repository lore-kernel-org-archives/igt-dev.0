Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F93F606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 22:04:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=JzLTXxX4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E48C510F0C9;
	Thu, 17 Dec 2026 22:03:59 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0BA7110F09B
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544664;
 bh=8u6Pp3vgXSzSzeVfNBM9C47fQpWfXrcRn55wyq+eXYM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
 b=JzLTXxX4XPp4QpcmW457THvcDJuXVZpMxwZaAXp2iL2B+ixgMNskTdo8qQoL3ZZs4
 wNBN8L+knK1Y3NQqG+qxIuvu8Qg8DPCdQ0EM79JXX9YG8FCYMsxBnoYeVT44+iFE1G
 dgORw64GDwTSmt74W3KhRUXZTlUHTB3+LTNo72tHkdfI+X6OoBIGxH+1t7kYReFPVH
 mzWtVURHR/NDICgTw/nj3wW38Eb5fwCOUJuIimDZG5B8kVjdTvXCSW0NNP7FbiGpT0
 tHXmsgPFr/w+1yFCN+mlcuOJ/J3LpcsVhvdERsOtsnqYVA+qJ21D8wvqvSm78UZj6A
 K5X+vccoSa60g==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 526D517E079B;
 Thu, 17 Dec 2026 22:57:44 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 1/7] tests/kms_writeback: add missing valid characters
 in writeback-pixel-formats subtest
Date: Thu, 17 Dec 2026 16:54:29 -0500
Message-ID: <20261217215722.171879-2-simon.zeni@collabora.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217215722.171879-1-simon.zeni@collabora.com>
References: <20261217215722.171879-1-simon.zeni@collabora.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Zeni <simon.zeni@collabora.com>

The letters 'E' and 'P' were missing, for DRM_FORMAT_Y8 ("GREY") and the DRM_FORMAT_P* family.

Signed-off-by: Simon Zeni <simon.zeni@collabora.com>
---
 tests/kms_writeback.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
index 7c30e8ee3..0717caf48 100644
--- a/tests/kms_writeback.c
+++ b/tests/kms_writeback.c
@@ -607,7 +607,7 @@ int igt_main_args("b:c:f:dl", long_options, help_str, opt_handler, NULL)
 		igt_skip_on(data.dump_check || data.list_modes);
 		formats_blob = igt_get_writeback_formats_blob(output);
 		igt_assert_f(formats_blob, "No writeback pixel formats\n");
-		valid_chars = "01234568 ABCGNRUVXY";
+		valid_chars = "01234568 ABCEGNPRUVXY";
 
 		/*
 		 * We don't have a comprehensive list of formats, so just check
-- 
2.53.0

