Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D64F5606A31A
	for <igt-dev@archiver.kernel.org>; Sat, 26 Dec 2026 11:44:39 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6965E10E233;
	Sat, 26 Dec 2026 11:44:39 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70CE410E233;
 Sat, 26 Dec 2026 11:43:31 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3501826329470755988=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_Validate_CPER_record_header?=
 =?utf-8?q?s_captured_via_tracefs_=28rev6=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Ravi Kishore Koppuravuri" <ravi.kishore.koppuravuri@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Sat, 26 Dec 2026 11:43:31 -0000
Message-ID: <179828541145.60444.4489486555858173744@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
In-Reply-To: <20261226105806.1218346-1-ravi.kishore.koppuravuri@intel.com>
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

--===============3501826329470755988==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Validate CPER record headers captured via tracefs (rev6)
URL   : https://patchwork.freedesktop.org/series/172806/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9262_BAT -> XEIGTPW_16388_BAT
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

  * IGT: IGT_9262 -> IGTPW_16388
  * Linux: xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68 -> xe-6447-4b9c67380a7208f3971c49497528f077295fd9e1

  IGTPW_16388: 16388
  IGT_9262: 9262
  xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68: 0b89fc9f83f8fadce1bf8f4211239ef280d39a68
  xe-6447-4b9c67380a7208f3971c49497528f077295fd9e1: 4b9c67380a7208f3971c49497528f077295fd9e1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16388/index.html

--===============3501826329470755988==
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
<tr><td><b>Series:</b></td><td>Validate CPER record headers captured via tracefs (rev6)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/172806/">https://patchwork.freedesktop.org/series/172806/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16388/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16388/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9262_BAT -&gt; XEIGTPW_16388_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9262 -&gt; IGTPW_16388</li>
<li>Linux: xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68 -&gt; xe-6447-4b9c67380a7208f3971c49497528f077295fd9e1</li>
</ul>
<p>IGTPW_16388: 16388<br />
  IGT_9262: 9262<br />
  xe-6443-0b89fc9f83f8fadce1bf8f4211239ef280d39a68: 0b89fc9f83f8fadce1bf8f4211239ef280d39a68<br />
  xe-6447-4b9c67380a7208f3971c49497528f077295fd9e1: 4b9c67380a7208f3971c49497528f077295fd9e1</p>

</body>
</html>

--===============3501826329470755988==--
