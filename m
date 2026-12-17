Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C9DF606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 02:56:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26EB710E1C2;
	Thu, 17 Dec 2026 02:56:50 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80C3310E31F;
 Thu, 17 Dec 2026 02:55:44 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7744776887663229446=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_kms=5Fpm=5Fbacklight=3A_G?=
 =?utf-8?q?eneralize_backlight_discovery_and_move_to_tests/?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Thu, 17 Dec 2026 02:55:44 -0000
Message-ID: <179747614451.16578.15528580740917124840@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261216170317.1365325-1-markyacoub@google.com>
In-Reply-To: <20261216170317.1365325-1-markyacoub@google.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7744776887663229446==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: kms_pm_backlight: Generalize backlight discovery and move to tests/
URL   : https://patchwork.freedesktop.org/series/181862/
State : success

== Summary ==

CI Bug Log - changes from IGT_9248 -> IGTPW_16342
====================================================

Summary
-------

  **WARNING**

  Minor unknown changes coming with IGTPW_16342 need to be verified
  manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in IGTPW_16342, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/index.html

Participating hosts (40 -> 38)
------------------------------

  Missing    (2): bat-dg2-13 bat-atsm-1 

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in IGTPW_16342:

### IGT changes ###

#### Warnings ####

  * igt@kms_pm_backlight@basic-brightness:
    - bat-kbl-2:          [SKIP][1] ([i915#17462]) -> [SKIP][2]
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-kbl-2/igt@kms_pm_backlight@basic-brightness.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-kbl-2/igt@kms_pm_backlight@basic-brightness.html
    - fi-ivb-3770:        [SKIP][3] ([i915#17462]) -> [SKIP][4]
   [3]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-ivb-3770/igt@kms_pm_backlight@basic-brightness.html
   [4]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-ivb-3770/igt@kms_pm_backlight@basic-brightness.html
    - fi-elk-e7500:       [SKIP][5] ([i915#17462]) -> [SKIP][6]
   [5]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-elk-e7500/igt@kms_pm_backlight@basic-brightness.html
   [6]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-elk-e7500/igt@kms_pm_backlight@basic-brightness.html
    - fi-bsw-nick:        [SKIP][7] ([i915#17462]) -> [SKIP][8]
   [7]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-bsw-nick/igt@kms_pm_backlight@basic-brightness.html
   [8]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-bsw-nick/igt@kms_pm_backlight@basic-brightness.html
    - fi-bsw-n3050:       [SKIP][9] ([i915#17462]) -> [SKIP][10]
   [9]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-bsw-n3050/igt@kms_pm_backlight@basic-brightness.html
   [10]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-bsw-n3050/igt@kms_pm_backlight@basic-brightness.html
    - bat-arls-6:         [SKIP][11] ([i915#9812]) -> [SKIP][12]
   [11]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arls-6/igt@kms_pm_backlight@basic-brightness.html
   [12]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arls-6/igt@kms_pm_backlight@basic-brightness.html
    - fi-hsw-4770:        [SKIP][13] ([i915#17462]) -> [SKIP][14]
   [13]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-hsw-4770/igt@kms_pm_backlight@basic-brightness.html
   [14]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-hsw-4770/igt@kms_pm_backlight@basic-brightness.html
    - fi-glk-j4005:       [SKIP][15] ([i915#17462]) -> [SKIP][16]
   [15]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-glk-j4005/igt@kms_pm_backlight@basic-brightness.html
   [16]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-glk-j4005/igt@kms_pm_backlight@basic-brightness.html
    - bat-adlp-9:         [SKIP][17] ([i915#9812]) -> [SKIP][18]
   [17]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-adlp-9/igt@kms_pm_backlight@basic-brightness.html
   [18]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-adlp-9/igt@kms_pm_backlight@basic-brightness.html
    - bat-apl-1:          [SKIP][19] ([i915#17462]) -> [SKIP][20]
   [19]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-apl-1/igt@kms_pm_backlight@basic-brightness.html
   [20]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-apl-1/igt@kms_pm_backlight@basic-brightness.html
    - bat-arls-5:         [SKIP][21] ([i915#9812]) -> [SKIP][22]
   [21]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arls-5/igt@kms_pm_backlight@basic-brightness.html
   [22]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arls-5/igt@kms_pm_backlight@basic-brightness.html
    - fi-pnv-d510:        [SKIP][23] ([i915#17462]) -> [SKIP][24]
   [23]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-pnv-d510/igt@kms_pm_backlight@basic-brightness.html
   [24]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-pnv-d510/igt@kms_pm_backlight@basic-brightness.html
    - fi-kbl-x1275:       [SKIP][25] ([i915#17462]) -> [SKIP][26]
   [25]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-x1275/igt@kms_pm_backlight@basic-brightness.html
   [26]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-x1275/igt@kms_pm_backlight@basic-brightness.html
    - fi-cfl-8109u:       [SKIP][27] ([i915#17462]) -> [SKIP][28]
   [27]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-8109u/igt@kms_pm_backlight@basic-brightness.html
   [28]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-8109u/igt@kms_pm_backlight@basic-brightness.html
    - fi-kbl-7567u:       [SKIP][29] ([i915#17462]) -> [SKIP][30]
   [29]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-7567u/igt@kms_pm_backlight@basic-brightness.html
   [30]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-7567u/igt@kms_pm_backlight@basic-brightness.html
    - fi-kbl-8809g:       [SKIP][31] ([i915#17462]) -> [SKIP][32]
   [31]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-8809g/igt@kms_pm_backlight@basic-brightness.html
   [32]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-8809g/igt@kms_pm_backlight@basic-brightness.html
    - bat-jsl-5:          [SKIP][33] ([i915#15205]) -> [SKIP][34]
   [33]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-jsl-5/igt@kms_pm_backlight@basic-brightness.html
   [34]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-jsl-5/igt@kms_pm_backlight@basic-brightness.html
    - fi-ilk-650:         [SKIP][35] ([i915#17462]) -> [SKIP][36]
   [35]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-ilk-650/igt@kms_pm_backlight@basic-brightness.html
   [36]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-ilk-650/igt@kms_pm_backlight@basic-brightness.html
    - fi-tgl-1115g4:      [SKIP][37] ([i915#12343] / [i915#9812]) -> [SKIP][38]
   [37]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-tgl-1115g4/igt@kms_pm_backlight@basic-brightness.html
   [38]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-tgl-1115g4/igt@kms_pm_backlight@basic-brightness.html
    - fi-cfl-guc:         [SKIP][39] ([i915#17462]) -> [SKIP][40]
   [39]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-guc/igt@kms_pm_backlight@basic-brightness.html
   [40]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-guc/igt@kms_pm_backlight@basic-brightness.html
    - bat-adlp-11:        [SKIP][41] ([i915#9812]) -> [SKIP][42]
   [41]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-adlp-11/igt@kms_pm_backlight@basic-brightness.html
   [42]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-adlp-11/igt@kms_pm_backlight@basic-brightness.html
    - fi-cfl-8700k:       [SKIP][43] ([i915#17462]) -> [SKIP][44]
   [43]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-8700k/igt@kms_pm_backlight@basic-brightness.html
   [44]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-8700k/igt@kms_pm_backlight@basic-brightness.html

  
Known issues
------------

  Here are the changes found in IGTPW_16342 that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@i915_selftest@live:
    - fi-hsw-4770:        [PASS][45] -> [INCOMPLETE][46] ([i915#17935]) +1 other test incomplete
   [45]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-hsw-4770/igt@i915_selftest@live.html
   [46]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-hsw-4770/igt@i915_selftest@live.html

  
#### Warnings ####

  * igt@kms_pm_backlight@basic-brightness:
    - bat-dg2-14:         [SKIP][47] ([i915#12343] / [i915#5354]) -> [SKIP][48] ([i915#5354])
   [47]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-14/igt@kms_pm_backlight@basic-brightness.html
   [48]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-14/igt@kms_pm_backlight@basic-brightness.html
    - bat-dg2-8:          [SKIP][49] ([i915#12343] / [i915#5354]) -> [SKIP][50] ([i915#5354])
   [49]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-8/igt@kms_pm_backlight@basic-brightness.html
   [50]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-8/igt@kms_pm_backlight@basic-brightness.html
    - bat-arlh-2:         [SKIP][51] ([i915#11346] / [i915#15855]) -> [SKIP][52] ([i915#11346])
   [51]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arlh-2/igt@kms_pm_backlight@basic-brightness.html
   [52]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arlh-2/igt@kms_pm_backlight@basic-brightness.html
    - fi-rkl-11600:       [SKIP][53] ([i915#12343] / [i915#5354]) -> [SKIP][54] ([i915#5354])
   [53]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-rkl-11600/igt@kms_pm_backlight@basic-brightness.html
   [54]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-rkl-11600/igt@kms_pm_backlight@basic-brightness.html
    - bat-dg2-9:          [SKIP][55] ([i915#12343] / [i915#5354]) -> [SKIP][56] ([i915#5354])
   [55]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-9/igt@kms_pm_backlight@basic-brightness.html
   [56]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-9/igt@kms_pm_backlight@basic-brightness.html
    - bat-dg1-6:          [SKIP][57] ([i915#12311] / [i915#12343] / [i915#5354]) -> [SKIP][58] ([i915#12311] / [i915#5354])
   [57]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg1-6/igt@kms_pm_backlight@basic-brightness.html
   [58]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg1-6/igt@kms_pm_backlight@basic-brightness.html

  
  [i915#11346]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11346
  [i915#12311]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12311
  [i915#12343]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343
  [i915#15205]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15205
  [i915#15855]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15855
  [i915#17462]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462
  [i915#17935]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17935
  [i915#5354]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354
  [i915#9812]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9248 -> IGTPW_16342
  * Linux: CI_DRM_19760 -> CI_DRM_19766

  CI-20190529: 20190529
  CI_DRM_19760: 28c99edb8b3f9605c3f094523b09a2b2c20dbcfe @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19766: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16342: 16342
  IGT_9248: 9248

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/index.html

--===============7744776887663229446==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>kms_pm_backlight: Generalize backlight discovery and move to tests/</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181862/">https://patchwork.freedesktop.org/series/181862/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9248 -&gt; IGTPW_16342</h1>
<h2>Summary</h2>
<p><strong>WARNING</strong></p>
<p>Minor unknown changes coming with IGTPW_16342 need to be verified<br />
  manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in IGTPW_16342, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/index.html</p>
<h2>Participating hosts (40 -&gt; 38)</h2>
<p>Missing    (2): bat-dg2-13 bat-atsm-1 </p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in IGTPW_16342:</p>
<h3>IGT changes</h3>
<h4>Warnings</h4>
<ul>
<li>igt@kms_pm_backlight@basic-brightness:<ul>
<li>bat-kbl-2:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-kbl-2/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-kbl-2/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-ivb-3770:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-ivb-3770/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-ivb-3770/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-elk-e7500:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-elk-e7500/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-elk-e7500/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-bsw-nick:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-bsw-nick/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-bsw-nick/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-bsw-n3050:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-bsw-n3050/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-bsw-n3050/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-arls-6:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arls-6/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arls-6/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-hsw-4770:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-hsw-4770/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-hsw-4770/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-glk-j4005:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-glk-j4005/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-glk-j4005/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-adlp-9:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-adlp-9/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-adlp-9/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-apl-1:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-apl-1/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-apl-1/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-arls-5:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arls-5/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arls-5/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-pnv-d510:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-pnv-d510/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-pnv-d510/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-kbl-x1275:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-x1275/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-x1275/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-cfl-8109u:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-8109u/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-8109u/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-kbl-7567u:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-7567u/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-7567u/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-kbl-8809g:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-kbl-8809g/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-kbl-8809g/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-jsl-5:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-jsl-5/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15205">i915#15205</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-jsl-5/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-ilk-650:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-ilk-650/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-ilk-650/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-tgl-1115g4:      <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-tgl-1115g4/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-tgl-1115g4/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-cfl-guc:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-guc/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-guc/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>bat-adlp-11:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-adlp-11/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9812">i915#9812</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-adlp-11/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
<li>fi-cfl-8700k:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-cfl-8700k/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17462">i915#17462</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-cfl-8700k/igt@kms_pm_backlight@basic-brightness.html">SKIP</a></li>
</ul>
</li>
</ul>
<h2>Known issues</h2>
<p>Here are the changes found in IGTPW_16342 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>igt@i915_selftest@live:<ul>
<li>fi-hsw-4770:        <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-hsw-4770/igt@i915_selftest@live.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-hsw-4770/igt@i915_selftest@live.html">INCOMPLETE</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17935">i915#17935</a>) +1 other test incomplete</li>
</ul>
</li>
</ul>
<h4>Warnings</h4>
<ul>
<li>igt@kms_pm_backlight@basic-brightness:<ul>
<li>bat-dg2-14:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-14/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-14/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>)</li>
<li>bat-dg2-8:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-8/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-8/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>)</li>
<li>bat-arlh-2:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-arlh-2/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11346">i915#11346</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15855">i915#15855</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-arlh-2/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11346">i915#11346</a>)</li>
<li>fi-rkl-11600:       <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/fi-rkl-11600/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/fi-rkl-11600/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>)</li>
<li>bat-dg2-9:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg2-9/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg2-9/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>)</li>
<li>bat-dg1-6:          <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9248/bat-dg1-6/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12311">i915#12311</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343">i915#12343</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16342/bat-dg1-6/igt@kms_pm_backlight@basic-brightness.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12311">i915#12311</a> / <a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354">i915#5354</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9248 -&gt; IGTPW_16342</li>
<li>Linux: CI_DRM_19760 -&gt; CI_DRM_19766</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19760: 28c99edb8b3f9605c3f094523b09a2b2c20dbcfe @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19766: 800b8d4df8f4cdc8de3189daabe4cd8789a13b4e @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16342: 16342<br />
  IGT_9248: 9248</p>

</body>
</html>

--===============7744776887663229446==--
