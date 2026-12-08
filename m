Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD53606A338
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fHIpeeJ3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3EFCB10E118;
	Tue,  8 Dec 2026 13:10:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD10D10FA4D
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735321; x=1828271321;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=KHE3zM0b5R0bNdRpGE/7yHaWrbsGMYJ33lFaA9Q+Rbs=;
 b=fHIpeeJ3DjFaK5oeGT2T8ZWBCDLgSSH7+BlMx0uWRVawgYVlN5PBuG3Z
 a+tmouTjaP/A0A39fioFPEC4TVfhjrFAkJaNIswUe+pV5NvM92K74O5RK
 yDKtSl/LVps8wLlLVzFsa1Q5hCg/Q4s9axGbrSQGnTXpa8M8ivx5SALH6
 00vcwB/FYC513TsSo4vicFhK7sQT14HurIml8ESn+gL47nFP8BAxGbqQi
 McqFnSMwZkiSzZlbTR2COPkmJuF7AHMge12TUXKAQTOIVAlCnje3FpsXG
 H33IdrsdRPunaZE8Y/kU2IpQtuGUTbTHcKFJW0sPJHYgA8zU3i8/OIs3I g==;
X-CSE-ConnectionGUID: 30ZGMQNFRueglyuaHiDL3w==
X-CSE-MsgGUID: Xfkp5LWnRDiGXJs0NhK3zw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5584823"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5584823"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:40 -0800
X-CSE-ConnectionGUID: QcSqaaEHRA+T0d/zeOVxcw==
X-CSE-MsgGUID: J1fsYtPQRNu6qbsts3ZM+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15189404"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:36 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:34 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:34 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.28)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DeT6RJyveNzUu6/tqbVpiJuiN5utCegrJlIUMX0D8FOYoD/jzDn9Wi9eR7i+tCjg+1aPrzOyoqFsGEZ7nVw8cqcE8aXsaenVoyd/ORJ9ZsCFyFncCWRcZvTRfZSvKBI5/StcDlevKhnubx94FauLupv78gj9DKzgasMY7FALHu738kgKBFxBCJ6t4MQVZMPpo7SKeQ8sofBlteRcm5l1t5Nq5bIGQlFdwRB77gRQv9/JTmtT9NM223CqHVlojOdSMJaRWWr1LwiyDmuuARBfpwb8alo/RWe4Pv1sElPHX9ZpbR+yPM8HEts0IJh7RC3zGUzvmHSO6nYKbI6ybF0Wbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KHE3zM0b5R0bNdRpGE/7yHaWrbsGMYJ33lFaA9Q+Rbs=;
 b=Fr1aEzIAiZeaRr9sgcnjWI0mx5vzGh5A4ZJ0ta501wQQ+4n7a0zfUDLXuJZo4TJkEV9SJwAsJHYQXDiQ5KAGV6VK3XH9ELR0FLcLIq8inVdFb/0rCm8TomukDxuHb/Kr1MREppfXNz1bE3ORFut8p8EzP6xemLSjNm6XE0MykPsfWMuEJGIqE/2XiHCKmZJaKQkvqN/O48bv8immxA4PXQnpy2Yq4j9WOT3cLYdTmObrvZJ5dOFbzt6QcDBeA2lyHeKok2Qel1OIr5cZ3U67GZM7veTyLR1piepxREK2oRftzUJfYPxAKx5rjRWyssXxIKPdrHEAFqudxanL77GNRw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:29 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:29 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 00/12] tools/gputop: add i915 PMU engine monitoring
