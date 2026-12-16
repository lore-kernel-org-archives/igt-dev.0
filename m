Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD95606A68F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:30:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NdVYlLe0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EF5010EE50;
	Wed, 16 Dec 2026 18:30:42 +0000 (UTC)
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C342110EE50
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:26:30 +0000 (UTC)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-94cf0da7f56so354992185a.0
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797445590; x=1798050390;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:mime-version:date:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qT/kSSAAi20z4BLdw7VygwcCPqkSbK+MqEIhvRU9L1A=;
 b=NdVYlLe0gF1IPsMnjAz4eE08KIwBOqDWuNZE91voJk0YGtAaQstRRxtwMBQus154zn
 5egYUW9ubr5m915kqtcSmX6KkzeGUwAW2SFDctERzl90EoWwe1QopbPaeQyljjJonuKs
 scpM5OwJjpXTiUqbxu9sfCGkVyOS6i64tmw2LavwFmVVMEHXe2sJN+50v47SbGe1KIWl
 8QD0ejgbDJet/BU+sHPvWXiskpLMCAOvAq0atFTHmOk4Qvb01BiZAL8ypC9t9HkWN9t/
 cbNZmPUhXeC59/edPfFJ3KRqJGC8kSl9QyugjEDx4M1diJsHJDMc0WoyJjzT9II0SZbp
 2eVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445590; x=1798050390;
 h=content-type:cc:to:from:subject:message-id:mime-version:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qT/kSSAAi20z4BLdw7VygwcCPqkSbK+MqEIhvRU9L1A=;
 b=PvNj/bMeInntd6C+XGQmAlpNfhbFZBfaO5YogMDNnr7n1c1l4wUOwsIHSe/tW8mA0K
 /7blAkrolkDkXfWcJLRJXjZdLsOTF8iX6b4whC4GGuVIpf+qTffQyhKkSwk7JbdFR4pF
 RvYmdPkK92+HRNEnLyP8RqgdkI61KU3IeE/eu9JVRAkY+oPgtmoejMM96JiV8Q6whgYx
 tDEtov1wn0SH27qtSdtRTTDF4bEsNbdt9cvXzBD6I36gA+ZzVLZ2NJ130ZFGvXJVri6E
 XhOtlQAtz6YfiJcdjs5RYfFW2xpv4C6hlXPRVNFDhpP9+y5kHCTR+3slWYdzNTRDK9sH
 4+HQ==
X-Gm-Message-State: AB4q+uHucU8quumAta5ccfHoj08eZ9bz3czYqouJGMtvQ/Fp0Y9XzcxR
 hV10+d3R5Vd13pQ0z1+fsqagKEDm2exx9QBrHx9ad4fe1YnaGgwGSoA25+cSAUUYhjwnbADFy7C
 85qoJCj1qZeD7PbUe+O7Qws3cGEtjVwsxUzFOyMDqOAfKmkx0TJXVFFFtLVKaqtZrjc+bsQtfn0
 U8gGmEm+IPmh2oxOX93YW4sdX92xXQMAIUKYhmx6FHYYt1Ns9PZMaBubkaSSSmLOnPnQY=
X-Received: from qvbkv9.prod.google.com ([2002:a05:6214:5349:b0:921:8023:b164])
 (user=markyacoub job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:6304:10b0:944:12d5:fd45 with SMTP id
 af79cd13be357-94d4991f7b3mr457351585a.70.1797445589529; 
 Wed, 16 Dec 2026 10:26:29 -0800 (PST)
Date: Wed, 16 Dec 2026 13:26:25 -0500
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216182628.3504071-1-markyacoub@google.com>
Subject: [PATCH i-g-t v2 0/3] lib/igt_aux: Improve rtcwake probing and pm_test
 handling
From: Mark Yacoub <markyacoub@google.com>
To: igt-dev@lists.freedesktop.org
Cc: bbrotherton@google.com, Mark Yacoub <markyacoub@google.com>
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On systems shipping toybox rtcwake (such as Android), rtcwake does not
implement -n (--dry-run), causing suspend_via_rtcwake() to skip every
SUSPEND_TEST_NONE subtest. In lab setups where full system suspend
drops or wedges the host test transport (such as ADB-over-USB/TCP),
test runners also need an explicit way to run suspend subtests at a
/sys/power/pm_test level (such as "devices").

This series addresses both issues cleanly without changing default
behavior on Linux systems:
- Patch 1 ensures /sys/power/pm_test is always restored on sysfs
  suspend failure or abnormal exit.
- Patch 2 falls back to "rtcwake -m show" when "rtcwake --help" does
  not advertise --dry-run / -n, keeping util-linux behavior unchanged.
- Patch 3 adds an explicit IGT_SUSPEND_TEST environment variable opt-in
  for SUSPEND_TEST_NONE on non-disk states.

Tested on Linux (util-linux rtcwake) and Android (Intel, MediaTek, and
Qualcomm devices with toybox rtcwake -m show and pm_test=devices across
kms_pipe_crc_basic@suspend-read-crc and kms_cursor_crc@cursor-suspend).

Changes in v2:
- Patch 1: Restore pm_test right after opening /sys/power and use
  non-asserting __igt_sysfs_set_boolean() + igt_warn() in the exit
  handler (Brett). Carry Brett's Reviewed-by.
- Patch 2 & 3: Replace the compile-time #ifdef ANDROID override (and
  drop the amd_hotplug workaround) with a separate rtcwake -n probe fix
  and an explicit IGT_SUSPEND_TEST runner opt-in excluding
  SUSPEND_STATE_DISK, with matching lib/igt_aux.h docs (Brett).

Mark Yacoub (3):
  lib/igt_aux: Restore pm_test on suspend failure or exit
  lib/igt_aux: Fall back to rtcwake -m show when -n is unsupported
  lib/igt_aux: Allow overriding suspend test mode via IGT_SUSPEND_TEST

 lib/igt_aux.c | 119 ++++++++++++++++++++++++++++++++++++++++++--------
 lib/igt_aux.h |   2 +
 2 files changed, 103 insertions(+), 18 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

