Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCFF606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 18:46:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4BA8610E4D6;
	Tue,  8 Dec 2026 18:46:52 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1519810E7E8;
 Tue,  8 Dec 2026 18:45:53 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============8176990584696010728=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_tests/intel/xe=5Fexec=5Ft?=
 =?utf-8?q?hreads=3A_Extend_fence_timeout_on_VF?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Adam Miszczak" <adam.miszczak@linux.intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 08 Dec 2026 18:45:53 -0000
Message-ID: <179675555307.6661.1981314174694935993@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208091914.1805526-1-adam.miszczak@linux.intel.com>
In-Reply-To: <20261208091914.1805526-1-adam.miszczak@linux.intel.com>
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

--===============8176990584696010728==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_exec_threads: Extend fence timeout on VF
URL   : https://patchwork.freedesktop.org/series/180783/
State : success

== Summary ==

CI Bug Log - changes from IGT_9230 -> IGTPW_16281
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 

Known issues
------------

  Here are the changes found in IGTPW_16281 that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@i915_selftest@live:
    - bat-adlp-9:         [INCOMPLETE][1] -> [PASS][2] +1 other test pass
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9230/bat-adlp-9/igt@i915_selftest@live.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/bat-adlp-9/igt@i915_selftest@live.html

  


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9230 -> IGTPW_16281
  * Linux: CI_DRM_19688 -> CI_DRM_19694

  CI-20190529: 20190529
  CI_DRM_19688: 4facfa2aafd88f63ccce935155178fe247d44e18 @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19694: d52bbaad80e189ccef72ab1af00dd7187078d48b @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16281: a8b2824c53af4b2f3e495f761f9a39fc8c1698a9 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
  IGT_9230: 9230

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/index.html

--===============8176990584696010728==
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
<tr><td><b>Series:</b></td><td>tests/intel/xe_exec_threads: Extend fence timeout on VF</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180783/">https://patchwork.freedesktop.org/series/180783/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9230 -&gt; IGTPW_16281</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Known issues</h2>
<p>Here are the changes found in IGTPW_16281 that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@i915_selftest@live:<ul>
<li>bat-adlp-9:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9230/bat-adlp-9/igt@i915_selftest@live.html">INCOMPLETE</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16281/bat-adlp-9/igt@i915_selftest@live.html">PASS</a> +1 other test pass</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9230 -&gt; IGTPW_16281</li>
<li>Linux: CI_DRM_19688 -&gt; CI_DRM_19694</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19688: 4facfa2aafd88f63ccce935155178fe247d44e18 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19694: d52bbaad80e189ccef72ab1af00dd7187078d48b @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16281: a8b2824c53af4b2f3e495f761f9a39fc8c1698a9 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git<br />
  IGT_9230: 9230</p>

</body>
</html>

--===============8176990584696010728==--
