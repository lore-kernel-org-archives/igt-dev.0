Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A4E606A32E
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 19:40:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6AE18113A51;
	Fri, 18 Dec 2026 19:40:49 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 56B5D113A4B;
 Fri, 18 Dec 2026 19:39:42 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============3834611277803865083=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_i915=2ECI=2EBAT=3A_failure_for_Enable_kms=5Fflip=5Ftilin?=
 =?utf-8?q?g_on_non-Intel_drivers_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Mark Yacoub" <markyacoub@google.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 18 Dec 2026 19:39:42 -0000
Message-ID: <179762278235.33253.6394247035959356552@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261218162705.981179-1-markyacoub@google.com>
In-Reply-To: <20261218162705.981179-1-markyacoub@google.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3834611277803865083==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: Enable kms_flip_tiling on non-Intel drivers (rev2)
URL   : https://patchwork.freedesktop.org/series/182062/
State : failure

== Summary ==

CI Bug Log - changes from IGT_9252 -> IGTPW_16363
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with IGTPW_16363 absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in IGTPW_16363, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/index.html

Participating hosts (40 -> 39)
------------------------------

  Missing    (1): bat-dg2-13 

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in IGTPW_16363:

### IGT changes ###

#### Possible regressions ####

  * igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3:
    - bat-adlp-6:         [PASS][1] -> [FAIL][2] +2 other tests fail
   [1]: https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9252/bat-adlp-6/igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3.html
   [2]: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/bat-adlp-6/igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3.html

  


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9252 -> IGTPW_16363

  CI-20190529: 20190529
  CI_DRM_19778: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16363: 16363
  IGT_9252: 9252

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/index.html

--===============3834611277803865083==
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
<tr><td><b>Series:</b></td><td>Enable kms_flip_tiling on non-Intel drivers (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/182062/">https://patchwork.freedesktop.org/series/182062/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9252 -&gt; IGTPW_16363</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with IGTPW_16363 absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in IGTPW_16363, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/index.html</p>
<h2>Participating hosts (40 -&gt; 39)</h2>
<p>Missing    (1): bat-dg2-13 </p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in IGTPW_16363:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3:<ul>
<li>bat-adlp-6:         <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGT_9252/bat-adlp-6/igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16363/bat-adlp-6/igt@kms_pipe_crc_basic@read-crc-frame-sequence@pipe-c-dp-3.html">FAIL</a> +2 other tests fail</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9252 -&gt; IGTPW_16363</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19778: cb2f7cec5e776a3cfa233bf356d359cd9f798ea8 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16363: 16363<br />
  IGT_9252: 9252</p>

</body>
</html>

--===============3834611277803865083==--
