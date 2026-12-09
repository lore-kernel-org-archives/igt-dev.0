Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F93B606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 22:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MU5cT4zv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE29510E217;
	Wed,  9 Dec 2026 22:42:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 055BF112726
 for <igt-dev@lists.freedesktop.org>; Wed,  9 Dec 2026 22:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796855984; x=1828391984;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=kmULETeNCMTtLUI/BkcJDIJ/HutkW5JQ6AmYBrcfVjU=;
 b=MU5cT4zvPzOfAFygIO/bU+Ep2Y8U2lNpcTa0d3+IfoPXBCtlCc8K473a
 GFWsq1xtBvhvIoYfQcjXz7tD0dnV8wP7au9z6i0CEMelS6MR+t3rOdN51
 yk//EJjJCSP/D/ig474GR/T7NKnAqmb05atMKNlEKiNv0H2/mKb1ZF/eE
 ereEyOTyeC0wLovZXWVeFlM8ggwCnMJDdp2mYR/NryeAHrHDoWfPyB3NN
 ZlcKlPiVAaBgvfh1yY3j2W+q3TupUJw34XPd5NpFe3jIZWmcGkO/BaJjq
 S7Z9L8faTJp7RBfVclGJ6ryXoIVlSOhOJ3ySXE05WQRuD9+u0GwVpJ36J w==;
X-CSE-ConnectionGUID: 6C6xVimoSo2HCD+dj3EFVw==
X-CSE-MsgGUID: j/L6Hy3DTxiCO43lWhMGNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5746553"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5746553"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:33 -0800
X-CSE-ConnectionGUID: HzRJObIKRI6ZPgBXobT1iw==
X-CSE-MsgGUID: mzQX0o3LSfCc+O7PiY1yXw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15938596"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:39:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:33 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:39:33 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.39) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:39:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=W8PUetgZLVSDKH6Fhs5MNrmnH/IVhlx6Dd7ilYrKS9Ii0TwzhUuVF6SAgJX4vzZaf29gTvc9s28gDPiFAKBoXLBdXA2q3fcVZTwxc067g9kHCTSZ8+iUCoMjHu8oub7id7pJq+jEYf0elEWwYZJZ/8J/xqpQRflP77jQyZ98P4VBe9bKufrluEDs2hTZ8cxqfwkZNAneA27vQ/7aTDxD0rFxhQzBq6S1PSwRrQqAXwhmhD9LuHwRxfdvORn5X75j+D0YdCDe0AC0Sar9Ib10CRjC4Z4FRA7y7fAj2tyqYTLnNb43+lE28MbA/kmXUdUTHDXEn/cETUkNV0OsiLtXXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kmULETeNCMTtLUI/BkcJDIJ/HutkW5JQ6AmYBrcfVjU=;
 b=HoSoXkwsnqjAWPKMFzrolsChrUVKU4BiUoF8JNCgO6oNjNJAVthCpII0jguRv2/XOWDvQPSvRz5OtTB+JaH58vih9xnX9H7edjVXpvvMWnN0nRrYZSoc6+mDRVZIuNfhf+iMiG5ZfivCM2YzqNliBPeAMFr1JiABvVVCso256osADYCIgiFBLkC/jzSyEjKsXMm0PcabnVO2nGcE18XazCbbK+x7PrDZknlkxFOWVw/5XDtxcb2G/4stftOS8SyrMPPpRVzpCjy/rWKPSUHxsSghEOPtcdomyrbG/Bjo4xwu7ZEV7TujFa4Aj9cpdJMjZasMkBxK5/AytDJW4sSnDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM6PR11MB4595.namprd11.prod.outlook.com (2603:10b6:5:2ac::16) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.9; Wed, 9 Dec 2026 22:39:30 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:39:30 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t 0/2] tests/intel/xe_query: Add query-workarounds
