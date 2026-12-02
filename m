Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F4B606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:39:16 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0794E10FECA;
	Wed,  2 Dec 2026 07:39:16 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77A4C10E0F2;
 Wed,  2 Dec 2026 07:38:15 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5322748443896114423=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_tests/imagination=3A_Add_pa?=
 =?utf-8?q?dding_field_validation_test_for_IOCTLs?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Brajesh Gupta" <brajesh.gupta@imgtec.com>
Cc: igt-dev@lists.freedesktop.org
Date: Wed, 02 Dec 2026 07:38:15 -0000
Message-ID: <179619709548.23603.5165427979882581690@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
In-Reply-To: <20261202-padding_test-v1-0-250ffd4c6da2@imgtec.com>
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

--===============5322748443896114423==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: tests/imagination: Add padding field validation test for IOCTLs
URL   : https://patchwork.freedesktop.org/series/180230/
State : success

== Summary ==

CI Bug Log - changes from XEIGT_9221_BAT -> XEIGTPW_16251_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (14 -> 12)
------------------------------

  Missing    (2): bat-bmg-vm bat-ptl-vm 

Known issues
------------

  Here are the changes found in XEIGTPW_16251_BAT that come from known issues:

### IGT changes ###

#### Issues hit ####

  * igt@kms_force_connector_basic@force-edid:
    - bat-ptl-1:          [PASS][1] -> [SKIP][2] ([Intel XE#352]) +2 other tests skip
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-ptl-1/igt@kms_force_connector_basic@force-edid.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/bat-ptl-1/igt@kms_force_connector_basic@force-edid.html

  * igt@kms_hdmi_inject@inject-audio:
    - bat-ptl-1:          [PASS][3] -> [SKIP][4] ([Intel XE#2853])
   [3]: https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-ptl-1/igt@kms_hdmi_inject@inject-audio.html
   [4]: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/bat-ptl-1/igt@kms_hdmi_inject@inject-audio.html

  
  [Intel XE#2853]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2853
  [Intel XE#352]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/352


Build changes
-------------

  * IGT: IGT_9221 -> IGTPW_16251
  * Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -> xe-6276-51fc35d2a44b7a10d2cc97e229b8d2c8f737f337

  IGTPW_16251: 16251
  IGT_9221: 9221
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116
  xe-6276-51fc35d2a44b7a10d2cc97e229b8d2c8f737f337: 51fc35d2a44b7a10d2cc97e229b8d2c8f737f337

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/index.html

--===============5322748443896114423==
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
<tr><td><b>Series:</b></td><td>tests/imagination: Add padding field validation test for IOCTLs</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180230/">https://patchwork.freedesktop.org/series/180230/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from XEIGT_9221_BAT -&gt; XEIGTPW_16251_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (14 -&gt; 12)</h2>
<p>Missing    (2): bat-bmg-vm bat-ptl-vm </p>
<h2>Known issues</h2>
<p>Here are the changes found in XEIGTPW_16251_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Issues hit</h4>
<ul>
<li>
<p>igt@kms_force_connector_basic@force-edid:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-ptl-1/igt@kms_force_connector_basic@force-edid.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/bat-ptl-1/igt@kms_force_connector_basic@force-edid.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/352">Intel XE#352</a>) +2 other tests skip</li>
</ul>
</li>
<li>
<p>igt@kms_hdmi_inject@inject-audio:</p>
<ul>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGT_9221/bat-ptl-1/igt@kms_hdmi_inject@inject-audio.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/IGTPW_16251/bat-ptl-1/igt@kms_hdmi_inject@inject-audio.html">SKIP</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/2853">Intel XE#2853</a>)</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9221 -&gt; IGTPW_16251</li>
<li>Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -&gt; xe-6276-51fc35d2a44b7a10d2cc97e229b8d2c8f737f337</li>
</ul>
<p>IGTPW_16251: 16251<br />
  IGT_9221: 9221<br />
  xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116<br />
  xe-6276-51fc35d2a44b7a10d2cc97e229b8d2c8f737f337: 51fc35d2a44b7a10d2cc97e229b8d2c8f737f337</p>

</body>
</html>

--===============5322748443896114423==--
