Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89591606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 12 Dec 2026 03:10:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A14910E30A;
	Sat, 12 Dec 2026 03:10:16 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8AFD10E239;
 Sat, 12 Dec 2026 03:09:14 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5479190743529085917=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fmultipipe=5Fmod?=
 =?utf-8?q?eset=3A_Cleanup=2C_valid_CRTC_routing=2C_partial-pipe_subtest=2C_?=
 =?utf-8?q?and_BW_fallback_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Sat, 12 Dec 2026 03:09:14 -0000
Message-ID: <179704495468.12164.18021251188155202663@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261212001922.4111813-1-markyacoub@google.com>
In-Reply-To: <20261212001922.4111813-1-markyacoub@google.com>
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

--===============5479190743529085917==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_multipipe_modeset: Cleanup, valid CRTC routing, partial-pipe subtest, and BW fallback (rev2)
URL   : https://patchwork.freedesktop.org/series/181283/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9239_BAT -> XEIGTPW_16316_BAT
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

  * IGT: IGT_9239 -> IGTPW_16316
  * Linux: xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871 -> xe-6353-7d1d3796a8f238e6e4208dce03535189b2e6211e

  IGTPW_16316: 16316
  IGT_9239: 9239
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871
  xe-6353-7d1d3796a8f238e6e4208dce03535189b2e6211e: 7d1d3796a8f238e6e4208dce03535189b2e6211e

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16316/index.html

--===============5479190743529085917==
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
<tr><td><b>Series:</b></td><td>tests/kms_multipipe_modeset: Cleanup, valid CRTC routing, partial-pipe subtest, and BW fallback (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181283/">https://patchwork.freedesktop.org/series/181283/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16316/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16316/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9239_BAT -&gt; XEIGTPW_16316_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9239 -&gt; IGTPW_16316</li>
<li>Linux: xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871 -&gt; xe-6353-7d1d3796a8f238e6e4208dce03535189b2e6211e</li>
</ul>
<p>IGTPW_16316: 16316<br />
  IGT_9239: 9239<br />
  xe-6350-43f76444179af131f4b25b78af49ca8bcc54d871: 43f76444179af131f4b25b78af49ca8bcc54d871<br />
  xe-6353-7d1d3796a8f238e6e4208dce03535189b2e6211e: 7d1d3796a8f238e6e4208dce03535189b2e6211e</p>

</body>
</html>

--===============5479190743529085917==--
