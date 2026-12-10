Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB8A606A33A
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dyVAn/IW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F53D1128C4;
	Thu, 10 Dec 2026 12:23:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 119C910E2CA
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:19:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796905147; x=1828441147;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=lbJbVYxly8X6+2s1sCj2J9rd57ylDclQbjo1OoYc9zw=;
 b=dyVAn/IWEGyrpl4YMLl6bUsaxEbMqcEOpfTHNDLiCedRkVHV+D6cZPCQ
 ONZPJakWYK4xcokM6y0LR0o7UWdtWVHao6O8iTyA+HOSwUJHpFPdNLCZ4
 Ejy6q8ujnj2TbG9urmYQqPf5TTIsgDTm3ASu59+p7OBf8rwjKCGIGb3dI
 p7SB37v7PGMSEoUPrKhJLI8Pv5/Lnfg5/ej1eayIRt/zG5OzxAzFckww+
 TskuUjveK0IHQr+OZ8mW+uOQdXlY/3v1J31WOE2GiivtUSa1vPebmeQJ2
 axZSR7ppUaaONzda+nGCQI1oVK3vXxQNx9m+Dk2gCpW/3fWhlb0J2DSHc Q==;
X-CSE-ConnectionGUID: cofEu9ZqSByiHAoxeapcIg==
X-CSE-MsgGUID: Tp0rwtBPQ7iRexIF5SNKDg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5821502"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5821502"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:06 -0800
X-CSE-ConnectionGUID: sfwcehCUTOeDgklZMEiWOw==
X-CSE-MsgGUID: bwvpMbZ6QgGxL9g/E+BVTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15598715"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:19:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:19:05 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.53) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:19:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jhzuoQYR1AzlrWcr9815WdWoTtYIzhrBzjSNVauxr4r8kTkJ1aXFO96x7iUnuYP1F70TlBtljJVRrvILZR55l7C/qmtl8cTi/paryNGyycQH9aprAiwTmS/5r1znysO9kXVvV5245J3ft+fJ2c+Y4C474YNIUEhAzIxnVLrSkazxGpa42ucaq4u4wD9Z1SR7AMpA+5huA28goWxSaqvJZKYL0uvATDcHZOq4+TV717GcF0+ruENZcwPz8JNI5Si0iG8zZdl+bmouPHvS0yT73oBuPl8JzBKCpZTKUU77nv4Alx/MEeGwyv2GJJZhp8ArCubjaKf9NZoy8TqXdwo9IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lbJbVYxly8X6+2s1sCj2J9rd57ylDclQbjo1OoYc9zw=;
 b=tIiaW85pfFXBlLg8AlbR2pHRY+JSXiz7oQi4OvdoBQyXhj1cY0XaTf1GaF/Ubcju51ygZGgh+jU4WVG4lRdR/xkKqQgCVf+yXd7IK0mKtxHDSy1tbkCZ73WR7hB20Cn7Vv1AHGWSK478A2Tj2eOenPmygYvHhUsRJKarJqXp/qsK+YKSSbwmQifCeYtqQ0dlu7yMwQSS0TLnff39qPJ6OoESjUw91tQ4kD6WmOrv5KT7w+CYPXp5W1iadGtJKf6bHdnqbwZ9fNhtER0BAGZIvRn42NOeT6t+klAueC/yrAaSIf9nNExaFf2uho0dtjUmt8asnSTRQfP94fC/EEz4KQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16) by DS6PR11MB9895.namprd11.prod.outlook.com
 (2603:10b6:8:460::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 12:19:03 +0000
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52]) by IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:19:03 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v2 3/3] Use ARRAY_SIZE() instead of open-coded sizeof(a)
 / sizeof(a[0])
