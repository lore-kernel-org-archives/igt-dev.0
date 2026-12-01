Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9011C606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 01:15:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ffgvkRVx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 433A910E354;
	Tue,  1 Dec 2026 01:15:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2DDD10E088
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 01:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796087645; x=1827623645;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=zjyLzKfB1SKaLiU74ZFVqNfvJT4LaYOUpyHgfIT/MAY=;
 b=ffgvkRVxUVQnuCXmtcODrUf9cg3htAOAbiKRw3brIXCUbUEB16aJ7CEg
 PEl0gIHg4nqjmP5/3e6hfljeuEvF/ZDuoTDacMHwDj2ZWYS6v0OMg4ZT5
 MmtgaJsdlY9r8RfYx2EWgQF9U51nxraQeGMTlcl2QvafZ6j04oktlUoCP
 gQo1AtdxnfnpWmt7n744G/g3hDPdTQuckBKUrG6VoORJ+CIgHz7jT0eef
 MNlECTlDdDOYNQsQ5ZhHD1pR5o/SlfBjXAgTFLFbzKgn4wun4/v2n70Jn
 BiGnrAVjIm/7+pYzlmUWBFGVoW/Tyk8rwUY7VbsYIKajw3kMVd1lGcLr5 Q==;
X-CSE-ConnectionGUID: j45oPctZT1GEUMS2zcd3hg==
X-CSE-MsgGUID: O3n/R9LrTvSZdeXpaXpulQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5039955"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5039955"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:05 -0800
X-CSE-ConnectionGUID: l1QW0YH5Q9CowLEJpAwdHw==
X-CSE-MsgGUID: eFbtB6rfQm2/0oxhqBncnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13321591"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 17:14:04 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 17:14:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.25) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 17:14:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XU8V0VsBmPON2ZMeu/PfXF6HL3xvfiPbh5kUgJ2kEH+ShRqLof+bncsFuHBSMCcz660/GMmfaetPEkmm8z/nuPeC8CkSDa2Z11JOgtI1rthF/Y9xW9OmFa934t3432NDxGD15f5dwB0P+t+vUs8nj+LwIk7oL4du9zcnfAlmb/7PonwTGHvWuDkaEtC7XoIWLrvf9hdq22HFbfGSbHnSnM5tYSrUHHfigGDsl7v94O3EVqRrO0tYFbFwdeMymQ52tCLGauU2fTiqP9V+0JTEPYpAyVgman9re4Z3uCMyk8ZJTOAerlk+pZySIKU0ScNCiTcAXYK3I9FfXkuXVlHC4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zjyLzKfB1SKaLiU74ZFVqNfvJT4LaYOUpyHgfIT/MAY=;
 b=lpolnWIqFypwE33630648iNiWP046CdwrVV8LStG2uFek4I5kneWkZmStHxZ1O9lYGiRWaJHfQDLmibJpOOgeje0gJGHufMRUNdALpEOH+SSY+lBHRLMXOMZEIFjeIO6hVCZu1S1jmD3x14/QMgMxL1nxtbUlpgSyGLb18YN8hbp+DTBpZ/CzJKiMCfPLGpooSAdnpAjTlMYpg0ET3DMxwFL+hekCYxyz3FGiw86hMMRwtipR6mmopJ6id0WMMowVf/2pZaygDj/FbGq5YBMOTE4fVIIJjYQjjJ4+kKdcoyE2ZuipggNJe1CRpCteM7hKCy/7jBdFzVEc3unbQSJ+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DM4PR11MB7374.namprd11.prod.outlook.com (2603:10b6:8:102::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Tue, 1 Dec 2026 01:14:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 01:14:01 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: <kamil.konieczny@linux.intel.com>, <sebastian.brzezinka@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH i-g-t v5 00/11] drm-ras library, tool and retired pages test
