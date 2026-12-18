Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94139606A33F
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:42:43 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4EC8D112A1C;
	Fri, 18 Dec 2026 08:42:43 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB7BB112EF1;
 Fri, 18 Dec 2026 08:41:40 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5235444080992976229=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_tests/intel/kms=5Fpsr=3A_?=
 =?utf-8?q?Set_operation_for_cursor_plane_subtests?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "B, Jeevan" <jeevan.b@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 08:41:40 -0000
Message-ID: <179758330076.27366.5225681721995875897@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218050531.1172083-1-jeevan.b@intel.com>
In-Reply-To: <20261218050531.1172083-1-jeevan.b@intel.com>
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

--===============5235444080992976229==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/kms_psr: Set operation for cursor plane subtests
URL   : https://patchwork.freedesktop.org/series/182102/
State : success

== Summary ==

CI Bug Log - changes from IGT_9250 -> IGTPW_16356
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 

Known issues
------------

  Here are the changes found in IGTPW_16356 that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@vgem_basic@unload:
    - bat-rpls-4:         [DMESG-WARN][1] ([i915#13400]) -> [PASS][2]
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9250/bat-rpls-4/igt@vgem_basic@unload.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/bat-rpls-4/igt@vgem_basic@unload.html

  
  [i915#13400]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9250 -> IGTPW_16356
  * Linux: CI_DRM_19773 -> CI_DRM_19776

  CI-20190529: 20190529
  CI_DRM_19773: e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1 @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19776: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16356: cb94de6b61351c4c2cf76aa3c46d8d1a738d91ae @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
  IGT_9250: 9250

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/index.html

--===============5235444080992976229==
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
<tr><td><b>Series:</b></td><td>tests/intel/kms_psr: Set operation for cursor plane subtests</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182102/">https://patchwork.freedesktop.org/series/182102/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9250 -&gt; IGTPW_16356</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Known issues</h2>
<p>Here are the changes found in IGTPW_16356 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@vgem_basic@unload:<ul>
<li>bat-rpls-4:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9250/bat-rpls-4/igt@vgem_basic@unload.html">DMESG-WARN</a> (<a href="https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13400">i915#13400</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16356/bat-rpls-4/igt@vgem_basic@unload.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9250 -&gt; IGTPW_16356</li>
<li>Linux: CI_DRM_19773 -&gt; CI_DRM_19776</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19773: e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19776: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16356: cb94de6b61351c4c2cf76aa3c46d8d1a738d91ae @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git<br />
  IGT_9250: 9250</p>

</body>
</html>

--===============5235444080992976229==--
