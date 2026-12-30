Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B804606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 14:11:12 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EB2E510E4DF;
	Wed, 30 Dec 2026 14:11:11 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B94810E4DF;
 Wed, 30 Dec 2026 14:10:01 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============2553070406950721965=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/xe=5Fsurvivabil?=
 =?utf-8?q?ity=3A_Skip_i2c-functionality_without_Xe_I2C_device_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: himanshu.girotra@intel.com
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 30 Dec 2026 14:10:01 -0000
Message-ID: <179863980130.73433.7542087578817962246@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261230132742.82197-1-himanshu.girotra@intel.com>
In-Reply-To: <20261230132742.82197-1-himanshu.girotra@intel.com>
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

--===============2553070406950721965==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/xe_survivability: Skip i2c-functionality without Xe I2C device (rev2)
URL   : https://patchwork.freedesktop.org/series/182942/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9266_BAT -> XEIGTPW_16401_BAT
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

  * IGT: IGT_9266 -> IGTPW_16401
  * Linux: xe-6453-78c966a2e7f0bd843a462099370be13a308bee17 -> xe-6458-08cb4d33168dce9d07adbd8244fada307b770585

  IGTPW_16401: 16401
  IGT_9266: 9266
  xe-6453-78c966a2e7f0bd843a462099370be13a308bee17: 78c966a2e7f0bd843a462099370be13a308bee17
  xe-6458-08cb4d33168dce9d07adbd8244fada307b770585: 08cb4d33168dce9d07adbd8244fada307b770585

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16401/index.html

--===============2553070406950721965==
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
<tr><td><b>Series:</b></td><td>tests/intel/xe_survivability: Skip i2c-functionality without Xe I2C device (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182942/">https://patchwork.freedesktop.org/series/182942/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16401/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16401/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9266_BAT -&gt; XEIGTPW_16401_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9266 -&gt; IGTPW_16401</li>
<li>Linux: xe-6453-78c966a2e7f0bd843a462099370be13a308bee17 -&gt; xe-6458-08cb4d33168dce9d07adbd8244fada307b770585</li>
</ul>
<p>IGTPW_16401: 16401<br />
  IGT_9266: 9266<br />
  xe-6453-78c966a2e7f0bd843a462099370be13a308bee17: 78c966a2e7f0bd843a462099370be13a308bee17<br />
  xe-6458-08cb4d33168dce9d07adbd8244fada307b770585: 08cb4d33168dce9d07adbd8244fada307b770585</p>

</body>
</html>

--===============2553070406950721965==--
