Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D00606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 22:57:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87EF810E581;
	Fri, 18 Dec 2026 22:57:52 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D76F310E581;
 Fri, 18 Dec 2026 22:56:44 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7291033231687214483=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/unigraf/unigraf=5Flt?=
 =?utf-8?q?=3A_Fix_mode_lifetime=2C_init_order=2C_and_output_enable?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 22:56:44 -0000
Message-ID: <179763460484.33553.14677718587494315882@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218182024.3622464-1-markyacoub@google.com>
In-Reply-To: <20261218182024.3622464-1-markyacoub@google.com>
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

--===============7291033231687214483==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/unigraf/unigraf_lt: Fix mode lifetime, init order, and output enable
URL   : https://patchwork.freedesktop.org/series/182212/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9252_BAT -> XEIGTPW_16368_BAT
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

  * IGT: IGT_9252 -> IGTPW_16368
  * Linux: xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 -> xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162

  IGTPW_16368: 16368
  IGT_9252: 9252
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8
  xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162: ae46fdec204ce81db4b9900f782c320dbf833162

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16368/index.html

--===============7291033231687214483==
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
<tr><td><b>Series:</b></td><td>tests/unigraf/unigraf_lt: Fix mode lifetime, init order, and output enable</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182212/">https://patchwork.freedesktop.org/series/182212/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16368/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16368/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9252_BAT -&gt; XEIGTPW_16368_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9252 -&gt; IGTPW_16368</li>
<li>Linux: xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 -&gt; xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162</li>
</ul>
<p>IGTPW_16368: 16368<br />
  IGT_9252: 9252<br />
  xe-6409-cb2f7cec5e776a3cfa233bf356d359cd9f798ea8: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8<br />
  xe-6410-ae46fdec204ce81db4b9900f782c320dbf833162: ae46fdec204ce81db4b9900f782c320dbf833162</p>

</body>
</html>

--===============7291033231687214483==--
