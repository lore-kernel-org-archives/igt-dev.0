Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59BCF606A325
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 18:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+nI3qAC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB77210E04A;
	Sat, 12 Dec 2026 18:01:54 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2012D10E04A
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 18:00:43 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so14093825e9.3
 for <igt-dev@lists.freedesktop.org>; Sat, 12 Dec 2026 10:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797098441; x=1797703241; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=45yBKwjniHk16lHOr/K46tUhcoSmHMPMr3vMaVBk/9k=;
 b=r+nI3qACKx9sqhQ+krKelMs2ZomUuFXWVWMKfkD54wz55Tlr9jcRvmdGB7xvEoIphK
 j3FAiSbW3096UGsToZEggXfHbzGcsuRPEMoidDky5xQQOGhkn+AzYq83XdGk7s0tpqRr
 6eraXZx1t02Ou3KOHvCxngeUqfaROjfUEqG/cn7AfgXJb6qpgX8a2c4s+roiMXBwc/zP
 xDIGBQQ39NQvRd9CbsC5pjvQtGdIII+Ukd8kOBOi3ZTe0CDN3ScXUokK2TadNRuLHw9N
 zDa1ilicLsH30ZhKP8lAOjTDQ0nor9jVoCkC1K+dSO+eHfgB+iJvkYFCwbxEuVjxP7de
 n5aQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797098441; x=1797703241;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=45yBKwjniHk16lHOr/K46tUhcoSmHMPMr3vMaVBk/9k=;
 b=n/wNRch4BBfaIcb9A+gqGiUrvHwiBD4wkG11nw+RyA+F63F9aA+J6ivJKlXhMG0IAH
 419e12ToxJVYf61iOdAa9sbhG4Pax/ufAm4bfEIou3ATH1ehZR+RYgt8A48ObYYwi1ti
 3y/YEYWhU3s4XUsn66jkDBM5uOP9ZZx87GSw8dL5eTfSIZ5dBpdw58xA7dUlBJJPh+oh
 2PP4F+x6bqGbw6JyZeTkSIRf9BlkNlDhfNkStrc0W5I70ihqwKqty6RFrHWYFC7P7WUp
 j/kGnC/t5rNZ9Lk9WfIsTM5bNHGJWcJshGStgotDG4kdoX9TbZDM4Jsh6lcTyHHmeY/y
 kjzQ==
X-Gm-Message-State: APuU4Z9JliCCUqQK8SUanPgAAwK6gkHHuDPyCCLAkt0uWS2YhhtLwkkg
 4pTGE9w1fGyYIWcfIcrd+V4mVAgRtAkrEgYjEOCM0s3ZbpWutz+mS78CYaOEphsQQ/hTQg==
X-Gm-Gg: AZFdTZfKEjf0gJ/Ko7Ondk1wLgBfVba1V2wMcmVIsdzaFb5RyZg94evXplmzTz+yHKW
 bKZXnHN5CJa3If7R/6V9Ms1zDvDTNrfG3JmO93nL6lzkmERh5LwwxYD3BN/hHz3plg3APmECdLS
 GRF6ZNrwSgg1w2j5gILZbNjuwwh1QYmmx0bCLn1W6R59ydLMlMO4CNwf/lJf3ggaNOQqzT7smWY
 yuQjDbHlGfG+2Ch4w6fwm6k7ZDslCX1UdnrK56nQnwBQ0qWEwHNz7BzpH0hEC2WPKWQrwfer3qu
 MmWMZEC39sL9PA4D0+c4GT9KGQ1nxTpgZxht1U4h9o642FxqHbDRrTlZs0UtD4pUCZvWZwAjWd8
 Q319IpNttjCcAqj6O+FUJIbpmr/4hN+KWzkNHeLaqWyQXU/vyVyse5sxB6oa/DeyCZb0oaC2Rbt
 755kLaEphOWPXPZPqEczWon/GRVbxGhd4o0HJtrWHqQF1ztfAr+qbBl0ak3VH2SsowPrKKL/nXR
 T1t5yincEFicYH8l5BDR8gOEjU6zW5ZgleCcEneWAmM+In/6FO60/AGU6386l06E375wbr3CHkN
 JKv68aYMNAFifZvyPvcT4wAU+J7YxL03Hu0j4FJCFHTLGiUORkYE9FhSWUQNp8kWKXNuYc1Yxpw
 nVSex6/01Sgqs
X-Received: by 2002:a05:600c:3555:b0:4ba:7e6:53d6 with SMTP id
 5b1f17b1804b1-4bc368d7d8cmr28799005e9.33.1797098441098; 
 Sat, 12 Dec 2026 10:00:41 -0800 (PST)