Date: Thu, 10 Dec 2026 13:19:07 +0100
Message-ID: <740f29536f1ca6b8f17f588d0d2c15e5ece1d3d5.1796904868.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796904868.git.sebastian.brzezinka@intel.com>
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VIUP296CA0058.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:337::15) To IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB787425:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: dd403859-ace7-43c1-58d8-08df56b7c6f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|6133799003|261009220027099003|261009223327099003|261009221227099003|261009223027099003|261021123027099003|261009221727099003|3023799007|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261022075727099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 8sjMavYJny7DoFRvjGUPt6plapysbGgMS5yJgBNRkU1fvSgdLaVHZdqkxExTLd+hqCgzBOe+3GMn89DEuyV2n16FBqrb/bAAPdJg4M0kTWWlAtMOkx5t7uriyvVlMajeb4dT+mfYhaoG5suAfeLzHkIgAon/viiuHw8enijvoa4voaIFeuvMK+d8hP+qNiMMjMBvNpY8SibdBbMJHNtPihHR2VL0kdgktcKrmiJdE8N9t5t13pcudmSyjTM5CBz1YiI9bQL7F7W8kJZ37w9um/nitragqGRGa/Fv3yfSIZd3XB/K7HGylhsEz3MLebEAdJdck9nz4kOEflgvD31IuavnNY5rHDpWA8yh0q17+UTEWXBjaBWcPcUM4o7YC0Sa7o4kFkJBU8eBbTtDj8Ip2aeNxRMJ4vsdkoyA1tTBdBSOcIROAH1B7f13tpVID5UqS8U1ZIPHOSyYdCPm2PHklz/RyD5sCzX1fDbZj63ijKknZIQbwLkWF1TPzjXivNyX2f42k3+bip8NKnbV25NgT+ZkkkTa6oNIeYreUaOXOMQY/RebsWXaiO8vSXswWwurdtvmHSVfbbeCc/b4dBfMdXNhUYyrH1kJ2CfQyvbz2+iRc+MA3gcC4K+NSavdSt0W2pCsEtB5TITPPhYVq1JvPXByrv0/lM8Y/AYXkzbErzo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB787425.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(6133799003)(261009220027099003)(261009223327099003)(261009221227099003)(261009223027099003)(261021123027099003)(261009221727099003)(3023799007)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261022075727099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?UhhFjh295FqDDv8qjOka9e7jEZScPgSY/1ojCUpFnCcTHGRD9wZ5AJM1Lvtd?=
 =?us-ascii?Q?BhJf2UEgNHIJhAAbbQ4bLC8YZ+y/17RmNbFsDzSi58v/Uc8VViesqZpLqlJ+?=
 =?us-ascii?Q?JnWxTGKsjrpmRn1qNQzBOSSAdRdFjGhCgrMPMGBX4okKH2x8itxks9IqFq61?=
 =?us-ascii?Q?zLC5csrQVcxgV5dghmB6EgyAxZZvWjUYVtCVC3nPpffR6FeAwj8LScqJ9IWl?=
 =?us-ascii?Q?gr4dkETGr+zX/R4JddIDr6YebsHnd+0bYoXPgBjxMwuoyMK3zmpS441e7RBK?=
 =?us-ascii?Q?YYQf5DBBv1Z9eLdp7Q94uDNFCgpx3ilebH6WKrHSQv+6wT0T0QNsoon2qIld?=
 =?us-ascii?Q?pRp3m0GdAhRHQ9wfsKxiOGX1BibzQvPxALZySIykXsXiqtbHqyJ3DMjYEAVO?=
 =?us-ascii?Q?0umK/elrtQiuZtH4guPD6KeebvL1eJ6OPjQsaSB2AzamBBeQUlnRmhXg1H+K?=
 =?us-ascii?Q?tM0QijfYfv9oU1dje09tuxz+pIrBhIe/Zd2geaMWXIx3Nb/cuBBxGclyWOW0?=
 =?us-ascii?Q?Nwnl7Fllq7ZQcxZgmgLewlcWVx/MYYwYxGPEOn76ZbJ3Yd7H2xS8tdx2IXkl?=
 =?us-ascii?Q?2PgHdgu5yQVBcDah9vs2f4fTjC4xAJeWyhK3nX21OdnYIDubiHMrt8kWFaiL?=
 =?us-ascii?Q?mVQMC6ll8aXRdL08Y+9EyFaYUeL5so6qubr38e8eqcUko2jmGbJtSvo2x/Et?=
 =?us-ascii?Q?OkSNLjR6noU2N/JNHgF8lP+XhAZtM0b+8R/JdF70++AmfPrrpdcgQyJkZUWu?=
 =?us-ascii?Q?fc5KM1yiol+DTwJU7/zJ+YzGJL3Dt7JukkruQSG5rSEbnSzLB/wtslif7IGM?=
 =?us-ascii?Q?wYt/HIGSz/H3HmXD8osWM0yNRlZvdTv58BcdJQFfM997fyBpqbuhcgbCCOLP?=
 =?us-ascii?Q?lg4q3RrUmLTcZuNHQX/kMfFp++2nglSOk2B5JL7FbSGeD9/VcMBb0X8UywoB?=
 =?us-ascii?Q?AYUyW5tKBqk01P0v48XCYIldzNPKjcT9zw9/tcq6I2x8h6XhwkWngTICCVTq?=
 =?us-ascii?Q?t6rdlg56wLJLwD5LyZEL0s0nKtiyP/DuDVBIzWgasD3Y23Q9Gy9fT1jPOlcb?=
 =?us-ascii?Q?0Ob6QhFVha+J8SEQKL/OlhuUKaTkQENWLiU/aRdi21iAYffBaHM4KGJNTggZ?=
 =?us-ascii?Q?ZHzKzDVnPhQ5AOpBe3qb7UqBqSHxdEwVe9XnI7YvmR5KXtEotcwLC2XSZINT?=
 =?us-ascii?Q?2auKBTcaQxLsG2LO/deTYIVUk4mzcFZqFy7cDhCcdkgCl8AF7DtK8vPwPwVJ?=
 =?us-ascii?Q?yYYccmQpcWwHnF/cCYjdZ75n9+guwMz/0cFy6AF4o3EuEaaDXF0vTU1bUpti?=
 =?us-ascii?Q?nzSDI31ANIYsDUryATMT7BJSafbp6oItgF5ij9qLAjj30b5XJB8kveGMYfkg?=
 =?us-ascii?Q?1lJbCMM0z+TLzlf0irkSkGqvd0h+bmwRBcBIftIHj0OOhlLmzCbfue7OKYY6?=
 =?us-ascii?Q?4lhr/ePAP424Es2rsVIQU3Pf92+XwJNBOogSDJZlKBMOT6HDQv1+q2wMDwef?=
 =?us-ascii?Q?lylwUUUXgCCNqx32GRpcL33tHuxGOUIfF+cR0c29PoIKSTU1rYmYL+TxJjK9?=
 =?us-ascii?Q?yP58oVFvyliTIk+egrwmjVnd452+JyDip/0fhUpuNHvFLcXQslM9rkCuJvsB?=
 =?us-ascii?Q?dvDGRoACfMpWUocxgjsjyS8XPIjTMMP9HwLImE7lYcVN+fdiG/ZTLTmlvY5P?=
 =?us-ascii?Q?Xhfnh0EyJRf+zc+pD5ZdNoOo7lNwOc8vMjg1wMnudVGY0Fc1pTNk0swQ2woa?=
 =?us-ascii?Q?xL+/CDeV11M5hfFQXdw76AEAolFrh2M=3D?=
