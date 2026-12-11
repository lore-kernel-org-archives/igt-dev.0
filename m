Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC64606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 00:42:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3FFB710E151;
	Fri, 11 Dec 2026 00:42:53 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DAE2911288F;
 Fri, 11 Dec 2026 00:41:46 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1856201113537021821=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/kms=5Fmultipipe=5Fmod?=
 =?utf-8?q?eset=3A_Support_partial_outputs=2C_valid_CRTC_routing=2C_BW_fallb?=
 =?utf-8?q?ack=2C_and_cleanup?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 00:41:46 -0000
Message-ID: <179694970688.4545.11758320682286658392@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261210231733.1754386-1-markyacoub@google.com>
In-Reply-To: <20261210231733.1754386-1-markyacoub@google.com>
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

--===============1856201113537021821==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/kms_multipipe_modeset: Support partial outputs, valid CRTC routing, BW fallback, and cleanup
URL   : https://patchwork.freedesktop.org/series/181184/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9234_BAT -> XEIGTPW_16303_BAT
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

  * IGT: IGT_9234 -> IGTPW_16303
  * Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -> xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac

  IGTPW_16303: 16303
  IGT_9234: 9234
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7
  xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16303/index.html

--===============1856201113537021821==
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
<tr><td><b>Series:</b></td><td>tests/kms_multipipe_modeset: Support partial outputs, valid CRTC routing, BW fallback, and cleanup</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181184/">https://patchwork.freedesktop.org/series/181184/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16303/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16303/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9234_BAT -&gt; XEIGTPW_16303_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9234 -&gt; IGTPW_16303</li>
<li>Linux: xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7 -&gt; xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac</li>
</ul>
<p>IGTPW_16303: 16303<br />
  IGT_9234: 9234<br />
  xe-6337-d283e0ec022a6dc9456e77b3319ff6d2bd1121b7: d283e0ec022a6dc9456e77b3319ff6d2bd1121b7<br />
  xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac</p>

</body>
</html>

--===============1856201113537021821==--
