Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47757606A33E
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 15:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=n0Lvi7vv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 00C2410FB63;
	Tue,  8 Dec 2026 15:19:31 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B1F4A10FB5B
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=Ci2IiFJHH2jDWssiCuWymZ7kaT/3rKH24OnonvTJZX0=;
 t=1796743106; x=2112103106; b=n0Lvi7vvlNtFd7CcGOyeIBplZK1Vu7RoTBRiKOU5Hwo1u5j
 xxQdEr+t0L24mGBEOHgtdbwHEgtLFhp/MnX/TczgWrS9yl57Ayea3/MgJezYA7zULkPerFkdYP29s
 mIQdHXVkpUdVJxMLJto2Sw4Dy9xHGZ2C+8q8IXmuP7jT0s96+LPonApTpH6Ioa8VG7tTwQgrpae1F
 ZmRZYh0maZruX9CKzV+zXMw/6panBWuIoyF1XTGNcO6AJIIZFj+KbkH/GWD78WeDcFpIzazC5mXO/
 Hu/E1gc/WYZvHXAkVigI9nJTfHQ/cjlGUXpRv5USYahWDiS7tX144ZcSUCU4/N4g==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xawxV-00000003WuB-0DZ9; Tue, 08 Dec 2026 16:18:25 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: igt-dev@lists.freedesktop.org
Cc: David Francis <David.Francis@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH i-g-t v2 0/9] amdgpu CRIU igts
Date: Tue,  8 Dec 2026 15:18:09 +0000
Message-ID: <20261208151818.40598-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

v2:
 * Review feedback per individual change logs.
 * New test for context renaming.
 * Dropped patches which got merged in the meantime.

Patches 1 to 3 - Coverage for UAPI I add in the amdgpu CRIU series:
  https://lore.kernel.org/amd-gfx/20261208150920.40443-1-tvrtko.ursulin@igalia.com/T/#m2a81a1334c9e6a07f476e1dcff515c23b880c6e5

Patches 4-9 - This is my manual test I use to test the render node CRIU
end-to-end. Basically subtests are test scenarios which set up things and then
wait for me to trigger the dump. Then you restore and the test finishes.

Tvrtko Ursulin (9):
  tests/amd/gem_list_handles: Test the userptr flag
  tests/amd/gem_list_contexts: Add basic test for
    DRM_IOCTL_AMDGPU_GEM_LIST_CONTEXTS
  tests/amd/amd_ctx_rename: Add test for context renaming
  tests/amd/criu: Add some basic test cases
  tests/amd/criu: Test with more than one buffer
  tests/amd/criu: Add userptr tests
  tests/amd/criu: Add context handling tests
  tests/amd/criu: Add a busy client test
  tests/amd/criu: Add buffer object content verification tests

 tests/amdgpu/amd_criu.c          | 394 ++++++++++++++++++++++++++++++
 tests/amdgpu/amd_ctx_rename.c    | 395 +++++++++++++++++++++++++++++++
 tests/amdgpu/amd_list_contexts.c | 233 ++++++++++++++++++
 tests/amdgpu/amd_list_handles.c  |  59 ++++-
 tests/amdgpu/meson.build         |   3 +
 5 files changed, 1072 insertions(+), 12 deletions(-)
 create mode 100644 tests/amdgpu/amd_criu.c
 create mode 100644 tests/amdgpu/amd_ctx_rename.c
 create mode 100644 tests/amdgpu/amd_list_contexts.c

-- 
2.56.0

