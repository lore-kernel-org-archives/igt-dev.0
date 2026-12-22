Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFE37606A31A
	for <igt-dev@archiver.kernel.org>; Tue, 22 Dec 2026 02:22:51 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E1D810E439;
	Tue, 22 Dec 2026 02:22:51 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59BCE10E439;
 Tue, 22 Dec 2026 02:21:43 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2322447263249680366=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/perf=5Fpmu=3A_Fix_bus?=
 =?utf-8?q?y-double-start_for_GuC_backend_=28rev7=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Umesh Nerlige Ramappa" <umesh.nerlige.ramappa@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Tue, 22 Dec 2026 02:21:43 -0000
Message-ID: <179790610335.46408.5064012169298448902@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222005234.2675069-2-umesh.nerlige.ramappa@intel.com>
In-Reply-To: <20261222005234.2675069-2-umesh.nerlige.ramappa@intel.com>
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

--===============2322447263249680366==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/perf_pmu: Fix busy-double-start for GuC backend (rev7)
URL   : https://patchwork.freedesktop.org/series/143637/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9258_BAT -> XEIGTPW_16377_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9258 -> IGTPW_16377
  * Linux: xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a -> xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68

  IGTPW_16377: 16377
  IGT_9258: 9258
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a
  xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68: 108aaa5c40bbf3013d66d236928d84ce164abc68

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16377/index.html

--===============2322447263249680366==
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
<tr><td><b>Series:</b></td><td>tests/perf_pmu: Fix busy-double-start for GuC backend (rev7)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/143637/">https://patchwork.freedesktop.org/series/143637/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16377/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16377/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9258_BAT -&gt; XEIGTPW_16377_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9258 -&gt; IGTPW_16377</li>
<li>Linux: xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a -&gt; xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68</li>
</ul>
<p>IGTPW_16377: 16377<br />
  IGT_9258: 9258<br />
  xe-6427-5225e9c039454a90a54581bbf9964542b4e8423a: 5225e9c039454a90a54581bbf9964542b4e8423a<br />
  xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68: 108aaa5c40bbf3013d66d236928d84ce164abc68</p>

</body>
</html>

--===============2322447263249680366==--
