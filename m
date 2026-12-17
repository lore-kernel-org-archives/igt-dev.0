Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A6A2606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 21:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=o63cj1uC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33DD310F0CE;
	Thu, 17 Dec 2026 21:58:55 +0000 (UTC)
Received: from bali.collaboradmins.com (bali.collaboradmins.com
 [148.251.105.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57C7B10EA81
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 21:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
 s=mail; t=1797544664;
 bh=ToATrVtY1D8fMv75xM2h770zTc7O/wuMGO27E10mzi0=;
 h=From:To:Cc:Subject:Date:From;
 b=o63cj1uCV8dQlCXEvCyUFbTue+YUJC3YWv+ugnDuNyMRfVX6SF+rIDRKuRGJbVXRL
 Db1bUHNyWPssaULL2iVQt9S0H3HO5nFyMZv+nqEWOKMStVBkUL0ZWom3qJe7iNaSha
 awo9VNr3h0CUAnFKFjmrBRHRu91UsC6vCmcDixx9ySbtDywQVdP2VA5eFFyJ6pSnNl
 RzmbNlPNxeDMdtV0OKm7gtO69Qzp8EOtAXtTqNOi+e+GRvHkGDgJSAzXTaBTH/8X5U
 LWljrjTbMavrzzXTm2d+zhiHLUomFcFQENX9esUhUHkRIy038qxnrIn7IEyffu3xij
 fxHlcIV35Fr6g==
Received: from vileplume (unknown [100.64.0.123])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested) (Authenticated sender: simonz)
 by bali.collaboradmins.com (Postfix) with ESMTPSA id 89B9A17E0778;
 Thu, 17 Dec 2026 22:57:43 +0100 (CET)
From: simon.zeni@collabora.com
To: igt-dev@lists.freedesktop.org
Cc: Simon Zeni <simon.zeni@collabora.com>
Subject: [PATCH i-g-t 0/7] Add YUV format support to tests/kms_writeback
Date: Thu, 17 Dec 2026 16:54:28 -0500
Message-ID: <20261217215722.171879-1-simon.zeni@collabora.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Simon Zeni <simon.zeni@collabora.com>

This patch series adds support for YUV formats and other RGB formats in the kms_writeback tests,
as well as some cleanup to remove the code previously used for the XRGB8888 and XRGB2101010
formats only.

The test cases are now executed for each format, and with each encoding and range for YUV formats
only. The `--writeback-format` argument can be used to run a single format only, if supported.

In the `writeback-check-output` test case, the cairo context is used to paint the framebuffer
rather than a pixel value. Framebuffers that are neither in XRGB8888 nor XRGB2101010 are converted
to XRGB8888 through a temporary bufffer to compute its CRC hash.

I have tested these commits with the VKMS driver and the this [1] patchset which introduces the DRM
properties WRITEBACK_COLOR_ENCODING and WRITEBACK_COLOR_RANGE and support for YUV formats for the
writeback connector.

[1]: https://lore.kernel.org/dri-devel/20250813170542.331206-1-robert.mader@collabora.com/

Simon Zeni (7):
  tests/kms_writeback: add missing valid characters in
    writeback-pixel-formats subtest
  tests/kms_writeback: use cairo in writeback_sequence colour handling
  tests/kms_writeback: remove unused fourcc_color argument from
    writeback_sequence function
  lib/igt_kms: add support for writeback color encoding and range on DRM
    connector
  lib/igt_fb: use a temporary framebuffer for other formats in
    igt_fb_get_fnv1a_crc
  tests/kms_writeback: run tests on all available formats
  tests/kms_writeback: cleanup duplicated XRGB2101010 test cases

 lib/igt_fb.c          |  45 ++++--
 lib/igt_kms.c         |  13 +-
 lib/igt_kms.h         |   2 +
 tests/kms_writeback.c | 354 ++++++++++++++++++++++++------------------
 4 files changed, 247 insertions(+), 167 deletions(-)

-- 
2.53.0

