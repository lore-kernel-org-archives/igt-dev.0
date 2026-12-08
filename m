Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8739606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 23:46:21 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5411A10E551;
	Tue,  8 Dec 2026 23:46:21 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 61D8F10E551;
 Tue,  8 Dec 2026 23:45:23 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5642261964371434350=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_tools/gputop=3A_add_i915_P?=
 =?utf-8?q?MU_engine_monitoring_=28rev4=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 08 Dec 2026 23:45:23 -0000
Message-ID: <179677352339.7676.15098070751024243885@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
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

--===============5642261964371434350==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tools/gputop: add i915 PMU engine monitoring (rev4)
URL   : https://patchwork.freedesktop.org/series/174991/
State : failure

== Summary ==

CI Bug Log - changes from XEIGT_9230_FULL -> XEIGTPW_16282_FULL
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with XEIGTPW_16282_FULL absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in XEIGTPW_16282_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  

Participating hosts (3 -> 0)
------------------------------

  ERROR: It appears as if the changes made in XEIGTPW_16282_FULL prevented too many machines from booting.

  Missing    (3): shard-bmg shard-ptl shard-lnl 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9230 -> IGTPW_16282
  * Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -> xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2

  IGTPW_16282: 116b57f5b23d0f1c19245d9ee6223b2002c25fd4 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
  IGT_9230: 9230
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16282/index.html

--===============5642261964371434350==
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
<tr><td><b>Series:</b></td><td>tools/gputop: add i915 PMU engine monitoring (rev4)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/174991/">https://patchwork.freedesktop.org/series/174991/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16282/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16282/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9230_FULL -&gt; XEIGTPW_16282_FULL</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with XEIGTPW_16282_FULL absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in XEIGTPW_16282_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<h2>Participating hosts (3 -&gt; 0)</h2>
<p>ERROR: It appears as if the changes made in XEIGTPW_16282_FULL prevented too many machines from booting.</p>
<p>Missing    (3): shard-bmg shard-ptl shard-lnl </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9230 -&gt; IGTPW_16282</li>
<li>Linux: xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18 -&gt; xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2</li>
</ul>
<p>IGTPW_16282: 116b57f5b23d0f1c19245d9ee6223b2002c25fd4 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git<br />
  IGT_9230: 9230<br />
  xe-6315-4facfa2aafd88f63ccce935155178fe247d44e18: 4facfa2aafd88f63ccce935155178fe247d44e18<br />
  xe-6322-8619e57e096e7b8a811045e25d7c244d49dfc8a2: 8619e57e096e7b8a811045e25d7c244d49dfc8a2</p>

</body>
</html>

--===============5642261964371434350==--