Received: from fallen (83.29.63.58.ipv4.supernova.orange.pl. [83.29.63.58])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae66fcsm91203745e9.3.2026.12.12.10.00.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 10:00:40 -0800 (PST)
From: Luka Mamrikishvili <lmamrikishvili01@gmail.com>
To: igt-dev@lists.freedesktop.org
Cc: pawel.sikora@intel.com, kamil.konieczny@linux.intel.com,
 Luka Mamrikishvili <lmamrikishvili01@gmail.com>
Subject: [PATCH i-g-t 00/20] lib: Convert doc comments to gtk-doc format
Date: Sat, 12 Dec 2026 17:59:31 +0000
Message-ID: <20261212175952.61212-1-lmamrikishvili01@gmail.com>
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This series fixes the "Symbol name not found at the start of the comment
block" warnings from the igt-gpu-tools-doc build (issue #47). There were
413 of them in 84 files under lib/. They come from doc comments that
gtk-doc can't parse: kernel-doc and Doxygen layouts, a description on
the symbol line, or no symbol line at all. Each patch converts one file,
one directory, or a group of small files to the gtk-doc layout.

Besides comments, a few header prototypes get their parameter names
fixed to match the definitions, and the last patch adds the deprecation
guard gtk-doc asks for around igt_kmod_unbind().

Patch 1 (igt_amd) was sent on its own before; this series replaces it:
https://lore.kernel.org/igt-dev/20261209102604.1931-1-lmamrikishvili01@gmail.com/

Left after this series:
- lib/vendor/unigraf/TSI.h and TSI_types.h (16 warnings). They document
  the vendor library. I can convert them in a follow-up if that's wanted.
- lib/tests/igt_kms_array_diff.c (1 warning). The block is test
  documentation (TEST:/SUBTEST:), so I left it alone.

Next, in separate series:
- missing and wrong parameter and field descriptions (about 350, some
  of them showing up now because the blocks parse)
- the 23 broken references on the existing pages
- structs and enums with no doc comment at all (the "unknown:0"
  warnings), and a few cases gtk-doc can't parse, like the
  "const unsigned char *kernel" field in struct user_execenv

I haven't touched the "no link for" warnings in full-api-index.html
(about 45,000). Most of them come from generated headers (the i915/xe OA
equations alone have about 38,000 symbols) and from library files that
have no page in igt-gpu-tools-docs.xml. I tried adding the missing
sections and ignoring the generated headers, and the doc warnings went
from about 48,700 to about 850. A few pages need comment fixes first, so
I'd send that as a follow-up, if this is the direction you want.

Link: https://gitlab.freedesktop.org/drm/igt-gpu-tools/-/issues/47

Luka

