Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6570F606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 14:22:25 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB4E910E511;
	Fri, 18 Dec 2026 14:22:24 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 17D0D10E511;
 Fri, 18 Dec 2026 14:21:19 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0754310418055397420=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/kms=5Fpsr2=5Fsf?=
 =?utf-8?q?=3A_Compare_display_version=2C_not_devid?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Jeevan B" <jeevan.b@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 14:21:19 -0000
Message-ID: <179760367908.30563.184306556275580242@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218052553.1183173-1-jeevan.b@intel.com>
In-Reply-To: <20261218052553.1183173-1-jeevan.b@intel.com>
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

--===============0754310418055397420==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/kms_psr2_sf: Compare display version, not devid
URL   : https://patchwork.freedesktop.org/series/182106/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9251_BAT -> XEIGTPW_16357_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 14)
------------------------------

  Missing    (1): bat-wcl-1 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9251 -> IGTPW_16357
  * Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -> xe-6408-256a588fc338fd97806e00c44a33cab97e837c24

  IGTPW_16357: 16357
  IGT_9251: 9251
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e
  xe-6408-256a588fc338fd97806e00c44a33cab97e837c24: 256a588fc338fd97806e00c44a33cab97e837c24

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16357/index.html

--===============0754310418055397420==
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
<tr><td><b>Series:</b></td><td>tests/intel/kms_psr2_sf: Compare display version, not devid</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182106/">https://patchwork.freedesktop.org/series/182106/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16357/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16357/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9251_BAT -&gt; XEIGTPW_16357_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 14)</h2>
<p>Missing    (1): bat-wcl-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9251 -&gt; IGTPW_16357</li>
<li>Linux: xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e -&gt; xe-6408-256a588fc338fd97806e00c44a33cab97e837c24</li>
</ul>
<p>IGTPW_16357: 16357<br />
  IGT_9251: 9251<br />
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e<br />
  xe-6408-256a588fc338fd97806e00c44a33cab97e837c24: 256a588fc338fd97806e00c44a33cab97e837c24</p>

</body>
</html>

--===============0754310418055397420==--
