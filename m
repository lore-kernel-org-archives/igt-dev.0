Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E5EE606A31D
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mroEHFS7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DEF7010E2A9;
	Tue, 15 Dec 2026 10:13:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7665110E2A9
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:12:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797329570; x=1828865570;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=xDGKJPlFwJ9K7sM//ybFgX6++2ptroamiXQ9UOkEjX0=;
 b=mroEHFS7ThXawZpCSa70FlVkNvNEQuyRCDvUIRUy0YCRK3VD1qhg4i1q
 nFl6cD8ViuZHISgoNhQeB8M57S5fL7Nw6TMOeCiGCEyd9IUVXhhOUKEkE
 MD8fn/EhPJijyZaQZQ02fttlA48ZuQUTc/fBcgy697SA5WaRtuBGdf3ny
 Av85xs2oBgG+CEv205XxaYUvnPk2AQOSqNaPxlBJ6ejobrAC/K8Itncao
 j/cybRIW2k45z+x29snqxGIBuf9gLZagqOV+/h5uTiU84wtx0GVL8biST
 OuwsyEXVor3RB4umJU5MPnC39LYcYf+CgZqKe6I8xW8xGhFeU//YPl/jK w==;
X-CSE-ConnectionGUID: mOwuEJcmTEW/wkpMo3H6rQ==
X-CSE-MsgGUID: 1PQe/1tcRCmBbDBrqg+wIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6452066"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6452066"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:12:49 -0800
X-CSE-ConnectionGUID: 8fpGQ6nuQKmsJ9W1n9YGSA==
X-CSE-MsgGUID: /bbV3vZKTw+1c3v59MMoWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16895472"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:12:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:12:47 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:12:47 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.47)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:12:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y5/8JZJ7+36JGN6moxo6jYnPi+0nweHIPp0OfTRTE98Wnl2My5cTJ92pqukof08KpMwIpnqUetg/xj9cBaxEwS0/TWN8aAV/jqAI1jMVPF+MVO8dqpqPXRnpD3wuQcMW2owNOwfhtHQcPo11X7hPRatfPm9zuYYIlLguOrtLgRtqsHyS7WGFnitPnWGn/u5+QNhablR8b/12hcjmrpa8gde8NSqb5tsOIIWKGiawKVi1WqtVg/Lt8SHlaCsurBMC9ZbNPINIGPXer39MF5MoVxW8mRIQQtnXKiFKCmwUZLohKr3Q4VSTEyv+/4apkLRGEjetLKbci/EsvGi2T4Qyxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xDGKJPlFwJ9K7sM//ybFgX6++2ptroamiXQ9UOkEjX0=;
 b=oQCftipVw+YAJRnAGXAgr1kmktHtRuTfYPxvZ9O1hZ1qA7WgIPrv/bAljh9cMopBzLQbkjgaKJgKGNcPLHqocU3Brq308df9e+sg/ciTytSuFgs/2NHCDV7LyJrekiEC9Im5fh60ZezE5/U1GL/J4Xn4KWyy7jTKEr/gGQVpgqNfGVbQ9EySmigLOiqtaFpYKtKNbNHd5zs0oS1ib1tvNEhFr9TAwco9/h+BosNsi27xmbCsEInbBAotwPErZ3usOSzq/zZW3jOvgrOURX9GMaO7aBCjXNUyRm770EHrI3VbcuG7SHwpflQIejqPjO/X6XMeef2+L7QWB0Qnp5J2gw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by DS7PR11MB6128.namprd11.prod.outlook.com (2603:10b6:8:9c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.11; Tue, 15 Dec 2026 10:12:42 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 10:12:42 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: [PATCH i-g-t v3 0/4] lib: Add dependency free igt_macros.h for
 ARRAY_SIZE()
Date: Tue, 15 Dec 2026 11:12:52 +0100
Message-ID: <cover.1797328495.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: VI1PR10CA0110.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:803:28::39) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|DS7PR11MB6128:EE_
X-MS-Office365-Filtering-Correlation-Id: 24af6100-394d-4878-799a-08df5a93f4a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|56012099006|11063799006|261009220027099003|261009223027099003|261009221727099003|261009221227099003|261009223327099003|6133799003|18002099003|261026121527099003|261028144727099003|261102123227099003|261021123027099003|261026140227099003|261022115727099003|261021121427099003|261022075727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: OMoTyZJtoyBugtWuAcf2oBApj7cxQFYTCCElQn6vdOv0heE8v7ky/HV/63C3HUE9yqxL986JNoTJAwcSEk+nrcGucE7gfChlMgpqhx6jbd7nH1OxcD2yNbv2F4n/mWSaIzCZu4wcy1+ICVfbVWlW+rdTXq0QwY6z5vCq9fd4pVvUOLr+Hab/VbN+Snydl4PPMSRxn4rT+Rg+F+yET1ToHcoj8iMPeUKpNicr6ow34e7ZTwkv6PBGeFRD5FyfRbYqSaizRG4u2hPv8Gl1WzgyXlv/h6gkvS8q1lYe5tUicRQwtwI0GFpSHq/nZICC1P7peZQTscLaG0Xz8yd00+gqZnJgtU5cLv/DXrcAln/fTxpgSCSX8TnyU8Zh0NwsP+Y0b2skFseotA2dFWFdXccAwkUHc10AkFXTHa1sCARPbJFNH0pEVHLGRfdEjC92WD6ZjDnu7gWtnr1GyOejtwdn56u8PhJG2DcfDxLupb7uJ54ahtl9ULn5iN49BUUIo4jsIjoFgK7o1UcUKmn3sRcriRQT3Q6DrcT/1gx1U1jIjEnV/DZLTnpBbjggGokZZEtC+RRlcSbP/aZ3LTQs+F6hVJTdrPrQT84s+yKYiXNzSC5b2MgnjHqRJL60HfL3ZLf75z+21uFQ4DAk6fOPrAm3DxOMxyxTIaOwPM1/WgyRqww=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(261009220027099003)(261009223027099003)(261009221727099003)(261009221227099003)(261009223327099003)(6133799003)(18002099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021123027099003)(261026140227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xBRfbHZfy6MMe8Dipj5Lui2pWau0yvFe9OoyK4yCkQp4b3HOhTpRd04l1GFx?=
 =?us-ascii?Q?ZySCpLHSF0m08ZGuZB0jIcXAvYkqtO4+z/egVtuJeYiDNYZjHw1q30P7HMMM?=
 =?us-ascii?Q?oxtSVs4QNCcN+wQah+XbUtQNThUP0tWrgShImrFFArUvJZcym70phpB2k2B5?=
 =?us-ascii?Q?OMy0L0CNmSOx5YoyIOY0xVvt80X0t3LxP4j6Ru5M9lfmsfpgGlGLFaLk2Kw/?=
 =?us-ascii?Q?jCaACrFFWKqf4TCRJmltK2vImQNMLqIYJJcNa4OGA+WPu0+iDJTiSuNNdLdh?=
 =?us-ascii?Q?7jMjXwmIojoFmX8O5QEiIQSETud+Yy1IZUyWxnb9KvVIlrGBvLHBhdM6+7ad?=
 =?us-ascii?Q?XN9kvW/tfu6IUQc8LmEbmoT7Tkv6mm/LO3holf0Q6In1fxGhEG6/gXk3Dqrc?=
 =?us-ascii?Q?IrDXKVKNsKAj1qzbZTyS7L61/gmyOGyPyOA2FksgbxUSht/CbbivZwSZLsj4?=
 =?us-ascii?Q?TEeKWw5Tij2lJs1YR6CZF8tD3lr2JzBWAtce1lnxgVFFlwUT8r6bUrsjflqZ?=
 =?us-ascii?Q?z1xUtE5Ent50gOROfZR8yFYwOnCnpNxx+SSTD/6M2OiCTzj3dziE5SZil7et?=
 =?us-ascii?Q?wuyImOyWTA0OIkd3aaHMwmRHRyTkJTt1OR0MKKyHDGIsWLw+AkUtA18ILJIy?=
 =?us-ascii?Q?cSi28fOfBw7uOWQWNiBHTkqSTO2ftgHBTzy9qoix6VidIgRcA6qAxAfkc7Za?=
 =?us-ascii?Q?MJqdtWWGhZ+sK/wtMNHwev3J5+5J4DZnHp0qr7qGdmX8Gnij1OkvdpLNJnf1?=
 =?us-ascii?Q?no633asz/fNTSFLYr9xH4uzBZgXtlYf755gR1ZUNED+GSY6VTYoUjLgeRA4P?=
 =?us-ascii?Q?/OwM5mGlCE2jKm/NqXeoiEMqJwrf25xtA7hnJT1muhppLneoNy1B9jSAHD3B?=
 =?us-ascii?Q?YgKmmFlz9ROW1GsN9cWmv2P222ejrc5lnjgyU1NOVr5M4HpEK5yfAEFxwhTe?=
 =?us-ascii?Q?78rt2eh1RfAGFV03OeKS++EYy9YrsObqPhgNdlxcj5jscLHnV6MqPfZEWAFo?=
 =?us-ascii?Q?/meKvQonk20i744vM00gsDZqQtXh2BDS4gQyupv0Svquuf50ZbknWPU8dAlw?=
 =?us-ascii?Q?S0NtTpojl3se0/Lr7GRrNbiRgME+RbMO2sKcDzUnskzpP+wByS/vNB1KpKSi?=
 =?us-ascii?Q?ehGemBVuIfczxtj2a1InFbpjUKZ7mKUvpxWUNlbBb4FT0rjAe44ZqkUXKSe0?=
 =?us-ascii?Q?RB9rvzgDzUX1vp6jt+Kqh/WRwWJ3Bt4Lw3KwwZRN48fdZoLIRJc4tZdGJJ4+?=
 =?us-ascii?Q?qIifheRNP/WnMpaGWBoEnptLbia4ljGT679ZLghTCTSb2FyqO597/klKQ2Fz?=
 =?us-ascii?Q?dXFHkk3UJxX3B0GB/xG2mrEPquHGGhzlPohp53bM5QH5vZkGEyHeIyP2niw7?=
 =?us-ascii?Q?1jmPT8cOT25hKfW94pOX48TDTBnB2SNtkvv2EymJrG4/XpGJFL9e9xYVPvm0?=
 =?us-ascii?Q?tyF77eg2dq5gK8jpDEbBH2vR7DrhQBYuwTk3J55wtbpn9PQclkpNwzf26o8O?=
 =?us-ascii?Q?97wd2zb5UnRG03vL4eQQWav4FIoCUAdqQWpXA9oHu0esjrFpAKAT3lScSJSd?=
 =?us-ascii?Q?gN7l5qJ57KsgfGwMPJuE1uZtaB3a6tIlnrDsUxJtfT68wpbcaCrFMdPVY2i8?=
 =?us-ascii?Q?NYkSJmWU4maGpoYsjXap+kBzmSdRUlgTFLsHL/ce5t97Ja/jbZ8wonyQEBIs?=
 =?us-ascii?Q?LB5joMxsy15qov79czFz9mUbm8Q5mjFcmO3HKnXRQeKqFY41ceEmfuW1kZjy?=
 =?us-ascii?Q?WWJmDv+Qgt969lJ9XKNJOSoDWStZ+Aw=3D?=
X-Exchange-RoutingPolicyChecked: fSzx+HMKb3zdzZFMIT/PRkSYx8ot0uq+6cSQp5Qvl7GXFn1TB5XOboTyCj5yaAjr4i0vk8Zjjd0UDAa8hhxM/dOp8AU5/xzC4JfecDJ1/fnSQ5p0bUS23Ph3SBhXvDZdt30Yg/B6wrT/5OPb218tBZr3DWHsquKf8HouekeCkairkjbZxaflNzfJMyOPl6oYdaErWGhBIBw4wJh8Avt1VBsV12I19zvEsKQh2pGhtDAkC2ZcdQFSrBCu58eC1q82k6+RuzUqYhMDH3XOs/plZU75zGyBmJ8toa0lySSHw1CMNC01hs2g4Z66UHk9NhgXdxgCUchothny1mrK06juQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 24af6100-394d-4878-799a-08df5a93f4a3
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:12:42.7627 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1t9dXNSVYxUNx+DDR82vSd3fPfTWkDGbMbXJzoaqrLmvGo0MofuUyL17SmJvWc8Qw0tmkdYG/2L+13iOIHkVNXApcwDBY3gMKx42FPQPvjk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6128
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ARRAY_SIZE() lives in drmtest.h, which pulls in a lot of headers, so many
tools carry their own private copy. Add a dependency free igt_macros.h
and use it everywhere.

v2 -> v3:
 - Fix, patch 2 added an #include that shifted the
   hardcoded __LINE__ values the test compares, causing SIGABRT.
   Update the expected line numbers (Kamil Konieczny)
 - Add patch convert the remaining sizeof(a) / sizeof(type)
   (Krzysztof Niemiec)
v1 -> v2:
 - Don't include igt_macros.h from drmtest.h, include it where needed
   (Jani)
 - Keep includes in alphabetical order (Kamil)
 - Also convert open-coded sizeof(a) / sizeof(a[0]) (Krzysztof)
 - Split into three patches

Sebastian Brzezinka (4):
  lib/igt_macros: Add dependency-free header and use it for ARRAY_SIZE
  lib: Include igt_macros.h where ARRAY_SIZE() is used
  Use ARRAY_SIZE() instead of open-coded sizeof(a) / sizeof(a[0])
  tests: Use ARRAY_SIZE() for sizeof(a) / sizeof(type) element counts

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
 lib/tests/igt_describe.c                      | 21 +++++++-------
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
 tests/chamelium/kms_chamelium_audio.c         |  8 +++---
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
 tests/kms_writeback.c                         |  3 +-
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
 296 files changed, 369 insertions(+), 83 deletions(-)
 create mode 100644 lib/igt_macros.h

-- 
2.56.1

