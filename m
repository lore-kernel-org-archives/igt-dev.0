Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF47C606A325
	for <igt-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a21OANBx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6753910E2CA;
	Thu, 10 Dec 2026 12:20:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3A6A110E2CA
 for <igt-dev@lists.freedesktop.org>; Thu, 10 Dec 2026 12:19:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796905142; x=1828441142;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=sqxAHVwXQvI5QaV6k2aiWucCHMFZ8rjAGeFsO2BEoik=;
 b=a21OANBx285Wa1oGUzrSDA5/0kqKFKjWfDNLyFNOVGF/EMvVoqAZT7tf
 hOULdjtj4x4rDf7n9VGq6aWpD0D3Vmwwcs9fMSQFIozXGGPgjHZY04Y0l
 NBk3pU+Zy5NxVkHAg9YcGmOiPqU5aC5FfGT8l7yP9fU8J+RllmHiy7mvi
 VmtIBDGcBwj2Iei2u9KEgnSjdYhJOFFpynk0hA8OA1SP6X8CYeqRbENmD
 e83FFMPnAUn+iBAUOnDriac5oWYiQ52dPaEkjKBsrtmx4tYPXD6eGRrbQ
 kdW/baONJ0x3VPgBsmZ2ebp0yF5r1X+JszEL2PCSLAxd+NLXTpLP026Hi g==;
X-CSE-ConnectionGUID: xw3e3fcnQ6KfY6G73vsNng==
X-CSE-MsgGUID: vZ0iQtWDRgCKq3gEshLZPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5824590"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5824590"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:01 -0800
X-CSE-ConnectionGUID: P8tl0G11TdWHZNpEtNMmKQ==
X-CSE-MsgGUID: 4gmdpBilTZS4Ujtf/QbXSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="16180144"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 04:19:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:19:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 04:19:00 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.63) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 04:18:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VeQcuN/oyibDTiQj4rtxfpLGG0nxt0yGv0LC5Ezx8t8Nq+SwvsQE/CNgkgS+fvzddLcOpeZ+0XiGFGiJ9n9wIQ0phCvp5LRUjKzcuvZiMZ/arFMlSRve08oua8XNTacMFGxiT4zjToKw8FagKd5tDlW/xgsmo0/YpeM0tmUDlvjbkiKf2NNDbKlU47n7t3rkSvodzo7/QutdbYk7kSfNDuFgGRc+dgt8g9xn+cOHmiSwN4OU1ptcqsZbrw2EBREjlgVp9B6f18soMkSOFVlnmL2iAu0VaCxI3bILKyy0IdFEJd9LgQa41ybsoSINbkG0FytQB0jdkfaNRZZCuZYqQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sqxAHVwXQvI5QaV6k2aiWucCHMFZ8rjAGeFsO2BEoik=;
 b=nEDqXJPtVVKgoFuXUz0dot3arWrzO4J/WYeypNOpFWStCPMGHrxoQO75LIiyZh8z037LyKK+TN//3qy9p98ayUr5udPX5AORQFYa4abJ/5mET/v+AsG/Rp+IIHa8izRAAwJiI7k8pzgqdgHRZfnGnnf7OrcytUYul71BZbKYIsbyexnV2BOkxh8Eh1PtdbRcKaTS4oFfigE33EiX+Tlx1zj3mCjWloNfjfqNCyECxZNs5GRrxXYx/DeGiQcCM+9LcrqOmx+fYdHatSK126cBT/wmw+zpBOB95e+hp5a/QBBRruP13FkWP7nVrqINnMUcfLjYCVZfnLxo7k7tSQHk1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16) by DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 12:18:57 +0000
Received: from IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52]) by IA1PR11MB787425.namprd11.prod.outlook.com
 ([fe80::edf2:ac04:a61e:4f52%5]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:18:57 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v2 0/3] lib: Add dependency free igt_macros.h for
 ARRAY_SIZE()
