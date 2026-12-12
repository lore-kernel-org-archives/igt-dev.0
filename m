Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF88606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 00:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RhNDjFEA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DAEEC10E469;
	Sat, 12 Dec 2026 00:27:49 +0000 (UTC)
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9EA7810EF87
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 00:20:45 +0000 (UTC)
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-9210bbc04abso25785906d6.2
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 16:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797034845; x=1797639645;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h6aF1riHy6Gl6uxX5RtHR/sMOUavmaPlw3oGM/oNxwE=;
 b=RhNDjFEAkkorLgeOJ6OMjVZSMmVuECO1kCRCY8mpur3UdoxdEhnXd9aO/xBE8AOUNL
 MjmdVBAzzcoyIgR0SBn5yChUfHDseuLpAQylzd1z8C/8G925HaLpeYzoDA+BWmQHtFce
 fYXKKp72Qh9U3Uk3gdy09zVL3MIVphChZQ+fhbjjXwPBr1tJf2f7vDXi48ckiNnjuOJ4
 GNbRLO8918q6cGSA7il7t8ZD7V59xtnyzEG8H+aZblfuj2oWAsmFcWWfdNWr6JBILX93
 TTOgAIsrOJf5KWsEPqrJ7+PJIGg3iU1IS7Qep0B+vCbLkk3yyKLTRKol4r5h4nFc7WNs
 m7sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797034845; x=1797639645;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=h6aF1riHy6Gl6uxX5RtHR/sMOUavmaPlw3oGM/oNxwE=;
 b=bY3WhPtwpGrhUzj7hecgwkZkHxNwBFLjLi1VFMJZGtv9lfZClF0DsdCYB8/Ae2hUmM
 jaBIxgr5eq0Gwmog67vL6lajA+EnANEJeUI7TUvNIrz0Caek/ienBTpH4Uj6M+Tydy9x
 U5a+CRxDA7i+XrJbvAv4qRtdMRT0ZOOcXGN9QNQ09IcvAMz5JW2o/yucE+6JKIV90ggt
 2eoCDtLgeabcoQ/+8AvUmcGNHLIdbo+e9b6UK31dsIwJpZWANZ539ymEB7gXxQe4sOZb
 M2SWWis4a+43ATAwtXy3n2igtkq9EwikPf+QYh2by/9QKPoH/YqZvtsRvROZFQz26gSO
 tULw==
X-Gm-Message-State: AB4q+uGRgdwiykvQIltPNzq4LwceaLmlIKT1diXCFOHUOaR7EhdwBedl
 sM6pLaepZC2mitR2Vu2sw8cgU/tMKDhO50bFxrIva+2F3S9ERgCmSE3ZZeGqrm5PqkT8rJ3I2vw
 PHK2Amctg1ptuP6dJTmWOSw/N+9ACkebs3Zdn3WDWVArvVJIE5ZBxwpfQT8MgHDiClbInyttMfD
 Tji0sJWJPRmT9dYZIfqcciKpLX16aC4lkboCMmiYZCcnVn1EMAn6vROMpdgiMGLTOwiNM=
X-Received: from qvbek19.prod.google.com ([2002:ad4:5993:0:b0:920:f726:dc37])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6214:20e3:b0:923:bd44:dd6e with SMTP id
 6a1803df08f44-923f5d17ef2mr6796906d6.4.1797034844310; 
 Fri, 11 Dec 2026 16:20:44 -0800 (PST)
Date: Fri, 11 Dec 2026 19:20:41 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261212002043.4118429-1-markyacoub@google.com>
Subject: [PATCH i-g-t v4 0/2] tests/kms_rotation_crc: Unblock non-Intel
 drivers and drop unused format loop
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: gildekel@google.com, ville.syrjala@linux.intel.com, 
 juhapekka.heikkila@gmail.com, swati2.sharma@intel.com, 
 kamil.konieczny@linux.intel.com, Mark Yacoub <markyacoub@google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes two issues in kms_rotation_crc:

1. Scope Intel-only requirements properly: stop forcing
   I915_FORMAT_MOD_Y_TILED for 90/270 rotation on non-Intel drivers,
   move igt_require_intel() out of the top-level igt_fixture() in the
   reflect-x loop so it stops skipping rotation-with-cursor-movement on
   non-Intel drivers (and hoist its cursor size capability skip above
   CRTC/FB setup), and guard bad-pixel-format and bad-tiling with
   igt_require_intel().
2. Remove the dead for_each_plane_format() loop in
   test_plane_rotation(), where prepare_fbs() ignores its format
   parameter and repeats the same XRGB8888/ARGB8888 test on every
   iteration, along with the now-dead crc_rect[] and last_on_screen
   cache machinery.

v4:
- Patch 2: Keep data->fb_flip out of remove_fbs(); save old_flip before
  recreating data->fb_flip in prepare_fbs() and remove it right after
  the first commit replaces it on screen, and remove data->fb_flip after
  igt_display_reset() in cleanup_crtc() (Gil Dekel).
- Drop Reviewed-by on Patch 2 for re-review; carry Reviewed-by on
  Patch 1.

v3:
- Standalone resend of v2 so Patchwork/Intel CI triggers cleanly.

v2:
- Patch 1: Note skip-to-fail behavior on non-Intel drivers restricting
  90/270 to specific modifiers/formats, and hoist the cursor size
  capability check in test_rotation_with_cursor_movement() above
  prepare_crtc() and FB creation (Gil Dekel).
- Patch 2: Drop the now-dead crc_rect[] and last_on_screen cache
  machinery and store reference CRCs directly in data->ref_crc and
  data->flip_crc (Gil Dekel).

Mark Yacoub (2):
  tests/kms_rotation_crc: Scope Intel-only requirements to Intel
    subtests
  tests/kms_rotation_crc: Remove unused format loop in
    test_plane_rotation

 tests/kms_rotation_crc.c | 218 +++++++++++----------------------------
 1 file changed, 60 insertions(+), 158 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