Luka Mamrikishvili (20):
  lib/igt_amd: Convert doc comments to gtk-doc format
  lib/unigraf: Convert doc comments to gtk-doc format
  lib/xe/xe_sriov_provisioning: Convert doc comments to gtk-doc format
  lib/xe/xe_sriov_admin: Convert doc comments to gtk-doc format
  lib/xe/xe_sriov_debugfs: Convert doc comments to gtk-doc format
  lib/xe/xe_oa: Fix gtk-doc comment blocks
  lib/xe: Convert doc comments to gtk-doc format
  lib/igt_sriov_device: Convert doc comments to gtk-doc format
  lib/igt_edid: Convert doc comments to gtk-doc format
  lib/intel_compute: Convert doc comments to gtk-doc format
  lib/amdgpu/amd_command_submission: Convert doc comments to gtk-doc
  lib/amdgpu/amd_memory: Convert doc comments to gtk-doc format
  lib/amdgpu: Convert doc comments to gtk-doc format
  lib/i915: Convert doc comments to gtk-doc format
  lib/imagination: Convert doc comments to gtk-doc format
  lib/igt_kms: Convert doc comments to gtk-doc format
  lib: Convert core helper doc comments to gtk-doc format
  lib: Convert device and misc helper doc comments to gtk-doc format
  lib: Convert display and hardware helper doc comments to gtk-doc
    format
  lib/igt_kmod: Add deprecation guard for gtk-doc

 docs/reference/igt-gpu-tools/meson.build      |   2 +-
 lib/amdgpu/amd_command_submission.c           |  69 +++--
 lib/amdgpu/amd_command_submission.h           |   9 +
 lib/amdgpu/amd_compute.c                      |   4 +-
 lib/amdgpu/amd_cs_radv.h                      |  33 +-
 lib/amdgpu/amd_gfx.c                          |   6 +-
 lib/amdgpu/amd_ip_blocks.c                    |  24 +-
 lib/amdgpu/amd_ip_blocks.h                    |  32 +-
 lib/amdgpu/amd_memory.c                       |  75 ++---
 lib/amdgpu/amd_platform.c                     |  19 +-
 lib/amdgpu/amd_platform.h                     |   8 +-
 lib/amdgpu/amd_utils.c                        |   2 +-
 lib/amdgpu/amd_utils.h                        |   2 +-
 .../compute_utils/amd_dispatch_helpers.c      |   2 +-
 .../compute_utils/amd_dispatch_helpers.h      |   8 +-
 lib/i915/gem_mman.c                           |   5 +-
 lib/i915/i915_dp.c                            |   5 +-
 lib/i915/i915_dp.h                            |   4 +-
 lib/i915/intel_decode.c                       |  31 +-
 lib/i915/perf.h                               |  24 +-
 lib/igt_amd.c                                 | 287 +++++++++++++-----
 lib/igt_audio.c                               |  22 +-
 lib/igt_aux.c                                 |  33 +-
 lib/igt_aux.h                                 |   4 +-
 lib/igt_chamelium.c                           |  24 +-
 lib/igt_chamelium.h                           |  14 +-
 lib/igt_chamelium_stream.c                    |   8 +-
 lib/igt_color.c                               |   4 +-
 lib/igt_configfs.c                            |   6 +-
 lib/igt_core.c                                |  22 +-
 lib/igt_core.h                                |  37 +--
 lib/igt_device.c                              |   5 +-
 lib/igt_device_scan.c                         |  35 ++-
 lib/igt_device_scan.h                         |   2 +-
 lib/igt_dir.c                                 |  33 +-
 lib/igt_dir.h                                 |   8 +-
 lib/igt_dp.c                                  |  90 ++++--
 lib/igt_drm_fdinfo.h                          |  14 +-
 lib/igt_drm_ras_nl.h                          |  49 ++-
 lib/igt_edid.c                                |  97 ++++--
 lib/igt_edid.h                                |   8 +-
 lib/igt_eld.c                                 |  29 +-
 lib/igt_facts.c                               |   2 +-
 lib/igt_fs.c                                  |   6 +-
 lib/igt_halffloat.c                           |   6 +
 lib/igt_kmod.c                                |  18 +-
 lib/igt_kmod.h                                |   8 +-
 lib/igt_kms.c                                 |  77 ++---
 lib/igt_kms.h                                 |  21 +-
 lib/igt_perf.c                                |   5 +-
 lib/igt_platform_filter.h                     |  52 ++--
 lib/igt_pm.c                                  |   3 +-
 lib/igt_pm.h                                  |   2 +-
 lib/igt_pvr.c                                 |   2 +-
 lib/igt_sriov_device.c                        |  28 +-
 lib/igt_sriov_device.h                        |  20 +-
 lib/igt_sysfs_choice.c                        |  16 +-
 lib/igt_sysfs_choice.h                        |   2 +-
 lib/igt_sysrq.c                               |   2 +-
 lib/igt_vmwgfx.c                              |   2 +-
 lib/igt_vmwgfx.h                              |   9 +-
 lib/igt_vrr.c                                 |   2 +
 lib/imagination/pvr_device_info.c             |  16 +-
 lib/imagination/pvr_device_info.h             | 122 ++++----
 lib/intel_allocator.c                         |   3 +
 lib/intel_aub.h                               |   9 +-
 lib/intel_cmds_info.h                         |   4 +-
 lib/intel_compute.c                           |  70 +++--
 lib/intel_compute.h                           |  52 ++--
 lib/intel_hwconfig_types.h                    |   2 +-
 lib/intel_pat.c                               |  24 +-
 lib/intel_vram.c                              |  12 +-
 lib/tests/igt_edid.c                          |   4 +
 lib/v3d/v3d_cl.h                              |   2 +
 lib/vc4_packet.h                              |   4 +-
 lib/vendor/unigraf/unigraf.c                  | 176 +++++++----
 lib/vendor/unigraf/unigraf.h                  |   4 +-
 lib/xe/xe_gt.c                                |   1 +
 lib/xe/xe_gt.h                                |   2 +-
 lib/xe/xe_ioctl.c                             |   2 +-
 lib/xe/xe_mmio.c                              |   6 +-
 lib/xe/xe_mmio.h                              |   4 +-
 lib/xe/xe_oa.h                                |  24 +-
 lib/xe/xe_query.h                             |   4 +-
 lib/xe/xe_spin.c                              |   4 +-
 lib/xe/xe_spin.h                              |   7 +-
 lib/xe/xe_sriov_admin.c                       | 110 ++++---
 lib/xe/xe_sriov_admin.h                       |   4 +-
 lib/xe/xe_sriov_debugfs.c                     |  32 +-
 lib/xe/xe_sriov_debugfs.h                     |   2 +
 lib/xe/xe_sriov_provisioning.c                | 102 ++++---
 lib/xe/xe_sriov_provisioning.h                |  23 +-
 lib/xe/xe_util.c                              |   8 +-
 lib/xe/xe_util.h                              |   4 +-
 lib/xe/xe_wa.c                                |  14 +-
 95 files changed, 1435 insertions(+), 900 deletions(-)

-- 
2.53.0

