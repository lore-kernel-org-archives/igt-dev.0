Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14BF6606A322
	for <igt-dev@archiver.kernel.org>; Sat,  5 Dec 2026 02:31:09 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B9E6D10E249;
	Sat,  5 Dec 2026 02:31:08 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 524E610E097;
 Sat,  5 Dec 2026 02:30:06 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============6962434323479839791=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_series_starting_with_=5Bv3?=
 =?utf-8?q?=2Ci-g-t=2C1/2=5D_lib/xe=5Fgt=3A_Add_function_to_toggle_efficient?=
 =?utf-8?q?_freq?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Vinay Belgaumkar" <vinay.belgaumkar@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Sat, 05 Dec 2026 02:30:06 -0000
Message-ID: <179643780632.45883.4203980516411838126@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
In-Reply-To: <20261204010304.2453454-3-vinay.belgaumkar@intel.com>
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

--===============6962434323479839791==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: series starting with [v3,i-g-t,1/2] lib/xe_gt: Add function to toggle efficient freq
URL   : https://patchwork.freedesktop.org/series/180486/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9228_BAT -> XEIGTPW_16267_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (13 -> 12)
------------------------------

  Missing    (1): bat-wcl-1 


Changes
-------

  No changes found


Build changes
-------------

  * IGT: IGT_9228 -> IGTPW_16267
  * Linux: xe-6300-abdce4d362f3afbd89257034cb82d284112bab2d -> xe-6302-5a3f33f625394c8c075d93226cc6d71c25985615

  IGTPW_16267: 16267
  IGT_9228: 9228
  xe-6300-abdce4d362f3afbd89257034cb82d284112bab2d: abdce4d362f3afbd89257034cb82d284112bab2d
  xe-6302-5a3f33f625394c8c075d93226cc6d71c25985615: 5a3f33f625394c8c075d93226cc6d71c25985615

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16267/index.html

--===============6962434323479839791==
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
<tr><td><b>Series:</b></td><td>series starting with [v3,i-g-t,1/2] lib/xe_gt: Add function to toggle efficient freq</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180486/">https://patchwork.freedesktop.org/series/180486/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16267/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16267/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9228_BAT -&gt; XEIGTPW_16267_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (13 -&gt; 12)</h2>
<p>Missing    (1): bat-wcl-1 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9228 -&gt; IGTPW_16267</li>
<li>Linux: xe-6300-abdce4d362f3afbd89257034cb82d284112bab2d -&gt; xe-6302-5a3f33f625394c8c075d93226cc6d71c25985615</li>
</ul>
<p>IGTPW_16267: 16267<br />
  IGT_9228: 9228<br />
  xe-6300-abdce4d362f3afbd89257034cb82d284112bab2d: abdce4d362f3afbd89257034cb82d284112bab2d<br />
  xe-6302-5a3f33f625394c8c075d93226cc6d71c25985615: 5a3f33f625394c8c075d93226cc6d71c25985615</p>

</body>
</html>

--===============6962434323479839791==--
