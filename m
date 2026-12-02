Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D21F606A322
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KydAjIEj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E73010E435;
	Wed,  2 Dec 2026 10:09:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AB38910E435
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796206092; x=1827742092;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=eka5sgnk6jOKllVYUirJU6Ipfu4Z2IBofpz9PxYAnFY=;
 b=KydAjIEj1Cp2OmMyXMQOX6NOuTs7tL8xHDF4mTymOgXAVb12KDYHq4+N
 /MG9nMz9vWP/SktvjQSiz/B+rCD0Szedme9I+ZZIZSKpLcA5BJqIPzTJk
 iCyluf3gJU01fWdAT5qDQU7Szr8UIyAPArawGq0wrj/bHfhlJy756TafL
 O7LtIpRuSNVBOERrcEy7OOwRjKwte/Ikx473A5C67fg5FUNEc74XAbpEN
 dMLq6OkeFb9SCnEnaQsm7QQFxCNxsuvZOb6yavqEVKtmjOVm4em64SYtj
 ViOy8HnJ1HEYnUEga/B6U9OJigGON0cO0r2XBJWYYV8lug6JG7LCnYqa2 A==;
X-CSE-ConnectionGUID: tG85+6/BQa6P+TEXakIg2w==
X-CSE-MsgGUID: FzjEUfjxQYOgUqqHVGnFPA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5139954"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5139954"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:12 -0800
X-CSE-ConnectionGUID: F1bF8OxRTcmzth11s4j/RQ==
X-CSE-MsgGUID: 7kJbHT5oSv61KKc81d3jjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15238619"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:08:10 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.14) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LsYQe3lhHMATa26CavAD0kkCefOqL2ewVBhyW9z2X2Y1nDd0Mi6kZI7/09UlKxCTw8wpcNX9m/v1PvVhiccpOLefowDiEnI2LZ0m/UyxY70H+zrpUDwLfDJSJamzE/o9YVfW1fpBQG3tH7dEebP+tyw3wUZpW+kYN6U5FCpk4UgZzpudrwT4WZF04v37i0DMQ+V+O8+u8DFsICewA2jCiplhuZiPNIAsRVersl9gxbABIDib1qgXO5PFAZVknfdFGk29xbR7LkOhdECd5zH3vUmNIL3o8+SCg4T0ooJfEQmeqljDv1RqLVTPmV9cJyarJHb0BtoTVxaM4tRhhiw9fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eka5sgnk6jOKllVYUirJU6Ipfu4Z2IBofpz9PxYAnFY=;
 b=Hnb/sxhv/SnkVrnpAbJ9ij1So3NaY7NfWF8mch4AK6v8QvblITh5Sombzgk1Uz46pDMezkZiIWuRGYgKjOpdHb77PpRev/8IE4aU5lz7gxxJm/kcn3Ay3OX9mL9LwGSRMC7StFV9bloywduxEmrrZgZVPKaVEIIAZdOESXHQj8IkwBYZamkZbYpTdC8HJJ5VoMXhq1GVuVSRNFBkjB5vz/wGSljLhEa01JPObt09GDK0dJfsqdXBsCQ+8CnwPRziOkMJXu26FZ061gujltSp7W/GPnzjVgCSsf+7pYwLo6d7Hekjc+uD2f3f3/xs+J3fbaq8lpngX0gmNAaYdfdk3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by LV8PR11MB8583.namprd11.prod.outlook.com
 (2603:10b6:408:1ec::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:07:59 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:07:59 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Andi Shyti <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Krzysztof Karas <krzysztof.karas@intel.com>
Subject: [PATCH i-g-t 0/2] tests/intel/gem_userptr_blits: Prevent skips and
 failures in the test
Date: Wed,  2 Dec 2026 10:07:44 +0000
Message-Id: <20261202100746.785372-1-krzysztof.karas@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|LV8PR11MB8583:EE_
X-MS-Office365-Filtering-Correlation-Id: b8f31924-6a47-46f2-a8e8-08df505c2486
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: cM8Xuk3QJ5OGChiC1pGwkTpFmDQnOcQxa2PTC5IMrHMAt+Iq32CNjwobSjldJFVkYq/ItD+KGDfrl4TsFV1lHwPJqS2XTmCYqdP9DaKITYRlWxr1rOfs6l1UUWH3SXYG7MCdP43ogZAg0RPielNjxNCxaQ6RZZWJ9JmJwI5j1vLJmD4pXrgRKd6w6DUwZVjIUXUMOK69MDfl4wjQZ9NdBlilX4CyB4PwRTLZFPCxvEMVPah3yrB/9Ktd1D6GKR3qZjL/peVvEYbWLqszs+9qGWSKMotKzxyBeMzV4iW+risNdEZJgp+0i9GZ+5bXyKuzfuF0EhLqOGvdDrbTtTeqcMjOZ2vKHuSThkXinPVNj+FlHpI1ecuvSCSOplU/TsAhmMCUDGay/ydN0MxFDD6wyMCmuceiNCnoCScZz0f9JUjTkUITD7DmkaBuCdx712TMTIP0nIiIssXQjs2AA0eW5v6sbwnk+vqJFD7WVU9iGvAAKOCon4XzVpfmrTrFAy5fycAQ9VJbyq4qsebqDwOsmMV3W0fWBzaGog8uID0r90CSTpwvSpDM3nXYcJpPVFKjw08Co6egOh/PMREzUI0WhGJZ7Oq2ITOF03/9W8+xfmij9c3dmSowDZevn3Bky4NvhGfNd52nX9IMs9C4KLV0hlGhuzQj64h6As+Yq6pDoEU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gZQVwe5omlbgmu/djDr1DCQLYxM2tv+Ce38O7r7UVdGqsWBpFXpjhCsh6Zr9?=
 =?us-ascii?Q?9a7Fcm6p6bx1ImUh0NrfVfSLdnLBOFK10cn/p2ZUxI7zfFzJihNcAXhQxM5f?=
 =?us-ascii?Q?Y5vDBBbK5yaanMFtWYrNIkq4l6zr0BjKIjNzzk0RTTlzYyDfwiD0SQ0W6ZJw?=
 =?us-ascii?Q?HDk6tLnf4XHT+Fys4IMynlyMQ0n2pwtXzt9lyg2qnLLx7+HRXY4/ecx4srr5?=
 =?us-ascii?Q?QNgQC+INtXUt31rrN4BLLVmLqgzM+eL0Q1Rmml6M8YAAw9fvHWjxIm5dzVju?=
 =?us-ascii?Q?CSDwf7ytJy3FHz5LmvOCjI/FmTYdyJKDTx8vpp6H4Kg26Ln7Kh4jDRwltv2B?=
 =?us-ascii?Q?7Dyp0huH4QowOuNb3THqzxSwrbLeG/WfsxH5mPIxsN3kPoUY/xd2DwseUzgb?=
 =?us-ascii?Q?y3g2g+NFYH7Q2sX5bZXCvbgT6qMxu0RvQStZPunTu0s935FXS7hImM6kZeIB?=
 =?us-ascii?Q?HOyHqe7i8sNFdpWEWu9nubbAEdXOAovK1kw/OJhNi99quDVNFIctVbLm6fEK?=
 =?us-ascii?Q?s8c4EsdpMYJ0Re+gNBBacrDbmnM4C60KOlmUGBI24vL3mO8a4NK5FDWlIhad?=
 =?us-ascii?Q?B7kn4ngqZSC3IACm1UeKeYzTu8b02XAUNwRy+XhnjGVi23nyrBwvSyQUMhgY?=
 =?us-ascii?Q?Ep+sm3rAwpK5QQ56x2ii0COTF4jaYpe8HXWFGkjkHf6g9helhzb8qqTJZSni?=
 =?us-ascii?Q?cwtmTWTmyO5pZ8inV7TTRswbsyeJZ1FMdHeoLZ9DfyDGCNvg+0sfWAtVCSMn?=
 =?us-ascii?Q?I5nimedxnm+iLjPiVIsUtp+7iGYYT1uT4guWsZSPq+3x/qSgqYC9/GUPyAys?=
 =?us-ascii?Q?33SMDFsGIqyVc4vMuaIC8ijJd3beQbUG8/ZHKBdIftsrxaqncsTU5034wid+?=
 =?us-ascii?Q?oo/BTzbX/W0lFn2/bC1Nf39GhBM+So2qcbgapGFFzP4X32qhVRLuCA0Ynhb4?=
 =?us-ascii?Q?7WxlHgR6MpRggiJZxOYrNRwYhZwvhjJJdN6tZaU2CDjGJp9xEfG0AM3kuc33?=
 =?us-ascii?Q?ny8S5LANIoOEGKlEHAwVtq9UWwFQ095mb95LLePvQN4Hqt6/tqFRF2lYYJzL?=
 =?us-ascii?Q?lCye5eOoCq4zbMN2hAS5VQlyvC+dlCfF3Yn98E2YUm3Ka2N1VcjtrlwltTsZ?=
 =?us-ascii?Q?F+FlHrmoFeoLctaojuAfT/oXjClnLFZ7kU38Khh6e7WUFXrEYq3+0DvUXNps?=
 =?us-ascii?Q?j2quhWr7XTA3lNIB7MriPXDSJVF897b82Qap0O+meQH+2zffEemx4gKI40ki?=
 =?us-ascii?Q?5qZj/pWhAPQVBsqxhTPfyglzx6f/efAglENDM+u6y8vpjB3C24PNvR1iMwS7?=
 =?us-ascii?Q?XMwLGfAWC+owpKuV2sj4SA4y0yCEQIbRCo2nJLcr2nUe3Lz2RykrXUWIK1Qm?=
 =?us-ascii?Q?8rl7bskgmP3GPIQdvRj//OyPob8knsbG5i8P52jOKZ38KC0IRstG+d/yk7AR?=
 =?us-ascii?Q?xwsT5tFd4sWdM6e3xuV+xa9h6aa+TAd8WaZTM9t55jp32kJBhGO7L5QQmTOf?=
 =?us-ascii?Q?UmPnnk1KnIrQVoVU2LG2wDyjahPMAnrToMR+O2cyBUd3QJuBQuhmLHlnAc2F?=
 =?us-ascii?Q?swOlHnEvwJlk67rOaCF6BnyHg/R/wL4AtVwUqJe5MnD3japASnYrZUOsk3Ra?=
 =?us-ascii?Q?Jxsrnr7nFbnsN1VeoF46YdDfl7zTf2irw/acLdE2T9DGxYlYbjHovlE95QLI?=
 =?us-ascii?Q?Ccq+4F/yGkmvssB8i54y3BYMFwVMueqJnCIY4OLFl9vb8gWzMG2ywT148Tmr?=
 =?us-ascii?Q?puhZDajQeP+4rnQGvpvZ65x4DFxHaBM=3D?=
X-Exchange-RoutingPolicyChecked: n6SwZaw9RYrChlBsWywSF9PLqwI9Z8bvF3nL8D2UrgH2BK4u7UxzYmFENMY5Pmf+jK4p8fUHW5mxJRzP1AKPwJFf/12frA4uXMXvnwyv7fq8L5VenupFAnmm3qp1Uf6mZq9y8kzRZmrx2dZ0I/jmvphMTP6g+q6CMin9cLhENihbXLZD97vQG0FnYlpo9bqHLuJNFbG+oGvr9nn1UDgtQgvQ8GfIVIw1eHBdEL84FYy20ETxYxjpD2d/RLK2Bft8Mvk5OwCxcYeRYE3WTdTNC8WNBN3rqM+FmRycAOfOl1J8ARkkVVCqj4YQAKGrRotD9BmDv6YaaRKoLz2ECX5qDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b8f31924-6a47-46f2-a8e8-08df505c2486
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:07:59.2756 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5lu7av59exLQrqr8wCWDRiGYb03C1kK+wxgFvW3u5ofPOSnxzsEndA5/k13qzcSRK5OLiVSpHyzbA9A0TlPrg+fAeiO1eUQHFZcbopcV3kg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8583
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

Add a new check against available RAM in coherency test to avoid
SKIPs on code path selecting 3/4 of all memory and then doubling
it in memory requirement assert.

Introduce usage of proper offset hints during copy() operation
to avoid writing outside relocation targets.

Krzysztof Karas (2):
  tests/intel/gem_userptr_blits: Ensure memory requirements can be
    satisfied
  tests/intel/gem_userptr_blits: Use proper offsets as hints for
    relocations

 tests/intel/gem_userptr_blits.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

-- 
2.34.1