Date: Tue,  8 Dec 2026 14:08:24 +0100
Message-ID: <cover.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: d8b90793-2fa6-43f1-4c93-08df552c5a75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|261028144727099003|10067099003|56012099006|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: +jjBDdM6pXjfNBxnCKby9ejOKwT+KwDVoB1E6fE6fFN2HcZfL+qW2hnbEh3+dEn8+ZMQ4VtPPVibqvs40SAM4pvcke0LfkTWrMGwDaEIUmUNxMr1tMKwWHT5/4uV/YjnJzGTxurhoWAJm7mr2ZP3wGLIv4cMW6Rnghkz6azBp6J1u3Aq4KJwapc44t6JzINtIJAiu/ld4kva+XWORWLouPuh1UZkJ07YYyKFFBDClujVnF0aTE8vtCQPzOvfVIRTUeG7+l1dMclUhp1IrIeDBGnsO7NkVRl7VdTQHjpwge5qDz5KtIvd7FTELPbKb37+0zx70MMTIQEyvfCUU6m/X+wZKLne03LQQ+gy5JfgOei8Gfp2JoKO2xXoNM3EWPEL35FHqGm+/4nBdC7gejfO2ws8wStBbYdqOyx3DwiETBL8Zku993SaoT+ywN0VUwSCx9FQC3D/G/A5LIwDAsr13wOeXfzxTtMRkq9OZ8R02nLiaOYNkfUsLfWVOZA6ph9I1oL4r0BkC5RrZfonMLQGlN2/jrcvEKrgaVAUiGK0lty3UiIkmXlHKHwOLFzij47bY9gNbLEG6VJzyRukfpK/3UbSVcdtnBh79dUSjaC4HflwUkF6V5g12RhmJwb+vao8PY8Rgbj9szKRwnEqEumU3gclCvWI1c6XMmoetI1Qqzs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(261028144727099003)(10067099003)(56012099006)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Q7R+Ve1sKAxnd4PHm0tMFOda1fD+XEa2Qc3K4E4Es5bTQUCeZgtYzRvlI5F1?=
 =?us-ascii?Q?knPVNhAkAb9/diQDgTRpYosfBj7lXIa4rkAZDmrqGu8EyVCfPeYP8jvoRXiT?=
 =?us-ascii?Q?F0IpXVcaHi1YczEwBvaIXyqEFT/Lp7E4kRm+FkGj8BV3yb5MNwfyS5CDChPX?=
 =?us-ascii?Q?CiVFCjr0ALUXgc1sMbBpXe1+e7QX3WsZ+vXXHogNG90OxJNorfbGlRXrnEH6?=
 =?us-ascii?Q?UWmbjof6cVxLeRItBOegZ1tjq0lV36yVymfTrxrj6EGmq633Bi82SKlys52A?=
 =?us-ascii?Q?3cUZVhGh8p3HHYey/JhZoP0sydtzi0k1uGxZQAYSbwlzOJVDl7PyHSJjFMTK?=
 =?us-ascii?Q?30YUx+qEWhnSoB2IDOw1el9kGTcECZG7bkPj3OkU9ZYeFo1+6s1q/Nxiwo5p?=
 =?us-ascii?Q?1GT5m2zfGi/N19vP7OGyZ4ey8Yqwbtv2Xo5du0MphN7ri+QzkuvpiKvTe7pv?=
 =?us-ascii?Q?1s++x1hl4iipJADY8cwaaQS9eNtHddPbzNFqDsDj6ZCg3gvrDp4Tt5y3VNmE?=
 =?us-ascii?Q?ihnm0IMsl1MgeDlpThuq7MI7Y35n8ZTsP4uZFtVEvSSueEA1GPijSZ+CM+A4?=
 =?us-ascii?Q?/bCIvgwpicASsWdUrZLxlVNcdTUeuSi2qAoRiw4zTQkg+Xwzr0Kva/LhsIRE?=
 =?us-ascii?Q?gJKidC0fHytYnG+5uTVzaewyIeb93XSh+B30soWg4tn0QG2EPg4C7Ix7j7wh?=
 =?us-ascii?Q?4nGH576Rf5IRWgHeJ+lc9gLj/S76tcLNJ/FlMEUdQaXMS5sP3+QeorNbA57f?=
 =?us-ascii?Q?km5EZPf4ayPsxsT4FzYczV8JOqaMNNJNcrB9JmAPXlnwumyXQO0F+FY6R3OC?=
 =?us-ascii?Q?cjLPwYNfjMXlW7/CIr8/bxSph+X3G0qcV2YT7NtyV83fS2ltaGhICtqHbNMX?=
 =?us-ascii?Q?Kqz7XLPS537gkY3/OKdTyYqlGc79UQRKv5zwI4tyBCIdU9cML7tnn+tPR+z1?=
 =?us-ascii?Q?nPf9eDUjV0jeIAXOqUkka/6sJcoMpHpYHinz0KgQOSUv6gecvorNi76SG9Ik?=
 =?us-ascii?Q?PAcLvTY9Xqlw5KPnujB3moEvc0Kmc+XnZg1TO9xELJuV2GzhYlP/yVo1Jau4?=
 =?us-ascii?Q?uem/wEeleWUSBxwh3Qw3SQU/KOj9pnzKLDOBeFRgqhUc42Lcpu35ee+Knkrd?=
 =?us-ascii?Q?Z6VVR+9TCfss/HZWQpPMFfMG3avtt7LTQnT3oFB+91kBFjJHAIoeteybaosh?=
 =?us-ascii?Q?Rl9O0lFPOSe44qS7ftn/ikU0DZvfNBMURYsfB9EpISmuMSN9J45NRX8gkZte?=
 =?us-ascii?Q?3i7zh3zuxVTWGiPgX9sRAt5iKGi5FfB103NSE8cCo2Ni4zF081YJf13rwb0b?=
 =?us-ascii?Q?R2v8LMkRxVjU43IPFgHVA7fMTwO4b5n/khFbz3zwrMbI61ePtkQCXNDKxhso?=
 =?us-ascii?Q?ESaoO1KmvtQfRfXZRbmG+lkUY3ncSx2tyZB5Y+OuAmaPnK8ejgIs+a8/zWzc?=
 =?us-ascii?Q?WXewjsY3Qrpt0WOsPmriNzwKGkmWj6VkYSiKjpYbmkSOtPx/bjQaGEA2De6E?=
 =?us-ascii?Q?EhIrZzeV+OBODobmK9TOg/qrH3vP7FTrVL75ke5W6poOM+yg8iL7tOCSeW96?=
 =?us-ascii?Q?EulkRtXRt1YYhEOJ9dWx/ii0jGRJqv8dhuzn0oB+OPb/oVdv5fj84PvhL4d1?=
 =?us-ascii?Q?F0jpeC04N6Fyh9HPKc71004w/3CRbbipiY6JT1sxWVjAQEfkYxGwQnnXHx59?=
 =?us-ascii?Q?196/eomz3RleDX3cJ8DIR/u+NrgTl4I4a1qgH/DCiOjZbO8ipDtcV8liaBb0?=
 =?us-ascii?Q?xeXksDIXTL+BoO2DE2IO4lnN5SF1wDc=3D?=