Date: Thu, 10 Dec 2026 13:19:04 +0100
Message-ID: <cover.1796904868.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VIUP296CA0058.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:337::15) To IA1PR11MB787425.namprd11.prod.outlook.com
 (2603:10b6:208:45e::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB787425:EE_|DS4PPF691668CDD:EE_
X-MS-Office365-Filtering-Correlation-Id: 45746e0f-f809-4578-332c-08df56b7c3c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|11063799006|6133799003|18002099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003|261022115727099003|261022105027099003|10067099003|261021121427099003|261102123227099003|261009221727099003|261009221227099003|261009223027099003|261009220027099003|261009223327099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: gk98vIv4aH7gL8wu7v9WlfbWJ1LQ65uuVJRbY9UaMDUjPJ77bnLk8KDQMyCEP/lPlKUapmpcB2m7wEXIYx5cPxF8w/4GWEZq7tg2PypJ8kAVltCBaj5lMkgnzOFP5c5DlS53hoqg3lfFwwNv1Pw34JiMVIh0JFXP6U9e/JXwlnMfXH1XkaBxni4hV8Otr4/22HLm2frwr1Y5JaeSF0cezSBaYRGamDPm0Gk+E8nLw3d1GWudXu9eIzdH6YDex/aZKd+0JHoAt/lkJUrymlqvqwQ6dEnrd3QB7O2QGOOAgK+TosoymHeAitL5Qu6r8YaTOBi8twOv3SKswQ+GM+0tieSwV9xy5Z9yQMWGE1sjV882qo4/RVLNBOUT37ZqjF/3aORhvf1ogEYQ6goJhiGaSztgGFz6rIQKWYLi2Nr0seGhAb3Wya0uo1uAF7aYAkkJHxZeA5EAgzAnSsqiDnxyxjQ5mMHDrmOrcv8igLnDQARazghoHoml46AaJ4ZQ6Hqm24SWyBQsr/7d4ZrEDmG0F8mku3Q8oCf9LAZW88A0CyfUI5dhYzhgqaXYln7bqncEsAKiNBnZRBInwWD0oNqmAhbB9m/yg8a/YU8a1HSJiDvnDwZn3Z8dMTG9RDexNkri5T1wq11BBlNixgKZ/gRRtN4z8N3rrdKJy2MTLQ9TJWU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB787425.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(11063799006)(6133799003)(18002099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022115727099003)(261022105027099003)(10067099003)(261021121427099003)(261102123227099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009220027099003)(261009223327099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8I7M9VUMH6zCfi5dzawmjx1O944xKnihLbVzEvbYGL1fZ1T6nZg9fwomFa2g?=
 =?us-ascii?Q?uJN+JPCY04MSgJ/hTsarVIjrV3j+wzjdMUcapeoDcmAsYnv7WIh+Sp8R/jCG?=
 =?us-ascii?Q?r5PFyER7FfO5/7zlOob68pnWrH6hThEym4g+BllcomeFFA4S/JAavw4It9wq?=
 =?us-ascii?Q?BHnCWF/MJMxOVqb/b/uHKf8mWjj+yuJomK1qTiOSxBjPJEw4hQ3MqGedEibX?=
 =?us-ascii?Q?jXkNxkI2hqD3YNRXBNrw8mXNkcXPEsvHXgAyrUy5cTcl2w/Q3Sxfu+KSJimB?=
 =?us-ascii?Q?DQJUHQzubiLQuxS51odM1fFzPVoKu8qyldyACV3CKE/MYpSnmB5peOEIHGEC?=
 =?us-ascii?Q?jZpc77CjXx4kKVNadTHa7+R0ZrVxFw3ZzXljqM3GSO3i+xrPSjRVbe+ajetA?=
 =?us-ascii?Q?ZKGM2UbUNQA19/TtkL68R4nUeeNJ3OKlprPMGHqnvyRt3Uk8ezJVvdLiFm5g?=
 =?us-ascii?Q?RakihqNo5Mpa+vt1Y+o4QYtShcpoxrsRNlO5HXGelNlXQLZjnlwOfYI6kF5x?=
 =?us-ascii?Q?kWpwy2bZc+gtZ4iKYhtxztAPgCHvs9UrNRenxEW05ShO+oRU3iDgBiOHGgwz?=
 =?us-ascii?Q?xQSlPZBn77NoXQRnkLC55NrMnR01qH9+Jb7tYYHjtBwzCwrj29p2pUaazYIT?=
 =?us-ascii?Q?L9IUNMChsFYLZWbHKkSqkuTHW+pcHg/oZCDl7uxC9LbtQDV5D4qOb+sREYt8?=
 =?us-ascii?Q?RjbwsHz6yznO7va3/X0kVHlvNJqMGbPgiGHRtLMbpobEQApT2j3AqaOsN0b1?=
 =?us-ascii?Q?ViIemTNsjweK1PhZwUP3nn+44Xvcex+cR4FGgcMqGes2fACvW4iFbr9lTacI?=
 =?us-ascii?Q?MmGjRtMp/EAfiFk6tqxsXaAJxuQNB0Gh1hUvfbf1dRHykg9X0VeaRL8zqlLK?=
 =?us-ascii?Q?EUTlJCwGUH4I4+Cjty135+4tgFwObRto1u541ODkD0YYIVUKQGJPTjVTHsFY?=
 =?us-ascii?Q?U7nAn4sYZcdxiuEXsU7M6PbftyRIQoe9XdusU6FfFQ7MHaFLVMo8sd22rzPI?=
 =?us-ascii?Q?Z01+7EmRLseW82IX2gn1HS5AtCcRA16fZp0B+7r8j/rUPJTUHFL63eooJhC1?=
 =?us-ascii?Q?5mgHvX3DAwjkteeW4rajxgiNeSLr/Y/xB8cz63ocwJPvPu7F/z8Jb5Ft5Quq?=
 =?us-ascii?Q?6Ex/mL2dUzKdPAPCfLvsE3YTNvDcSAYOgIr74d1KkUXF9AOaZipEGnJE/eGT?=
 =?us-ascii?Q?ePdIChZZpwnhOa2Xlq1N2Gaq0xddm8HYSIjeO6YzaxpzUL2efISsKKXIVLPb?=
 =?us-ascii?Q?blYiCU4dp1Tf+IeUgtK28JW6Dc4869Hcz3h7JXcCaZfxHqCECVCc4DaoU7Lz?=
 =?us-ascii?Q?p4mcBBoSu19e0F3hyl7jMt1aMQs8uQFy3kS8Fqq6BOOmtw6l1zWQLoGUZvU5?=
 =?us-ascii?Q?mHaCI1iKAkB1gAki6StcNHIzgSeLe8IEOe1KnvgeY0nWqAAoDWAre8pLi7hl?=
 =?us-ascii?Q?W1tRv/WuwICs1oibbgS1t0akXc36ubCujTuduJRDXBXjA9r0w9bQdjdkZE8c?=
 =?us-ascii?Q?TogpgK6ZriE3xEdCEVmB2WTCoFBllIq7symkazosV5esNAcc4cJCKoKJcqQk?=
 =?us-ascii?Q?B+ZUNWfbBpU16GlFbs0ZLx+vkRtmoJ1SNN4Kf5oYbKq40124e8C3N1zB4XJr?=
 =?us-ascii?Q?7COOz1EzJoS2XOEfbshH6luMETKL2qLgSbO53GsgfRD4O4+5tggyTSF6lelA?=
 =?us-ascii?Q?JVHjjoOR+oxnvhEXi2BBbDbf9+7MtKh/D9hRLXvgoWWwE4+12U+xSt+Y2cQM?=
 =?us-ascii?Q?nQRoSL3cYxwYCXR7iYj20JvmQT+ak4E=3D?=
X-Exchange-RoutingPolicyChecked: dpoEUrPVQhr9daM6RyEVfh8M/HF/WymqldVwdm4wN3ZhYrVnL3PDrauYtfY5+q5msZA2ECjp7HtLWBnNpcZ27ycHNJ07i+sJTwSHCh3qMZ6ELVxQ3LluFLLFhpCHaRjnN4wOTKQwyJXIzKHL9vaiybslUY9duMiM1zFvxGz5Z9iHUbPZ7l45S6V8DPol1V0LduQdRFmV4FzT5ey/tywKe69PgKBFQtoyI/eXqoIHjK5O5g4BoTkI2x/wxbfdOoLoJXoWTgh06vqow1JnXtV1MQRgXFBkT3IfZKz9W1a6koDigZ2G8jmaI1t2NGeZ7n+t4xV5ZnQhz8tS/1BGxSHgCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 45746e0f-f809-4578-332c-08df56b7c3c1
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB787425.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:18:57.4688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iDF43prEEWdlRmCLnsjLVb/2kHT/Wed37Rehq75bLQ51v1niRGdUpE135QzjM+IvWoVD6w1n+JirWYV7uUJb116SD0W2CHVKd93Y2p6kt/g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF691668CDD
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARRAY_SIZE() lives in drmtest.h, which pulls in a lot of headers, so many
tools carry their own private copy. Add a dependency free igt_macros.h
and use it everywhere.

v1 -> v2:
 - Don't include igt_macros.h from drmtest.h, include it where needed
   (Jani)
 - Keep includes in alphabetical order (Kamil)
 - Also convert open-coded sizeof(a) / sizeof(a[0]) (Krzysztof)
 - Split into three patches

Sebastian Brzezinka (3):
  lib/igt_macros: Add dependency-free header and use it for ARRAY_SIZE
  lib: Include igt_macros.h where ARRAY_SIZE() is used
  Use ARRAY_SIZE() instead of open-coded sizeof(a) / sizeof(a[0])

 benchmarks/gem_userptr_benchmark.c            |  9 +++---
 benchmarks/gem_wsim.c                         |  1 +
 benchmarks/xe_exec_ctx.c                      |  1 +
 lib/amdgpu/amd_command_submission.c           |  1 +
 lib/amdgpu/amd_spm.c                          |  1 +
 .../compute_utils/amd_dispatch_helpers.c      |  1 +
 lib/drmtest.c                                 |  1 +
 lib/drmtest.h                                 |  8 ------
 lib/gpgpu_shader.c                            |  1 +
 lib/gpgpu_shader.h                            |  2 ++
 lib/i915/gem_engine_topology.c                |  1 +
 lib/i915/intel_decode.c                       | 11 +++-----
 lib/i915/intel_fbc.c                          |  1 +
 lib/i915/intel_memory_region.c                |  1 +
 lib/i915/intel_memory_region.h                |  1 +
 lib/i915/perf.c                               |  3 +-
 lib/i915/perf_data_reader.c                   |  2 +-
 lib/igt_amd.c                                 |  1 +
 lib/igt_aux.c                                 |  1 +
 lib/igt_color.c                               |  1 +
 lib/igt_color_encoding.c                      |  1 +
 lib/igt_core.c                                |  1 +
 lib/igt_device_scan.c                         |  1 +
 lib/igt_drm_clients.c                         |  5 +---
 lib/igt_drm_fdinfo.c                          |  1 +
 lib/igt_dummyload.c                           |  1 +
 lib/igt_fb.c                                  |  1 +
 lib/igt_infoframe.c                           |  5 ++--
 lib/igt_kms.c                                 |  1 +
 lib/igt_macros.h                              | 28 +++++++++++++++++++
 lib/igt_map.c                                 |  3 +-
 lib/igt_msm.c                                 |  1 +
 lib/igt_pm.c                                  |  1 +
 lib/igt_power.c                               |  1 +
 lib/igt_store.c                               |  1 +
 lib/igt_vmwgfx.c                              |  1 +
 lib/igt_vrr.c                                 |  1 +
 lib/imagination/pvr_device_info.c             |  1 +
 lib/intel_aux_pgtable.c                       |  1 +
 lib/intel_batchbuffer.c                       |  1 +
 lib/intel_bufops.c                            |  1 +
 lib/intel_compute.c                           |  1 +
 lib/monitor_edids/dp_edids.h                  |  1 +
 lib/monitor_edids/hdmi_edids.h                |  1 +
 lib/monitor_edids/monitor_edids_helper.c      |  1 +
 lib/tests/igt_abort.c                         |  1 +
 lib/tests/igt_assert.c                        |  1 +
 lib/tests/igt_audio.c                         |  3 +-
 lib/tests/igt_conflicting_args.c              |  1 +
 lib/tests/igt_describe.c                      |  1 +
 lib/tests/igt_dynamic_subtests.c              |  1 +
 lib/tests/igt_exit_handler.c                  |  1 +
 lib/tests/igt_fork.c                          |  1 +
 lib/tests/igt_hook.c                          |  3 +-
 lib/tests/igt_hook_integration.c              |  5 ++--
 lib/tests/igt_invalid_subtest_name.c          |  1 +
 lib/tests/igt_kms_array_diff.c                |  1 +
 lib/tests/igt_list_only.c                     |  1 +
 lib/tests/igt_nesting.c                       |  1 +
 lib/tests/igt_no_exit.c                       |  1 +
 lib/tests/igt_no_subtest.c                    |  1 +
 lib/tests/igt_segfault.c                      |  1 +
 lib/tests/igt_stats.c                         |  3 +-
 lib/tests/igt_sysfs_choice.c                  |  1 +
 lib/tests/igt_thread.c                        |  1 +
 lib/xe/xe_legacy.c                            |  1 +
 lib/xe/xe_oa.c                                |  1 +
 lib/xe/xe_oa_data_reader.c                    |  2 +-
 lib/xe/xe_query.c                             |  1 +
 lib/xe/xe_spin.c                              |  1 +
 lib/xe/xe_sriov_provisioning.c                |  1 +
 lib/xe/xe_util.h                              |  1 +
 runner/resultgen.c                            |  3 +-
 runner/runner_json_tests.c                    |  1 +
 runner/runner_tests.c                         |  1 +
 tests/amdgpu/amd_color.c                      |  1 +
 tests/amdgpu/amd_cursor_overlay.c             |  1 +
 tests/amdgpu/amd_dispatch.c                   |  1 +
 tests/amdgpu/amd_dp_dsc.c                     |  1 +
 tests/amdgpu/amd_fuzzing.c                    |  1 +
 tests/amdgpu/amd_link_settings.c              |  1 +
 tests/amdgpu/amd_mem.c                        |  6 ++--
 tests/amdgpu/amd_plane.c                      |  1 +
 tests/amdgpu/amd_queue_reset.c                |  1 +
 tests/amdgpu/amd_ras.c                        |  1 +
 tests/amdgpu/amd_spm.c                        |  1 +
 tests/amdgpu/amd_vpe.c                        |  1 +
 tests/amdgpu/amd_vrr_range.c                  |  3 +-
 tests/chamelium/kms_chamelium_audio.c         |  3 +-
 tests/chamelium/kms_chamelium_color.c         |  1 +
 .../chamelium/kms_chamelium_color_pipeline.c  |  1 +
 tests/chamelium/kms_chamelium_edid.c          |  1 +
 tests/dmabuf_sync_file.c                      |  1 +
 tests/drm_virtgpu.c                           |  1 +
 tests/fbdev.c                                 |  1 +
 tests/imagination/pvr_dev_query.c             |  1 +
 tests/imagination/pvr_heap_info.c             |  1 +
 tests/imagination/pvr_hwrt.c                  |  1 +
 tests/imagination/pvr_submit_jobs.c           |  1 +
 tests/imagination/pvr_vm_map.c                |  1 +
 tests/intel/api_intel_allocator.c             |  1 +
 tests/intel/api_intel_bb.c                    |  1 +
 tests/intel/gem_bad_reloc.c                   |  1 +
 tests/intel/gem_blits.c                       |  1 +
 tests/intel/gem_close.c                       |  1 +
 tests/intel/gem_create.c                      |  1 +
 tests/intel/gem_ctx_create.c                  |  1 +
 tests/intel/gem_ctx_isolation.c               |  1 +
 tests/intel/gem_ctx_param.c                   |  1 +
 tests/intel/gem_ctx_persistence.c             |  1 +
 tests/intel/gem_ctx_shared.c                  |  1 +
 tests/intel/gem_ctx_switch.c                  |  1 +
 tests/intel/gem_eio.c                         |  3 +-
 tests/intel/gem_exec_await.c                  |  1 +
 tests/intel/gem_exec_balancer.c               |  1 +
 tests/intel/gem_exec_capture.c                |  1 +
 tests/intel/gem_exec_endless.c                |  1 +
 tests/intel/gem_exec_fair.c                   |  1 +
 tests/intel/gem_exec_fence.c                  |  1 +
 tests/intel/gem_exec_latency.c                |  1 +
 tests/intel/gem_exec_nop.c                    |  1 +
 tests/intel/gem_exec_params.c                 |  1 +
 tests/intel/gem_exec_reloc.c                  |  1 +
 tests/intel/gem_exec_schedule.c               |  1 +
 tests/intel/gem_fenced_exec_thrash.c          |  1 +
 tests/intel/gem_gtt_hog.c                     |  1 +
 tests/intel/gem_linear_blits.c                |  1 +
 tests/intel/gem_mmap.c                        |  1 +
 tests/intel/gem_mmap_gtt.c                    |  1 +
 tests/intel/gem_mmap_offset.c                 |  1 +
 tests/intel/gem_mmap_wc.c                     |  1 +
 tests/intel/gem_render_copy.c                 |  1 +
 tests/intel/gem_reset_stats.c                 |  1 +
 tests/intel/gem_softpin.c                     |  1 +
 tests/intel/gem_sync.c                        |  1 +
 tests/intel/gem_tiled_fence_blits.c           |  1 +
 tests/intel/gem_unfence_active_buffers.c      |  1 +
 tests/intel/gem_unref_active_buffers.c        |  1 +
 tests/intel/gem_userptr_blits.c               |  1 +
 tests/intel/gem_workarounds.c                 |  1 +
 tests/intel/gen7_exec_parse.c                 |  1 +
 tests/intel/gen9_exec_parse.c                 |  1 +
 tests/intel/i915_drm_fdinfo.c                 |  1 +
 tests/intel/i915_module_load.c                |  1 +
 tests/intel/i915_pm_rc6_residency.c           |  1 +
 tests/intel/i915_pm_rpm.c                     |  1 +
 tests/intel/i915_pm_rps.c                     |  1 +
 tests/intel/i915_query.c                      |  1 +
 tests/intel/kms_big_fb.c                      |  1 +
 tests/intel/kms_busy.c                        |  3 +-
 tests/intel/kms_ccs.c                         |  1 +
 tests/intel/kms_color_pipeline.c              |  1 +
 tests/intel/kms_dp_link_training.c            |  1 +
 tests/intel/kms_draw_crc.c                    |  1 +
 tests/intel/kms_dsc.c                         |  1 +
 tests/intel/kms_fbc_dirty_rect.c              |  1 +
 tests/intel/kms_fence_pin_leak.c              |  1 +
 tests/intel/kms_flip_scaled_crc.c             |  1 +
 tests/intel/kms_hdmi_audio_bw.c               |  1 +
 tests/intel/kms_pm_backlight.c                |  1 +
 tests/intel/kms_pm_dc.c                       |  1 +
 tests/intel/kms_pm_rpm.c                      |  1 +
 tests/intel/kms_psr.c                         |  1 +
 tests/intel/kms_psr2_sf.c                     |  1 +
 tests/intel/kms_psr_stress_test.c             |  1 +
 tests/intel/kms_sharpness_filter.c            |  1 +
 tests/intel/perf.c                            |  1 +
 tests/intel/perf_pmu.c                        |  1 +
 tests/intel/prime_mmap.c                      |  3 +-
 tests/intel/prime_self_import.c               |  1 +
 tests/intel/sysfs_heartbeat_interval.c        |  1 +
 tests/intel/sysfs_preempt_timeout.c           |  1 +
 tests/intel/sysfs_timeslice_duration.c        |  1 +
 tests/intel/xe_compute.c                      |  1 +
 tests/intel/xe_configfs.c                     |  1 +
 tests/intel/xe_copy_basic.c                   |  1 +
 tests/intel/xe_create.c                       |  1 +
 tests/intel/xe_debugfs.c                      |  1 +
 tests/intel/xe_dma_buf_sync.c                 |  1 +
 tests/intel/xe_drm_fdinfo.c                   |  1 +
 tests/intel/xe_err_injection.c                |  1 +
 tests/intel/xe_eu_stall.c                     |  1 +
 tests/intel/xe_evict.c                        |  1 +
 tests/intel/xe_exec_atomic.c                  |  1 +
 tests/intel/xe_exec_balancer.c                |  1 +
 tests/intel/xe_exec_basic.c                   |  1 +
 tests/intel/xe_exec_compute_mode.c            |  1 +
 tests/intel/xe_exec_fault_mode.c              |  1 +
 tests/intel/xe_exec_mix_modes.c               |  1 +
 tests/intel/xe_exec_multi_queue.c             |  1 +
 tests/intel/xe_exec_queue_property.c          |  3 +-
 tests/intel/xe_exec_reset.c                   |  1 +
 tests/intel/xe_exec_store.c                   |  1 +
 tests/intel/xe_exec_system_allocator.c        |  1 +
 tests/intel/xe_exec_threads.c                 |  1 +
 tests/intel/xe_live_ktest.c                   |  1 +
 tests/intel/xe_madvise.c                      |  1 +
 tests/intel/xe_multigpu_svm.c                 |  1 +
 tests/intel/xe_oa.c                           |  1 +
 tests/intel/xe_page_reclaim.c                 |  1 +
 tests/intel/xe_pat.c                          |  1 +
 tests/intel/xe_peer2peer.c                    |  1 +
 tests/intel/xe_pm.c                           |  1 +
 tests/intel/xe_pm_residency.c                 |  1 +
 tests/intel/xe_pmt.c                          |  1 +
 tests/intel/xe_pmu.c                          |  1 +
 tests/intel/xe_prime_self_import.c            |  1 +
 tests/intel/xe_query.c                        |  1 +
 tests/intel/xe_ras.c                          |  1 +
 tests/intel/xe_spin_batch.c                   |  1 +
 tests/intel/xe_sriov_mmio_regs.c              |  1 +
 tests/intel/xe_sriov_scheduling.c             |  1 +
 tests/intel/xe_sysfs_preempt_timeout.c        |  3 +-
 tests/intel/xe_sysfs_scheduler.c              |  3 +-
 tests/intel/xe_sysfs_timeslice_duration.c     |  3 +-
 tests/intel/xe_tlb.c                          |  1 +
 tests/intel/xe_vm.c                           |  1 +
 tests/intel/xe_waitfence.c                    |  1 +
 tests/intel/xe_wedged.c                       |  1 +
 tests/kms_addfb_basic.c                       |  1 +
 tests/kms_atomic.c                            |  1 +
 tests/kms_atomic_transition.c                 |  1 +
 tests/kms_bw.c                                |  1 +
 tests/kms_color.c                             |  1 +
 tests/kms_color_helper.c                      |  1 +
 tests/kms_colorop.c                           |  1 +
 tests/kms_content_protection.c                |  1 +
 tests/kms_cursor_crc.c                        |  1 +
 tests/kms_cursor_edge_walk.c                  |  1 +
 tests/kms_cursor_legacy.c                     |  1 +
 tests/kms_dither.c                            |  1 +
 tests/kms_flip.c                              |  7 +++--
 tests/kms_force_connector_basic.c             |  1 +
 tests/kms_getfb.c                             |  1 +
 tests/kms_hdr.c                               |  1 +
 tests/kms_invalid_mode.c                      |  1 +
 tests/kms_pipe_crc_basic.c                    |  1 +
 tests/kms_plane.c                             |  1 +
 tests/kms_plane_alpha_blend.c                 |  1 +
 tests/kms_plane_cursor.c                      |  1 +
 tests/kms_plane_lowres.c                      |  1 +
 tests/kms_plane_multiple.c                    |  1 +
 tests/kms_plane_scaling.c                     |  1 +
 tests/kms_prime.c                             |  1 +
 tests/kms_prop_blob.c                         |  1 +
 tests/kms_properties.c                        |  1 +
 tests/kms_rmfb.c                              |  1 +
 tests/kms_rotation_crc.c                      |  1 +
 tests/kms_setmode.c                           |  1 +
 tests/kms_tiled_display.c                     |  1 +
 tests/kms_universal_plane.c                   |  1 +
 tests/kms_vrr.c                               |  1 +
 tests/kms_writeback.c                         |  1 +
 tests/msm/msm_bo.c                            |  1 +
 tests/msm/msm_perfcntrs.c                     |  1 +
 tests/msm/msm_recovery.c                      |  1 +
 tests/msm/msm_shrink.c                        |  1 +
 tests/msm/msm_submit.c                        |  1 +
 tests/msm/msm_submitoverhead.c                |  1 +
 tests/nouveau_crc.c                           |  1 +
 tests/panfrost/panfrost_get_param.c           |  1 +
 tests/prime_vgem.c                            |  1 +
 tests/syncobj_timeline.c                      |  1 +
 tests/syncobj_wait.c                          |  1 +
 tests/unigraf/unigraf_lt.c                    |  1 +
 tests/v3d/v3d_get_param.c                     |  1 +
 tests/v3d/v3d_job_submission.c                |  1 +
 tests/v3d/v3d_perfmon.c                       |  1 +
 tests/v3d/v3d_submit_cl.c                     |  1 +
 tests/v3d/v3d_submit_csd.c                    |  1 +
 tests/vkms/vkms_configfs.c                    |  1 +
 tests/vmwgfx/vmw_ref_count.c                  |  1 +
 tools/cnl_compute_wrpll.c                     |  2 +-
 tools/dpcd_reg.c                              |  4 ++-
 tools/gputop.c                                |  3 +-
 tools/hsw_compute_wrpll.c                     |  1 +
 tools/i915-perf/i915_perf_recorder.c          |  2 +-
 tools/igt_hdmi_compliance.c                   |  1 +
 tools/igt_power.c                             |  1 +
 tools/intel_audio_dump.c                      |  1 +
 tools/intel_display_poller.c                  |  1 +
 tools/intel_gpu_frequency.c                   |  1 +
 tools/intel_gpu_top.c                         |  3 +-
 tools/intel_hdcp.c                            |  1 +
 tools/intel_infoframes.c                      |  1 +
 tools/intel_opregion_decode.c                 |  1 +
 tools/intel_reg.c                             |  1 +
 tools/intel_reg_decode.c                      |  1 +
 tools/intel_reg_spec.c                        |  1 +
 tools/intel_reg_spec.h                        |  6 ++--
 tools/intel_tiling_detect.c                   |  1 +
 tools/intel_vbt_decode.c                      |  5 ++--
 tools/intel_watermark.c                       |  1 +
 tools/skl_compute_wrpll.c                     |  2 +-
 tools/skl_ddb_allocation.c                    |  3 +-
 tools/xe-perf/xe_perf_recorder.c              |  1 +
 296 files changed, 356 insertions(+), 69 deletions(-)
 create mode 100644 lib/igt_macros.h

-- 
2.56.1

