Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 935F6606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:41:07 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47A0910E551;
	Tue,  8 Dec 2026 23:41:07 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 072DF10E551;
 Tue,  8 Dec 2026 23:40:04 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6392250715949218066=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tests/intel/xe=5Fexec=5Fth?=
 =?utf-8?q?reads=3A_Extend_fence_timeout_on_VF?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Adam Miszczak" <adam.miszczak@linux.intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 08 Dec 2026 23:40:04 -0000
Message-ID: <179677320401.7666.14937873626777261827@cb49ba711c45>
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6392250715949218066==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_exec_threads: Extend fence timeout on VF
URL   : https://patchwork.freedesktop.org/series/180783/
State : failure

== Summary ==

CI Bug Log - changes from XEIGT_9230_FULL -> XEIGTPW_16281_FULL
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with XEIGTPW_16281_FULL absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in XEIGTPW_16281_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  

Participating hosts (3 -> 0)
------------------------------

  ERROR: It appears as if the changes made in XEIGTPW_16281_FULL prevented too many machines from booting.

  Missing    (3): shard-bmg shard-ptl shard-lnl 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9230 -> IGTPW_16281
  * Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -> xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2

  IGTPW_16281: a8b2824c53af4b2f3e495f761f9a39fc8c1698a9 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
  IGT_9230: 9230
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16281/index.html

--===============6392250715949218066==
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
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16281/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16281/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9230_FULL -&gt; XEIGTPW_16281_FULL</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with XEIGTPW_16281_FULL absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in XEIGTPW_16281_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<h2>Participating hosts (3 -&gt; 0)</h2>
<p>ERROR: It appears as if the changes made in XEIGTPW_16281_FULL prevented too many machines from booting.</p>
<p>Missing    (3): shard-bmg shard-ptl shard-lnl </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9230 -&gt; IGTPW_16281</li>
<li>Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -&gt; xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2</li>
</ul>
<p>IGTPW_16281: a8b2824c53af4b2f3e495f761f9a39fc8c1698a9 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git<br />
  IGT_9230: 9230<br />
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18<br />
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2</p>

</body>
</html>

--===============6392250715949218066==--