X-Exchange-RoutingPolicyChecked: ANzJ1LiKBS8VIuak+FwaHkrkHZ4tJ2/YDqrtdaguSFRxAesgsiUWEuPtrJL62sdIidWVCfb5OKRt1Jwu7ic7K3CSmp6NWdPElm9Svd94aNEhpZZZaWAcWdFfVR6oiOZIYXxbGxnxPLVX4qX8pCHnZW/WCbZdFK0wJzjTrG7b3/WsIiyCd4Rdw3EM3XAhCUQlzXjvPExp0W6CoFHmH1z8I8+7p9FixHmedwuibmxbV5yAAGFOtqiidTVjc0L2uuKqKNfbK56BXaAwagXvNZmN1oXLIo9FUuEOjMrS3PK3XSF2UhayrqknPWtBq6TslazJVjkjRlqQ6nD7XyxaERY0pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: d8b90793-2fa6-43f1-4c93-08df552c5a75
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:29.5881 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LeQqmeHAoFzeb9CyISeTDHXYJd1Vi8nJS0AhKAPmLwh5vx+gaAENKJAXyi4BRVZDtU/ntx9zISjTiMCeoUFw9ffZVoZEsWlVh82hV6/8CEc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4688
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
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series fixes the existing (currently disabled/broken) xe PMU
backend for gputop, adds an equivalent i915 PMU backend, and wires
both into the main gputop display loop so that per-engine busyness
is shown for whichever Intel GPU driver is bound. It also adds
tools_test subtests covering engine discovery, graceful handling of
denied PMU access, and PMU sampling correctness.

As suggested by Tvrtko, the PMU code that was duplicated between
intel_gpu_top and the new backends now lives in one place, a small
static library (lib/igt_gputop).

v2:
  - pmu_read_multi() stays void for xe: its percentage calculation
    doesn't need the time value, unlike i915.
  - Simplified the commit message.
  - gputop_no_crash_unprivileged now uses igt_system_quiet() instead
    of igt_system_cmd()

v3:
  - Moved the code shared with intel_gpu_top into a new library,
    lib/igt_gputop, used by gputop (xe and i915) and intel_gpu_top
    (Tvrtko).
  - Reordered the series: xe fixes first, then the library and its
    users, then the i915 backend.
  - Fixed xe backend struct layout, error handling and leaks, and
    count counters per engine; query engines directly instead of via
    xe_query.
  - A failed PMU read now drops the sample instead of printing from
    library code.
  - Build the backends as part of gputop and drive them from a table
    in the main loop.
  - Fixed the tools_test temp file templates and tightened the
    sampling check.

Sebastian Brzezinka (12):
  tools/gputop/xe_gputop: fix struct layout
  tools/gputop/xe_gputop: fix error handling, clean_up index and leaks
  tools/gputop/xe_gputop: count counters per engine
  lib: add igt_gputop helper library
  tools/gputop/xe_gputop: use the shared igt_gputop library
  tools/intel_gpu_top: use the shared igt_gputop library
  tools/gputop/i915_gputop: add i915 PMU engine monitoring
  tools/gputop/xe_gputop: query engines without xe_query
  tools/meson: build gputop PMU backends as part of gputop
  tools/gputop: integrate i915 and xe PMU engine monitoring
  tools/gputop: drive the PMU backends from a table
  tests/tools_test: add gputop PMU engine monitoring subtests

 lib/igt_gputop.c           | 265 ++++++++++++++++++++++++
 lib/igt_gputop.h           |  79 +++++++
 lib/meson.build            |   9 +
 tests/tools_test.c         | 194 ++++++++++++++++++
 tools/gputop.c             | 241 ++++++++++++++++------
 tools/gputop/i915_gputop.c | 407 +++++++++++++++++++++++++++++++++++++
 tools/gputop/i915_gputop.h |  45 ++++
 tools/gputop/utils.c       |  51 -----
 tools/gputop/utils.h       |  10 +-
 tools/gputop/xe_gputop.c   | 243 ++++++++++++----------
 tools/gputop/xe_gputop.h   |  24 +--
 tools/intel_gpu_top.c      |  71 ++-----
 tools/meson.build          |  13 +-
 13 files changed, 1359 insertions(+), 293 deletions(-)
 create mode 100644 lib/igt_gputop.c
 create mode 100644 lib/igt_gputop.h
 create mode 100644 tools/gputop/i915_gputop.c
 create mode 100644 tools/gputop/i915_gputop.h
 delete mode 100644 tools/gputop/utils.c

-- 
2.56.1

