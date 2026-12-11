Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42C3E606A325
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 19:58:11 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB33C10FB17;
	Fri, 11 Dec 2026 19:58:10 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 387CE10F526;
 Fri, 11 Dec 2026 19:55:34 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_Fi=2ECI=2EBUILD=3A_failure_for_tests/kms=5Fmultipipe=5Fm?=
 =?utf-8?q?odeset=3A_Support_partial_outputs=2C_valid_CRTC_routing=2C_BW_fal?=
 =?utf-8?q?lback=2C_and_cleanup?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 19:55:34 -0000
Message-ID: <179701893422.10982.11610557896429304992@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210231733.1754386-1-markyacoub@google.com>
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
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
Reply-To: igt-dev@lists.freedesktop.org
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: tests/kms_multipipe_modeset: Support partial outputs, valid CRTC routing, BW fallback, and cleanup
URL   : https://patchwork.freedesktop.org/series/181184/
State : failure

== Summary ==

Applying: tests/kms_multipipe_modeset: Clean up CRCs, planes, outputs, and DRM fd
Applying: tests/kms_multipipe_modeset: Support partial outputs and valid CRTC routing
Applying: tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth
Applying: tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth
Patch failed at 0004 tests/kms_multipipe_modeset: Fit simultaneous modes within bandwidth
When you have resolved this problem, run "git am --continue".
If you prefer to skip this patch, run "git am --skip" instead.
To restore the original branch and stop patching, run "git am --abort".