Date: Wed,  9 Dec 2026 17:39:17 -0500
Message-ID: <cover.1796855763.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ2P221CA0001.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:a03:5db::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM6PR11MB4595:EE_
X-MS-Office365-Filtering-Correlation-Id: cb99f490-e18e-486d-ef9c-08df564549fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|5023799004|18002099003|260925022911599003|10067099003|260925021911599003|260925021311599003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: E0jjRXCLaVf5f3zFyzlletOxdkKe9GXoqN2UaGa52YM1UB9fPz9bC+MIXYZoF/t0NMBi0ks/HUDP2SUVJnjJQFwG3UZaXx2ton7MAbDWv4o5JsMdxPfMosRHRJRUqovSmYk75NILMzjVPDrxNVyZMn5HJi5C09dh+vPq5Y0pksP9EkXfD8xTQLQxQx9yA3jWf8HorVkW+6vyE0BtYSZejU1HlaI37rAmHx01SilqzqhKcTZBwtXTK6TfdMKEzCEt+oeSAaQ2m3wUZtph46XVUb1twid1kw24Ubx+CFZgXre/cGYk3g6Fi3IhUyBYOVfEqSJ0wrGt6JZrNvCg8gD1tanxqMeNXgOFsjmIih0TGJ47C4YDjCSPvnQ0BgOce4z0hdQScNKeWRuAVl01e5o1PHFXvicHSKJRDDFCqlHwLeEW2PmmicLPWwpqR/TRBZSc0f00vSIkZjswwXCJWdKUWqem5qk9u5G61xbcxvVe569o2yZErvEJNVLLvB81WxlzA2ocx1lRO/kHWEjKo0Zlr9JmXj2XDUea7iACnziqLZSBJGOvCfTouWIPbHR1Kd79edKA0X5k6E7359f1S7aiEYBsaCLt6RxjBczbVxm0SQ4EPoHsDUvQlP8oVfm9t2IM
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(5023799004)(18002099003)(260925022911599003)(10067099003)(260925021911599003)(260925021311599003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yqTzOWWFS+Kl4MGTvDsIokQvLezg6AiFqTltfVqqdQpAsbTslun3wXvRhi1V?=
 =?us-ascii?Q?hYzo5U6+VCoLkyup4CUuwUhf2IQsB4cT210hLwq3rS7Zl9a25I/gwZN8/moe?=
 =?us-ascii?Q?7g0WeIbmGSKGf4eqKreWqYQ5MFtUaWu6AywpSBRVQK3Vz2nyplmfvbu9R+3k?=
 =?us-ascii?Q?ha3df+a7UwTV5Fxbai/M0Zbg4r/5Slq2S+IbQZ7MJ4Ug3yJTLUoh/4uCPicc?=
 =?us-ascii?Q?eXkcFVjnYvF1OS/0PKmWTtbBGlUAGNQ3eiHSxreEnKQpgRGDBRkLvjoNbFIz?=
 =?us-ascii?Q?vSwIL4wtmK6VhVfHmIhVswiH8mF3iQiFlPHnwpge6ti/9vgLokbWXL9//OaR?=
 =?us-ascii?Q?3TdLdPy1l7IU16vfjEZG57BItuc01sk+5Oh7/iyuVyYyPf3ZV3iiON5bvx0/?=
 =?us-ascii?Q?Xb4VD2aRFW56wrdwpS2hn9cMNioJjqXSy63oXavLfxrW0KQs6l0LBTMftiMQ?=
 =?us-ascii?Q?fnwlFkr0mMWudbJtkCob+JHI2Sg3b8ZqPf3bDXpVGKhm+9JXlan5GxR8+8YC?=
 =?us-ascii?Q?MO/VvkgJL+2Y5wkDPbK9GQIvJSQqLQlXBKg0xcA7kDaA485gO/vnryYIOxJP?=
 =?us-ascii?Q?e6lgGLaNFuqkU/+OhvTdANMUloh4kYOs3rlhyI2elRXh6fH5/7nja+zSZPP9?=
 =?us-ascii?Q?IhwfiaxQOHu/0jMRDZgrUXAoYrXYqwypgxYxEiTpe7bo9nK5aF7WbMC4aPDD?=
 =?us-ascii?Q?NvOI6UFtf9Ugy/ORJPCOZJEn6M5A943M4zEId5wEYL708/ydkLqektxqDth6?=
 =?us-ascii?Q?0wRQpTaXsptcRCHU/lkCDGXQiUiQZNV76Li8XkDCEdXtV+aXoDpCs6cDpxnM?=
 =?us-ascii?Q?Y341VsRLxXbRx5KPYSYjBSD6nR5WxpD8nf3pnNLssPPBpY1qspP3WZNg6NHR?=
 =?us-ascii?Q?G6b/1wh0G/SixsCXDBhpqwpxldrVqGmghXsx7O67OF4HZzlLNfNb0Zz4cZfR?=
 =?us-ascii?Q?B6ufExmb46xrrEWcYEiGuMssoU3Is36IzLNO/C3BKzrcY7pHd5syG1LpK/Ub?=
 =?us-ascii?Q?rurMqNZrE99Yka7BrzXc09u7JUQb4lf00cpF52/ClP1OdBeoElAqzLkkXhJi?=
 =?us-ascii?Q?uqS94M0fClfKmCWyZNc3d/xAudIAtpOu2rNomv35v3MGe/xGIppS77sHD3/d?=
 =?us-ascii?Q?Fy3CJDmI1SmkJ/ADp0UFaVBLQ1oKA7IMl9FjgTIx6njA0SnUcYDsWPx5ZoED?=
 =?us-ascii?Q?sWMQ0ZAwUYa7dOdr9toFVemINAWdqShiLs3WeHS3UhdSQM1Ca/j0/Bo+zLd+?=
 =?us-ascii?Q?KW2OzTtrv3mqES7yLDmk5a4J8mUlehmsytV6mUd3RTpf032dARMC2TZSZPPH?=
 =?us-ascii?Q?tLvtTudyVn06S8mZ+IZZj7cKJz2By3fAa4bMGPztTfRoB/Y0Yu2ut1dNwEfh?=
 =?us-ascii?Q?S0h8sMNVJzg0bW/mYhtR4Ewxsa0AWgUBd1hglURQt266Qe9KlhBfIY03tVNc?=
 =?us-ascii?Q?L5w/xomWhi15kpSOo0KxYUcj3U55a2x6SVksZDjyPYL+/ybqLJwJYDKz+/lB?=
 =?us-ascii?Q?USX9tnvKwg7c3mm8Q6k4bDlrPvpqhWCmH6wO6cO2SQka5JXBf2fKyJcfdgF+?=
 =?us-ascii?Q?a94GA1GFuIms/NCsOPCy9u2gobVodlgLHn6n+zflkEUsKwNLc4DmW9agoowx?=
 =?us-ascii?Q?hLRcnKDkWV/w0SpoglHF5kyByUUtKnY5Mf4hslCgcMs6I7El7RHJOMdfHcTH?=
 =?us-ascii?Q?6U+qzuMuYRP/43QTuLcT7iOaSw5qVFs+Aa8Cx2STqCOXsQ7vHVddgC9Dbuf1?=
 =?us-ascii?Q?5MKv9G/tMQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Kl03jydE86R+XiaZSphd2K1tzwR+fPMwXn/2NMM6YfN/jENXFllEze/asYmZ/UVixN7ndD7t9pwso5NIjT/bMGc1s5SqQmztR2le2cBZB9opYX9IurK9uGz86t/iDJ8xrdMsx1I8U0auSz2navbSPsM1suU7n6FM82EU+KIxfzILfSTt1w36rc1wpKf3QOOKXXyh/Eqb6PMZaSyV1k9A650nSfaaBz1kyb08AYwIfhxpe6N5+DQlAuCMqvpAJ0leTTKZucubjPaOuzDqqWQ9GHKlt3u2NgxAhaPQz9IA7GfDEczqJU8Y6M7oFp/jIyrNDS+BPFsl8ozvhrkpIsDuMA==
X-MS-Exchange-CrossTenant-Network-Message-Id: cb99f490-e18e-486d-ef9c-08df564549fb
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:39:30.6901 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: s9KkFuZQUk/lB6cpQkou+8b47NRm7dBrj2a7BoYTMj2/G8I1scmQyFx6FBHd6NXLrCMUQ9XUi1QuHbmxfmPB+w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4595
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

Test for the new xe workarounds query. It compares the query with the
workarounds debugfs and checks the size, flags and ordering. It skips
on kernels without the query.

Kernel: https://lore.kernel.org/r/cover.1796855765.git.rodrigo.vivi@intel.com

An AI coding assistant wrote most of the test. I reviewed and tested
it.

Rodrigo Vivi (2):
  drm-uapi/xe: Sync with workarounds query
  tests/intel/xe_query: Add query-workarounds

 include/drm-uapi/xe_drm.h |  45 ++++++++++++++++
 tests/intel/xe_query.c    | 111 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 156 insertions(+)

-- 
2.56.0

