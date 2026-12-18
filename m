Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 305AA606A68D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:40:15 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D25E410F038;
	Fri, 18 Dec 2026 08:40:14 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A8B4112EE7;
 Fri, 18 Dec 2026 08:39:09 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============4870073441445269886=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/intel/kms=5Fpsr=3A_Se?=
 =?utf-8?q?t_operation_for_cursor_plane_subtests?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "B, Jeevan" <jeevan.b@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 08:39:09 -0000
Message-ID: <179758314942.27365.12121688435045499589@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218050531.1172083-1-jeevan.b@intel.com>
In-Reply-To: <20261218050531.1172083-1-jeevan.b@intel.com>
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

--===============4870073441445269886==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/intel/kms_psr: Set operation for cursor plane subtests
URL   : https://patchwork.freedesktop.org/series/182102/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9250_BAT -> XEIGTPW_16356_BAT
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

  * IGT: IGT_9250 -> IGTPW_16356
  * Linux: xe-6404-e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1 -> xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e

  IGTPW_16356: cb94de6b61351c4c2cf76aa3c46d8d1a738d91ae @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
  IGT_9250: 9250
  xe-6404-e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1: e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16356/index.html

--===============4870073441445269886==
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
<tr><td><b>Series:</b></td><td>tests/intel/kms_psr: Set operation for cursor plane subtests</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182102/">https://patchwork.freedesktop.org/series/182102/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16356/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16356/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9250_BAT -&gt; XEIGTPW_16356_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9250 -&gt; IGTPW_16356</li>
<li>Linux: xe-6404-e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1 -&gt; xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e</li>
</ul>
<p>IGTPW_16356: cb94de6b61351c4c2cf76aa3c46d8d1a738d91ae @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git<br />
  IGT_9250: 9250<br />
  xe-6404-e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1: e4cd7d8ea6f5b421039ece7b6939a1e46ee354c1<br />
  xe-6407-3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e: 3b9aec84e18bfe9b1749ba9e9e3aa390c486fe5e</p>

</body>
</html>

--===============4870073441445269886==--