X-Exchange-RoutingPolicyChecked: eCCbEKR1Q4hsv3801OGwnEt5TJ0dykvuBSDIgERs57FCPVWy7ClPqiySmfDmt30aeF96gzpxT4QzydfBZS865QQCQbuqI5yv5uzVBFqtIjl/bmnyEfGLreZ/5ss7khG/1Q7HVXRbdBhPOardWML6E03bghV6bdIjM1hg/fl55wKDaNZtjCtnDmrq9V4y6zkCzUAiLtSkkiOzzsDQViLqNhicmOQ0NTus9jDwkKLjHkMwC6beDrHMkGHP2LYv4LtHxRoQpvmM1RbOXlsyzF5aXsKybdHCemEbxa+2Xb5yp9fQWAqyiyBPUqhqcpSaEQIuH0ODZnhTsn/Iiv+p8SXNkQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: dd403859-ace7-43c1-58d8-08df56b7c6f6
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB787425.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:19:02.9075 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ts5DIg9jZHdRumyg83B54s8NE6sQejyiN04yWmCSs7Cn/Co67Cf5Ddikd5znvnbuT33dReozynZpd1uS49W3bSturUPAtiH4uh8WCQl2cws=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
X-OriginatorOrg: intel.com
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
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace  array element count with the ARRAY_SIZE() helper from
igt_macros.h, and include that header where it was not yet included.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 benchmarks/gem_userptr_benchmark.c        | 9 +++++----
 lib/i915/intel_decode.c                   | 6 +++---
 lib/igt_infoframe.c                       | 5 +++--
 lib/tests/igt_audio.c                     | 3 ++-
 lib/tests/igt_hook.c                      | 3 ++-
 lib/tests/igt_hook_integration.c          | 5 +++--
 runner/resultgen.c                        | 3 ++-
 tests/amdgpu/amd_vrr_range.c              | 3 ++-
 tests/chamelium/kms_chamelium_audio.c     | 3 ++-
 tests/intel/gem_eio.c                     | 2 +-
 tests/intel/kms_busy.c                    | 2 +-
 tests/intel/prime_mmap.c                  | 2 +-
 tests/intel/xe_exec_queue_property.c      | 3 ++-
 tests/intel/xe_sysfs_preempt_timeout.c    | 2 +-
 tests/intel/xe_sysfs_scheduler.c          | 3 ++-
 tests/intel/xe_sysfs_timeslice_duration.c | 2 +-
 tests/kms_flip.c                          | 7 ++++---
 tools/dpcd_reg.c                          | 4 +++-
 tools/intel_vbt_decode.c                  | 4 ++--
 19 files changed, 42 insertions(+), 29 deletions(-)