Date: Mon, 30 Nov 2026 20:13:55 -0500
Message-ID: <cover.1796078753.git.rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR05CA0189.namprd05.prod.outlook.com
 (2603:10b6:a03:330::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DM4PR11MB7374:EE_
X-MS-Office365-Filtering-Correlation-Id: 1461e344-f7a3-4c30-53c1-08df4f486213
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261009223027099003|18002099003|6133799003|261022105027099003|10067099003|260925021311599003|260925021911599003|260925022911599003|11063799006|56012099006|261102123227099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: 3E1ng3fxEwK0TXNRD/gy5jcCrP72tfNqgMYFpT5kELry805/1RLxRMTljQ2rLEGCGLEu3EolYcLjrQt1ISPT1cHLqFnHWpgJ+Lfu7VRK3QnANGYYnub8n0dtsRuk1a71QBceNofYIgB+Fe4pes7PqHfziquIOvyre40B3n2jfeMpRDgjLyqSYvB9UOxqzmAqQuMW13H82+wXQuTkE8CQlPZdlyHYKkKtP5Nv79EnjbolSht/Kd/C/gn1aqhWBJ45YMCXaDkzsnS4dJ16uYS4Imm8iPENfmkp85CBXhKXY9l6TjCB2HaVUVLJjxHGnLNo/eFWpWpdnkqCl7lVtcwbnHn6WJCgqrLRQ3BgdAlqm9LKHl7MkU2J8KVjNsjdreEBZNT7/U8cBTnRNBLQu90NAhP3OgdhSi7ASsioUm6HEbL0Ql5+12KizkYsvutKzBKqmwVZYiYrlESZOSmyCZWEevcEm/tr9hpddsYCIY6fIZhW0MriZuHJ68l0/VmnsMRR01S7YhsWfvixri/u/YNsHx5iFLEhG8sF8Su4NDwH1oMiuS06pXr+EmsDnSq4d5gsV4MTZJzYxAUI9nD/h/DrDMVpCfqeZ/G+sLR8u1nVDuQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261009223027099003)(18002099003)(6133799003)(261022105027099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(11063799006)(56012099006)(261102123227099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+HsWYkpQw06bSzRp5Jrio95KgjFQKwenMV+dMzUNsvNeBC2WaM96R3r6VYvX?=
 =?us-ascii?Q?O8Bgztg8JOKymQIBVxQF+llH7CjE/ldijgISQmNuBBCGAsx1BkOjLusYeiRk?=
 =?us-ascii?Q?7LK120iY7iddiubHHL0054BTSbnLEaaBWymu7NJnyJ+Pcpvax/QR8abNnS/0?=
 =?us-ascii?Q?1TJ1qPnkm42OfMt0EzD5dmKYJ7g1ILM6wl4tq57SiL+W/ximx/aND26x9u8A?=
 =?us-ascii?Q?AZS+t8C+J2v2Iz6s3ckhIFFji218sz6P6kurZLsrNszBYkEMx4bYnE6uNBlD?=
 =?us-ascii?Q?rhn8FRka251u5jjKwwZkMIfjTLycyiPvIqg4MKu5WUfc0LgKqGzvuiHjXQck?=
 =?us-ascii?Q?tdStyYN84S59jh0LN+a54MXCMUtY9fWqevei13GEGGoT+hwmLewxz235sPA8?=
 =?us-ascii?Q?3xmNO7qLC3RGhmYKhIrr5KyDPPSTRegXHlvYeA3SD7PqbiZgYtzVK3AKg+TY?=
 =?us-ascii?Q?E4jDXEnVgNiz/k/E/F9UEhKbspJVVd9sBLYcvdHl5zDmT0V6oi+gpe9I4hE/?=
 =?us-ascii?Q?dNuRQQkRDFVN9V+FeERJaOp8pPbiRKA54eJ/XMN+SQ3Mxi+niE4crc+ocDtP?=
 =?us-ascii?Q?vYz6mtiG5WaH7VWJ+2SguiwUXDHEYNxF/Ad4BKsh5+9OI9OKwXVJB7k/dcFp?=
 =?us-ascii?Q?d9YvbnAeDeviGCyFvgU/hkhPY05/Whf+AGEmwvhYLQha9STLJnU/kydI1j/g?=
 =?us-ascii?Q?DjDyuJTNmg62L933no7XNtVWmBf9AzDPJyZLiblr7JVJC2z6urcTFr1ICGAK?=
 =?us-ascii?Q?ol5u8JFkzs0z1ncqpD3jj9K6ttYZmHuZU8/beY9P2BbCfdg7IiYAS8Mw/GgQ?=
 =?us-ascii?Q?efHPR3gmr1gs6tBBbj93bNAktcGq5Bkl5Q3QasZhcSurr4BjvDBBUtoPk+im?=
 =?us-ascii?Q?+YjBMzUiIMjEYpWA6KdBudRrqSGb6cVdtlUDD69wynJjkRXSUh9zqI2VKTdZ?=
 =?us-ascii?Q?fHe39Wb2oUeaBc0RvG0TDCzFDnAKaQ0H4f6ZbuR03oWqARaoxqTPaMurqq7+?=
 =?us-ascii?Q?4RvVENwCqZafiyc9yKngqHqD4q1Y4aDizv3Mgv7tzzVtududP3mueiMnS9r1?=
 =?us-ascii?Q?gxh5QbnDUj2XHy7aZZTq/2P1VQJUHch6/dDk6I0aFGBYl3Z8Adc55uT6Ytkz?=
 =?us-ascii?Q?sKbI2qplkWqSwO2CiI0XcMf4t2rg8DrZ9gBkfKjzo1NCCrZlUEdeQ1pvQpQb?=
 =?us-ascii?Q?wSTf3Jn46uRMMKyEzOJYGXIbyq21F+3BOcuQeW7cSqQPtbSyIyazw5F2/HFO?=
 =?us-ascii?Q?Hsu9UWtteUFvsUYCYAvijuQkgBQhnWxk+nMHZ7UPB06OieZMYpouiOeXxYmC?=
 =?us-ascii?Q?MiUwCwr/7UefGuCqWkx3YgiUztcA3xsQ/Faa3jpRxMj4+fWEHoXxgp+aJhIw?=
 =?us-ascii?Q?yKDOr4Ypl+riZtW1kpjf1mTSzru+cmHK5XO+yJ3J3NFVHTG4MJhTrCDFVr5D?=
 =?us-ascii?Q?GV93V5joxBSwUzb08cKZc0AQuP4HbrUkERZCIp7Y/oBzESqoalzDJRX/xhQx?=
 =?us-ascii?Q?G/FnWN+r+4IgnRLKGyIhjixCVnZfCKBNe3j0LY9Vc4kgEpjVo21PgAS4Y3LH?=
 =?us-ascii?Q?dBrZhfKD2IQCG0aJMVVwWFz1LMvW9bVFAFBIJpQpkc1yfAsQcoJ4/RvtRbpC?=
 =?us-ascii?Q?Dbfi167PiAyvJIcdOAi1holEVWMji9tYQBUKYVr9o4walx55rO2ruwxu8Di4?=
 =?us-ascii?Q?msrPw9VeoyaTgnscIfDF6SH7p+A6wWDa3WY2T7eodbHePtEDDasRIM13G4zY?=
 =?us-ascii?Q?8jkouCXpzA=3D=3D?=
X-Exchange-RoutingPolicyChecked: i1AlIhHKsP6KO3bJ90YXhnj4dbA8mc9AW78/DyXqKixtXLdC8uHOCx7AKPsZg9SyDswPkCYqlEuBd9TH6w8+cwJeEPpnWJVkotto/+qfLNgJxzbZH9G1HkDp40TLBIhsnXViCMqz5JmuK1AD70dd7/kW2xQBE56XsaCW4nIJsUYYDuuMZOyyDDc1762UQon9ML/Eap6STVfNVJynYhaCKpTEeMMJQ/qkYDBoEu/qebPQ9BslZh7tGM3ImnRWpE+s73DEHOW2Hrn9FpB/Vo/sIY2ueoCyYyDN7mAIrG6kXUqn5in/LycD9gdrL8hknwZRqsdUXQWJPKHEZaeTBBN9pA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1461e344-f7a3-4c30-53c1-08df4f486213
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 01:14:01.3955 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0Xdt+DlKrMxdzjetC3+x0A0SgjaopnL9MRrySuLo2t0UAZ3gUCt8XmwIkc60X8wUyHVJyFgAXvj05LuzwbKWOQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7374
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Library helpers, a drm_ras tool and an xe test for the drm-ras error
counters, telemetry and retired pages.

v5:
 - Link the tool against only the drm-ras netlink library and the tool
   stubs, not the whole igt library (Kamil, Sebastian). This adds two
   small igt_tools_stub patches.
 - Rebase on master.

Kernel series:
https://lore.kernel.org/dri-devel/cover.1796060999.git.rodrigo.vivi@intel.com/

Branch:
https://gitlab.freedesktop.org/rodrigovivi/igt-gpu-tools/-/commits/drm-ras-lib-v5

Thanks,
Rodrigo.

Rodrigo Vivi (11):
  lib/igt_drm_ras_nl: Add node and error counter listing
  lib/igt_tools_stub: Add igt_gettime() and igt_nsec_elapsed()
  lib/igt_tools_stub: Do not print debug messages
  tools/drm_ras: Add a DRM RAS netlink tool
  drm-uapi/drm_ras: Sync with kernel c95c93b6e26c
  lib/igt_drm_ras_nl: Add telemetry helpers
  tools/drm_ras: Show and set telemetry fields
  drm-uapi/drm_ras: Sync with kernel for retired pages
  lib/igt_drm_ras_nl: Add retired pages helpers
  tools/drm_ras: Show retired pages
  tests/intel/xe_drm_ras: Test retired pages

 include/drm-uapi/drm_ras.h |  68 +++++-
 lib/igt_drm_ras_nl.c       | 421 +++++++++++++++++++++++++++++++++++++
 lib/igt_drm_ras_nl.h       |  78 +++++++
 lib/igt_tools_stub.c       |  27 ++-
 lib/meson.build            |  11 +
 tests/intel/xe_drm_ras.c   | 217 +++++++++++++++++++
 tests/meson.build          |   1 +
 tools/drm_ras.c            | 253 ++++++++++++++++++++++
 tools/meson.build          |   7 +
 9 files changed, 1076 insertions(+), 7 deletions(-)
 create mode 100644 tests/intel/xe_drm_ras.c
 create mode 100644 tools/drm_ras.c

-- 
2.56.0

