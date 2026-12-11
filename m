Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E0E3606A329
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 17:07:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA6C410EE4C;
	Fri, 11 Dec 2026 17:07:52 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5627910EE4C;
 Fri, 11 Dec 2026 17:06:52 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7974253471020368642=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_i915=2ECI=2EBAT=3A_success_for_lib/gpgpu=3A_Core_library?=
 =?utf-8?q?_fixes_and_improvements?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Andrzej Hajda" <andrzej.hajda@intel.com>
Cc: igt-dev@lists.freedesktop.org
Date: Fri, 11 Dec 2026 17:06:52 -0000
Message-ID: <179700881234.9962.16351681180922058655@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
In-Reply-To: <20261211-xe3p_lib_changes-v1-0-93a5a8f34274@intel.com>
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

--===============7974253471020368642==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: lib/gpgpu: Core library fixes and improvements
URL   : https://patchwork.freedesktop.org/series/181260/
State : success

== Summary ==

CI Bug Log - changes from IGT_9236 -> IGTPW_16308
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16308/index.html

Participating hosts (40 -> 38)
------------------------------

  Missing    (2): bat-dg2-13 bat-rpls-4 


Changes
-------

  No changes found


Build changes
-------------

  * CI: CI-20190529 -> None
  * IGT: IGT_9236 -> IGTPW_16308
  * Linux: CI_DRM_19721 -> CI_DRM_19722

  CI-20190529: 20190529
  CI_DRM_19721: 84809ed2c661f63bfb532ed879e882234ff70740 @ git://anongit.freedesktop.org/gfx-ci/linux
  CI_DRM_19722: 45ae4867a164093be3c14b5840f01bb833481f83 @ git://anongit.freedesktop.org/gfx-ci/linux
  IGTPW_16308: 16308
  IGT_9236: 9236

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16308/index.html

--===============7974253471020368642==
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
<tr><td><b>Series:</b></td><td>lib/gpgpu: Core library fixes and improvements</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181260/">https://patchwork.freedesktop.org/series/181260/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16308/index.html">https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16308/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from IGT_9236 -&gt; IGTPW_16308</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<p>External URL: https://intel-gfx-ci.01.org/tree/drm-tip/IGTPW_16308/index.html</p>
<h2>Participating hosts (40 -&gt; 38)</h2>
<p>Missing    (2): bat-dg2-13 bat-rpls-4 </p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>CI: CI-20190529 -&gt; None</li>
<li>IGT: IGT_9236 -&gt; IGTPW_16308</li>
<li>Linux: CI_DRM_19721 -&gt; CI_DRM_19722</li>
</ul>
<p>CI-20190529: 20190529<br />
  CI_DRM_19721: 84809ed2c661f63bfb532ed879e882234ff70740 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  CI_DRM_19722: 45ae4867a164093be3c14b5840f01bb833481f83 @ git://anongit.freedesktop.org/gfx-ci/linux<br />
  IGTPW_16308: 16308<br />
  IGT_9236: 9236</p>

</body>
</html>

--===============7974253471020368642==--