diff --git a/benchmarks/gem_userptr_benchmark.c b/benchmarks/gem_userptr_benchmark.c
index 30472d26f..cba7b414f 100644
--- a/benchmarks/gem_userptr_benchmark.c
+++ b/benchmarks/gem_userptr_benchmark.c
@@ -46,6 +46,7 @@
 
 #include "drm.h"
 #include "i915_drm.h"
+#include "igt_macros.h"
 
 #include "drmtest.h"
 #include "intel_batchbuffer.h"
@@ -310,7 +311,7 @@ static void do_impact_tests(unsigned int n, const char *pfix, const char *pfix2,
 
 static void test_impact_overlap(int fd, const char *prefix)
 {
-	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
+	unsigned int total = ARRAY_SIZE(nr_bos);
 	unsigned int subtest, i;
 	uint32_t handles[nr_bos[total-1]];
 	void *block = NULL;
@@ -348,7 +349,7 @@ static void test_impact_overlap(int fd, const char *prefix)
 
 static void test_impact(int fd, const char *prefix)
 {
-	unsigned int total = sizeof(nr_bos) / sizeof(nr_bos[0]);
+	unsigned int total = ARRAY_SIZE(nr_bos);
 	unsigned int subtest, i;
 	uint32_t handles[nr_bos[total-1]];
 	void *ptr;
@@ -405,8 +406,8 @@ static void test_multiple(int fd, unsigned int batch, int random)
 	int i;
 	unsigned long map_size = batch * BO_SIZE + PAGE_SIZE - 1;
 
-	assert(batch < (sizeof(handles) / sizeof(handles[0])));
-	assert(batch < (sizeof(map) / sizeof(map[0])));
+	assert(batch < ARRAY_SIZE(handles));
+	assert(batch < ARRAY_SIZE(map));
 
 	ptr = mmap(NULL, map_size, PROT_READ | PROT_WRITE,
 			MAP_ANONYMOUS | MAP_PRIVATE, -1, 0);
diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
index 330174b58..b720616bb 100644
--- a/lib/i915/intel_decode.c
+++ b/lib/i915/intel_decode.c
@@ -258,7 +258,7 @@ decode_mi(struct intel_decode *ctx)
 	}, *opcode_mi = NULL;
 
 	/* check instruction length */
-	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
+	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
 	     opcode++) {
 		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
 			len = 1;
@@ -348,7 +348,7 @@ decode_mi(struct intel_decode *ctx)
 		return len;
 	}
 
-	for (opcode = 0; opcode < sizeof(opcodes_mi) / sizeof(opcodes_mi[0]);
+	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_mi);
 	     opcode++) {
 		if ((data[0] & 0x1f800000) >> 23 == opcodes_mi[opcode].opcode) {
 			unsigned int i;
@@ -552,7 +552,7 @@ decode_2d(struct intel_decode *ctx)
 		return len;
 	}
 
-	for (opcode = 0; opcode < sizeof(opcodes_2d) / sizeof(opcodes_2d[0]);
+	for (opcode = 0; opcode < ARRAY_SIZE(opcodes_2d);
 	     opcode++) {
 		if ((data[0] & 0x1fc00000) >> 22 == opcodes_2d[opcode].opcode) {
 			unsigned int i;
diff --git a/lib/igt_infoframe.c b/lib/igt_infoframe.c
index 2e14fe70b..36fc06126 100644
--- a/lib/igt_infoframe.c
+++ b/lib/igt_infoframe.c
@@ -24,6 +24,7 @@
  */
 
 #include "config.h"
+#include "igt_macros.h"
 
 #include <string.h>
 
@@ -51,7 +52,7 @@ static const int sampling_freqs[] = {
 	192000,
 };
 
-static const size_t sampling_freqs_len = sizeof(sampling_freqs) / sizeof(sampling_freqs[0]);
+static const size_t sampling_freqs_len = ARRAY_SIZE(sampling_freqs);
 
 static const int sample_sizes[] = {
 	-1, /* refer to stream header */
@@ -60,7 +61,7 @@ static const int sample_sizes[] = {
 	24,
 };
 
-static const size_t sample_sizes_len = sizeof(sample_sizes) / sizeof(sample_sizes[0]);
+static const size_t sample_sizes_len = ARRAY_SIZE(sample_sizes);
 
 bool infoframe_avi_parse(struct infoframe_avi *infoframe, int version,
 			 const uint8_t *buf, size_t buf_size)
diff --git a/lib/tests/igt_audio.c b/lib/tests/igt_audio.c
index e57449856..ad7ebcbd5 100644
--- a/lib/tests/igt_audio.c
+++ b/lib/tests/igt_audio.c
@@ -24,6 +24,7 @@
  */
 
 #include "config.h"
+#include "igt_macros.h"
 
 #include <stdlib.h>
 
@@ -38,7 +39,7 @@
 
 static const int test_freqs[] = { 300, 700, 5000 };
 
-static const size_t test_freqs_len = sizeof(test_freqs) / sizeof(test_freqs[0]);
+static const size_t test_freqs_len = ARRAY_SIZE(test_freqs);
 
 #define TEST_EXTRA_FREQ 500
 
diff --git a/lib/tests/igt_hook.c b/lib/tests/igt_hook.c
index 0328c3a3c..5f6b6fc31 100644
--- a/lib/tests/igt_hook.c
+++ b/lib/tests/igt_hook.c
@@ -9,6 +9,7 @@
 
 #include "igt_core.h"
 #include "igt_hook.h"
+#include "igt_macros.h"
 
 static const char *env_var_names[] = {
 	"IGT_HOOK_EVENT",
@@ -20,7 +21,7 @@ static const char *env_var_names[] = {
 	"IGT_HOOK_RESULT",
 };
 
-#define num_env_vars (sizeof(env_var_names) / sizeof(env_var_names[0]))
+#define num_env_vars ARRAY_SIZE(env_var_names)
 
 static int env_var_name_lookup(char *line)
 {
diff --git a/lib/tests/igt_hook_integration.c b/lib/tests/igt_hook_integration.c
index 3b35065ab..6d8778f81 100644
--- a/lib/tests/igt_hook_integration.c
+++ b/lib/tests/igt_hook_integration.c
@@ -9,6 +9,7 @@
 #include <string.h>
 
 #include "igt_core.h"
+#include "igt_macros.h"
 
 #include "igt_tests_common.h"
 
@@ -49,7 +50,7 @@ const char *pre_subtest_b_env[] = SUBTEST_ENV("pre-subtest", "b", "");
 const char *post_subtest_b_env[] = SUBTEST_ENV("post-subtest", "b", "SUCCESS");
 const char *post_test_env[] = TEST_ENV("post-test", "FAIL");
 
-#define num_env_vars (sizeof(pre_test_env) / sizeof(pre_test_env[0]))
+#define num_env_vars ARRAY_SIZE(pre_test_env)
 
 static void set_fake_argv(const char *arg0, ...)
 {
@@ -64,7 +65,7 @@ static void set_fake_argv(const char *arg0, ...)
 
 	for (arg = arg0; arg != NULL; arg = va_arg(ap, typeof(arg))) {
 		internal_assert(buf_size + strlen(arg) < sizeof(fake_argv_buffer));
-		internal_assert((size_t)fake_argc < sizeof(fake_argv) / sizeof(fake_argv[0]));
+		internal_assert((size_t)fake_argc < ARRAY_SIZE(fake_argv));
 
 		strcpy(fake_argv_buffer + buf_size, arg);
 		fake_argv[fake_argc++] = fake_argv_buffer + buf_size;
diff --git a/runner/resultgen.c b/runner/resultgen.c
index 94cdd0e2e..f399a5885 100644
--- a/runner/resultgen.c
+++ b/runner/resultgen.c
@@ -15,6 +15,7 @@
 
 #include "igt_aux.h"
 #include "igt_core.h"
+#include "igt_macros.h"
 #include "runnercomms.h"
 #include "resultgen.h"
 #include "settings.h"
@@ -180,7 +181,7 @@ static void parse_result_string(const char *resultstring, size_t len, const char
 	}
 
 	*result = NULL;
-	for (i = 0; i < (sizeof(resultmap) / sizeof(resultmap[0])); i++) {
+	for (i = 0; i < ARRAY_SIZE(resultmap); i++) {
 		if (!strncmp(resultstring, resultmap[i].output_str, wordlen)) {
 			*result = resultmap[i].result_str;
 			break;
diff --git a/tests/amdgpu/amd_vrr_range.c b/tests/amdgpu/amd_vrr_range.c
index 0312e22c2..83856393f 100644
--- a/tests/amdgpu/amd_vrr_range.c
+++ b/tests/amdgpu/amd_vrr_range.c
@@ -21,6 +21,7 @@
  */
 
 #include "igt.h"
+#include "igt_macros.h"
 #include "igt_sysfs.h"
 #include "igt_device.h"
 #include "igt_amd.h"
@@ -206,7 +207,7 @@ static int find_test_edid_index(uint32_t connector_type)
 {
 	int i;
 
-	for(i = 0; i < sizeof(edid_database)/sizeof(edid_database[0]); ++i) {
+	for (i = 0; i < ARRAY_SIZE(edid_database); ++i) {
 		if (edid_database[i].connector_type == connector_type) {
 			return i;
 		}
diff --git a/tests/chamelium/kms_chamelium_audio.c b/tests/chamelium/kms_chamelium_audio.c
index f091c034b..4aaa11386 100644
--- a/tests/chamelium/kms_chamelium_audio.c
+++ b/tests/chamelium/kms_chamelium_audio.c
@@ -34,6 +34,7 @@
 
 #include "igt_eld.h"
 #include "igt_infoframe.h"
+#include "igt_macros.h"
 #include "kms_chamelium_helper.h"
 
 /**
@@ -136,7 +137,7 @@ static const snd_pcm_format_t test_formats[] = {
 };
 
 static const size_t test_formats_count =
-	sizeof(test_formats) / sizeof(test_formats[0]);
+	ARRAY_SIZE(test_formats);
 
 static void audio_state_init(struct audio_state *state, chamelium_data_t *data,
 			     struct alsa *alsa, struct chamelium_port *port,
diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
index 81c9af101..9367b940c 100644
--- a/tests/intel/gem_eio.c
+++ b/tests/intel/gem_eio.c
@@ -1175,7 +1175,7 @@ int igt_main()
 		};
 		unsigned int i;
 
-		for (i = 0; i < sizeof(waits) / sizeof(waits[0]); i++) {
+		for (i = 0; i < ARRAY_SIZE(waits); i++) {
 			igt_subtest_f("wait-%s", waits[i].name)
 				test_wait(fd, 0, waits[i].wait);
 
diff --git a/tests/intel/kms_busy.c b/tests/intel/kms_busy.c
index a8eb4bf33..6d89b5aa8 100644
--- a/tests/intel/kms_busy.c
+++ b/tests/intel/kms_busy.c
@@ -535,7 +535,7 @@ int igt_main_args("e", NULL, help_str, opt_handler, NULL)
 		igt_disallow_hang(display.drm_fd, hang);
 	}
 
-	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
 		struct gem_engine_properties saved_gpu_timeouts[GEM_MAX_ENGINES];
 		int num_engines;
 
diff --git a/tests/intel/prime_mmap.c b/tests/intel/prime_mmap.c
index 3cd727ed7..240fbff8a 100644
--- a/tests/intel/prime_mmap.c
+++ b/tests/intel/prime_mmap.c
@@ -471,7 +471,7 @@ test_invalid_sync_flags(uint32_t region, uint64_t size)
 
 	igt_assert(__gem_create_in_memory_regions(fd, &handle, &size, region) == 0);
 	dma_buf_fd = prime_handle_to_fd(fd, handle);
-	for (i = 0; i < sizeof(invalid_flags) / sizeof(invalid_flags[0]); i++) {
+	for (i = 0; i < ARRAY_SIZE(invalid_flags); i++) {
 		memset(&sync, 0, sizeof(sync));
 		sync.flags = invalid_flags[i];
 
diff --git a/tests/intel/xe_exec_queue_property.c b/tests/intel/xe_exec_queue_property.c
index 31a2ec2a7..e51790581 100644
--- a/tests/intel/xe_exec_queue_property.c
+++ b/tests/intel/xe_exec_queue_property.c
@@ -31,6 +31,7 @@
 #include <sys/types.h>
 
 #include "igt.h"
+#include "igt_macros.h"
 #include "igt_sysfs.h"
 #include "lib/igt_syncobj.h"
 #include "lib/intel_reg.h"
@@ -219,7 +220,7 @@ int igt_main()
 
 	const char *property[][3] = { {"timeslice_duration_us", "timeslice_duration_min", "timeslice_duration_max"},
 	};
-	int count = sizeof(property) / sizeof(property[0]);
+	int count = ARRAY_SIZE(property);
 	bool has_sysfs;
 	int xe;
 	int gt;
diff --git a/tests/intel/xe_sysfs_preempt_timeout.c b/tests/intel/xe_sysfs_preempt_timeout.c
index d8d297803..08c9f5b29 100644
--- a/tests/intel/xe_sysfs_preempt_timeout.c
+++ b/tests/intel/xe_sysfs_preempt_timeout.c
@@ -186,7 +186,7 @@ int igt_main()
 	const char *property[][3] = { {"preempt_timeout_us",
 				       "preempt_timeout_min",
 				       "preempt_timeout_max"}, };
-	int count = sizeof(property) / sizeof(property[0]);
+	int count = ARRAY_SIZE(property);
 	int gt_count = 0;
 	int fd = -1, sys_fd, gt;
 	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
diff --git a/tests/intel/xe_sysfs_scheduler.c b/tests/intel/xe_sysfs_scheduler.c
index cbf25762a..edb6d6221 100644
--- a/tests/intel/xe_sysfs_scheduler.c
+++ b/tests/intel/xe_sysfs_scheduler.c
@@ -44,6 +44,7 @@
 #include <unistd.h>
 
 #include "igt.h"
+#include "igt_macros.h"
 #include "igt_sysfs.h"
 
 #include "xe_drm.h"
@@ -238,7 +239,7 @@ int igt_main()
 	};
 
 	unsigned int store[MAX_GTS][XE_MAX_ENGINE_INSTANCE][3][3];
-	int count = sizeof(property) / sizeof(property[0]);
+	int count = ARRAY_SIZE(property);
 	int gt_count = 0;
 	int xe = -1;
 	int sys_fd;
diff --git a/tests/intel/xe_sysfs_timeslice_duration.c b/tests/intel/xe_sysfs_timeslice_duration.c
index 661b4b747..187246bbe 100644
--- a/tests/intel/xe_sysfs_timeslice_duration.c
+++ b/tests/intel/xe_sysfs_timeslice_duration.c
@@ -162,7 +162,7 @@ int igt_main()
 	const char *property[][3] = { {"timeslice_duration_us",
 				       "timeslice_duration_min",
 				       "timeslice_duration_max"}, };
-	int count = sizeof(property) / sizeof(property[0]);
+	int count = ARRAY_SIZE(property);
 	int gt_count = 0;
 	int fd = -1, sys_fd, gt;
 	int engines_fd[MAX_GTS], gt_fd[MAX_GTS];
diff --git a/tests/kms_flip.c b/tests/kms_flip.c
index 103f16f65..2e52becd0 100755
--- a/tests/kms_flip.c
+++ b/tests/kms_flip.c
@@ -30,6 +30,7 @@
  */
 
 #include "config.h"
+#include "igt_macros.h"
 
 #include "igt.h"
 #include "i915/intel_drrs.h"
@@ -2169,7 +2170,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
 
 		if (should_skip_ts_checks()) {
 			igt_info("Skipping timestamp checks\n");
-			for (i = 0; i < sizeof(tests) / sizeof(tests[0]); i++)
+			for (i = 0; i < ARRAY_SIZE(tests); i++)
 				tests[i].flags &= ~(TEST_CHECK_TS | TEST_VBLANK_EXPIRED_SEQ);
 		}
 		max_dotclock = igt_get_max_dotclock(drm_fd);
@@ -2179,7 +2180,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
 	igt_subtest("nonblocking-read")
 		test_nonblocking_read(drm_fd);
 
-	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
 		igt_describe("Basic test for validating modeset, dpms and pageflips");
 		igt_subtest_with_dynamic_f("%s%s",
 			      tests[i].flags & TEST_BASIC ? "basic-" : "",
@@ -2195,7 +2196,7 @@ int igt_main_args("cep", NULL, help_str, opt_handler, NULL)
 	}
 
 	igt_fork_signal_helper();
-	for (i = 0; i < sizeof(tests) / sizeof (tests[0]); i++) {
+	for (i = 0; i < ARRAY_SIZE(tests); i++) {
 		/* relative blocking vblank waits that get constantly interrupt
 		 * take forver. So don't do them. */
 		if ((tests[i].flags & TEST_VBLANK_BLOCK) &&
diff --git a/tools/dpcd_reg.c b/tools/dpcd_reg.c
index 7d497e36a..12505efe7 100644
--- a/tools/dpcd_reg.c
+++ b/tools/dpcd_reg.c
@@ -36,6 +36,8 @@
 #include <limits.h>
 #include <stdbool.h>
 
+#include "igt_macros.h"
+
 #define MAX_DP_OFFSET	0xfffff
 #define DRM_AUX_MINORS	256
 
@@ -269,7 +271,7 @@ static int dpcd_dump(int fd)
 	size_t count;
 	int ret, i;
 
-	for (i = 0; i < sizeof(dump_list) / sizeof(dump_list[0]); i++) {
+	for (i = 0; i < ARRAY_SIZE(dump_list); i++) {
 		count = dump_list[i].count ? dump_list[i].count: 1;
 		ret = dpcd_read(fd, dump_list[i].offset, count);
 		if (ret != EXIT_SUCCESS) {
diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
index 04d9df748..0f3325272 100644
--- a/tools/intel_vbt_decode.c
+++ b/tools/intel_vbt_decode.c
@@ -858,7 +858,7 @@ static const struct {
 	{ DEVICE_TYPE_MIPI, "MIPI" },
 };
 static const int num_child_device_types =
-	sizeof(child_device_types) / sizeof(child_device_types[0]);
+	ARRAY_SIZE(child_device_types);
 
 static const char *child_device_type(unsigned short type)
 {
@@ -922,7 +922,7 @@ static const struct {
 	{ .handle = DEVICE_HANDLE_LFP2, .name = "LFP2",                 },
 };
 static const int num_child_device_handles =
-	sizeof(child_device_handles) / sizeof(child_device_handles[0]);
+	ARRAY_SIZE(child_device_handles);
 
 static const char *child_device_handle(struct context *context,
 				       uint16_t handle)
-- 
2.56.1

