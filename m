Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C3F6606A68E
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UJq320v7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2048E112085;
	Wed,  2 Dec 2026 10:11:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C86A7112084
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796206097; x=1827742097;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=WcFWbmoqeFAJh+qCLylUtuKJb/D651XyG0j+lFJahps=;
 b=UJq320v7me6NVefPe/6YqV8x4FBnV3l2OYvutuAUQznTNLzRdwV1L/bN
 POAfK52Ne2LOnsgYEc/S4FA7DeijuZalVf5xzcoELmVZMuShqx5pDhHfV
 ZFCf9X0kZiuizBoOKaRFMXRuAc8vLLcLTCas+VyZMz2aQi8d5HMpOwjQQ
 vKSjPsFYswabhZjzg9ApmchlbQj3u88PqBIF1W07BhRccI/GZHxItPwYh
 tG08fztxaD5PIgwJ3NJ3dpaXLAUihBP2CR2Fe9VSZ5GId96QAwIj57bmM
 vRr6KrlvW55avFfp4TFri5+88OFA7Yvk5t2EwZGvl4AS/EbvhfWFC2j0q g==;
X-CSE-ConnectionGUID: 0HFh7KDjSz6n0QnxmqMHWA==
X-CSE-MsgGUID: EcKEP9nSTfKbnoaZ2dRf8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5139958"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5139958"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:13 -0800
X-CSE-ConnectionGUID: ZiRqtJuBReKEiW8gpMfqAw==
X-CSE-MsgGUID: 8YkFsR1IQH6P3RbWC/19lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15238622"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:13 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:12 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:08:12 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.14) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ez5Yk+3FCF4ewMwo0vQje2Lob52iSZljoTX08oC6YenjNu6R871i+XrL4nn6zxp6n0hP04cKSnEjvMJ7c0xR8GBCFba81XQxecWyeqeGl+PQALy+HiICq3WRCGS6rKfFhxNQnwIOM1C4rRCe7P1/4r/XnBHCSHhICoQFAI9/MNhwWlUkrXDdIPMoCw4KN5cBKJ2PHu3co7WFZp5LwAYN6NsLKMtm0SjWRhq5cYhPBAb0k32iadUvnzVmm+J2p47kXvJn/rUfUZUg0ZJZSN3giL2hQjNckDDHT/gDyWIAUEoHXXtS0b2YqwR8bFsmOyqAaoM3prYhIvyHD38ub4isOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WcFWbmoqeFAJh+qCLylUtuKJb/D651XyG0j+lFJahps=;
 b=oOPTGcXkNZmKJCiA526raysAoxacFyiPKSgpnf9nU7YI1ELWYjMrYd8Dm3D/gOPnmj41R5uJmUZPaPV0Pb3xLUkESRwTqYq6gBoeHoMle6tr850LvY2iY9WizgioRqu6HaHpFxZBRTDH0Ni/2oVMKN2kv23SIhB+r3TUPC5VQ70hWsofsAzTy4vByY4cTUDisp+Okl7oxERGDVs+nyIbukhc4fFx2ZKPhYFbHjx3/zCoK8IUFhLGuYWFDlXwIVpEXvxypLmHme4KMah2qm1GAE1tXbxT90OiGDqT9gowiYUSnj9Ztz7Tb98ffvJBYCiOZB3KpQAvCiQc1kMQ3tFhBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by LV8PR11MB8583.namprd11.prod.outlook.com
 (2603:10b6:408:1ec::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:08:04 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:08:04 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Andi Shyti <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Krzysztof Karas <krzysztof.karas@intel.com>
Subject: [PATCH i-g-t 2/2] tests/intel/gem_userptr_blits: Use proper offsets
 as hints for relocations
Date: Wed,  2 Dec 2026 10:07:46 +0000
Message-Id: <20261202100746.785372-3-krzysztof.karas@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100746.785372-1-krzysztof.karas@intel.com>
References: <20261202100746.785372-1-krzysztof.karas@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL0P290CA0007.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::11) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|LV8PR11MB8583:EE_
X-MS-Office365-Filtering-Correlation-Id: ae27727d-c659-4f3e-81cf-08df505c277c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: VHf6Dzdq2MecAKv0tWlX646B+X6mH6AEQhTuUP2/B6ZKy5VMSwerukPDOxKD+Kycpqb1o6zAug5RFvheDMt7uQnzjh2Jf86Z3+sxOopniezPdIlPYi6XePuVymbECXZWCWM+IhNhsTISRjZtW/HhtEIE++0BodP50TNEKg30RKcD8b2+zWBKjy3zZTsVAaOsQ8qcLK77yxzHomErodvFZ85/epz2p5Ma/plFXeQBmEYqMRF7DkVOwbvRoTN6lASCzKvcx1P/BTMbRmxSDJqnBq/5OeT01x2vPieyIgWJ7n2pHzpeT5uu4ChZhzFhmxB/i2Q5S09qxwN9at/m0a0pvMKop7KYZBduEzHc4WA0v3VLRscDsZllAWv7iBsrYSKBz4bK7NYzVoGQlMitt0mNA7I0d9/0xTtnMJbV6i246Sr/q5oKRtR3JPtrWjZXIbBuCdRnjiW6CezuIrb1vt3UAyczaOCoozxsA4ZylPNCCYx7jE3YSb9Qs4a9t/szhv3YDN+UBRx+mGIzTpy8Bw4bA0waqE+scExkOUzNb0daIuk5mu2NHrIwrr+JVN+mmmVjVPLTha36BCeXV6/GIzKJwAlOjfotBuJUkwNV/xBLXcI+HCEihCi2W/oVLc2MOopmC3XYDz07hddGcbh3k7TB4tpX97+Ro7uQNC1hVdAyu+c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?G50N/q17g3CWTHYy+e0jtL3iz5GqBbBPjzZ1FKF7jiW2uCkvWUcp0LUc8R/F?=
 =?us-ascii?Q?Ze5xCLabGRhlREtbv6T5vnuNPCgEf/z0vFFQA2k1eh1figNhiqMFy3BwaHro?=
 =?us-ascii?Q?jysRIh8m5sb6diIxs5ero3bqJJFy30qDM0GWNSSbDNKpj+2jN1nSCBksbAwc?=
 =?us-ascii?Q?EDl4I2tplA7nmh8fLeYa4+DUEMAzljdQLDQw9d1o19Nzidkjck/PUpjedrjc?=
 =?us-ascii?Q?uLHWRWA2PI4CFyft7soAwZRYMH81+4siN3NwTn1008QziO0+SbrHiEpJfG/X?=
 =?us-ascii?Q?Jkjntt7YW265PnKjXCOxiy+0F69jX0VgnsuLb8vhOLRLOEyW9zvLEgw7qojD?=
 =?us-ascii?Q?i3t+D5pYj1h/iSs+SbCv9UZc+c9/1dDmqVTPVykIKshfdXqthFtglIB/PFlx?=
 =?us-ascii?Q?gjhxqoDhy51yQwBw1o/8uIc7+sCn3QSJDT4a0BkRfwT2RWJj0XeB9PZzHpmy?=
 =?us-ascii?Q?8MXsePrMGrT0xw1OT5V/03vsRpoMAbrvBkP8ZorTR2hXvE36mpyFgvlFEc3S?=
 =?us-ascii?Q?fiFUHCQoQg6eEbbcQPlCDVwIUTR0ZAFhmbfagcm4sqdkII7tP7ENXc0jPIu3?=
 =?us-ascii?Q?Pth/A2m6tMf52d17p4TRtdF7E4HqAjkNB16caj9BZPJ/lpzzuqvH2oBDjnkR?=
 =?us-ascii?Q?Zrv/25zSTcoda/jms9uxn0JH7QWQu8TIMltCsp9Zfh1MALIK3R2Y+JtjaAqx?=
 =?us-ascii?Q?5yUTQJdKILXM0rIoATWcV3Du/t3WZ57WNG3iCwNuqbZWzCJF4Hgsy0G7avS/?=
 =?us-ascii?Q?4LSB2lCK2Kd6rU3ZXp0v3+v65r+8gIhdb3BKm/XwHYISFSkfoc6y0wcVkfSL?=
 =?us-ascii?Q?5iDaKC8lREAgPoxt6nyhHchfzdJ7uhts6dp+H4GfBFVlNzVlFBuGV2r1o7wV?=
 =?us-ascii?Q?YZ3jARvAO0zXv/KzXZTBuusoSpTUbWTnrF0QQxIhd2kXXA3lMX9+2LJONgpP?=
 =?us-ascii?Q?tCn20BaVNsgvHnnIxjlQHotmuXPd+AagCMUfxlkjp9LyIQB+fMVJX+KpKni0?=
 =?us-ascii?Q?bvLJdf76njhGmhX1L7/C58g8hZgAihrZhUY/+csH6v9IELtxiSZ8vB1xvkQp?=
 =?us-ascii?Q?o3jcV/2D7312LFIwfMG7eD4JY190gbhW7ci+hNfbK600/onz8KRzvn1VVYJr?=
 =?us-ascii?Q?blaskisvfqP6yh27ivKK26y13IscVKsd/oPqRdP68sm1qjIpSsjPke9oOZMI?=
 =?us-ascii?Q?WrZf4x+sbMkwQCcRdnc9m6jaS6bDAoMJbyF1Tgbi0/vqFcFSTkSLvg8jNztM?=
 =?us-ascii?Q?Zer2xCJwPlYcEScdoqCWzo/UlXiR6SjT1OazRTQABAtB44sawDeT/mHcJSBq?=
 =?us-ascii?Q?ZYCW3ZJHaCS53Lj+HEHSS1gFPMsbz9gNlVzx04A8q2bBk2X/+N7IKoto+22e?=
 =?us-ascii?Q?zGmm4AOV2SQtyJ4qj77xMdAJ9nBJAqmldyLkpvXaTvEF7tVhFGuHFvI29qR8?=
 =?us-ascii?Q?3/XyLG6yO9EIFX5vAdkcEaXvyVHKiIKWalP6twwh4ltco2V2WlpzpaiQA6YQ?=
 =?us-ascii?Q?LNkOf88GROmjiMNT4X4yW25THLQCri6pCpCCuOuj654x9lqkMJNUUGwl9/Ll?=
 =?us-ascii?Q?KmZx5RwAZCkmJAIjYo224HUhXOBnmFTZQ3VGjOMH01kXc/aPDdD7Pt+APczq?=
 =?us-ascii?Q?XmTx4sXfL7iGUgRYD+DM9DilDNd1SpNJSw+vSlrwqfuupaYw8A2eXZoYH4uN?=
 =?us-ascii?Q?k0zAtygcEUcOpHp+a0jYuES1KbWZrkgfkXhZWx+B071T48HFcyp1KK1C6so+?=
 =?us-ascii?Q?HbgJZE1KklHRtWIERbtlLtzimfRZVRI=3D?=
X-Exchange-RoutingPolicyChecked: BiM5Be3XYAeyySypNSL62CXtHJ/cetz7/rjhidY3x6JOyRGWjKU5wDbA7ltmR3WwZwiR8B9R+2B4HWntxGw2qtU93l8JqC9xsJRJFCejywAGWBQFJO4mH59tZkUOL6VzS9SCs4d6t4vmiC+ELPLGOnK46Pxmrp1jUGi7LsLN9VFIdgKZMvgHRveq+6SQMikq6gzSZVSOEZyiCKt44Lvkc6m2yUcBbDs3f67hfNFkpYDXqQn0azcnNXBImRbweDWOn/e0LVXg6iF4sEaj2cehYOmgl80YU+KJB629qLk+oaBj+gNxasXFZetSuWJ1Y2VQXmLFFN8UIsBYRoDzY3AFQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ae27727d-c659-4f3e-81cf-08df505c277c
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:08:04.0747 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: svTSPYM/BpLHDVG4VT64BmJAHYn9xnmHmde7uDBEQac9ixw/bW60ckMaN3QhbmKY10Ks7zGVVj1sUaocPyMlKNj5RFK7OwsfP8ApTvjaGVI=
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

copy() writes dst/src_offset into the batch, but sets
presumed_offset to 0 in both relocation entries. If eviction is
disabled and another object is still present at the hinted
address, from a previous copy() call for example, then
ev_pin_vma() falls back to binding at the first available slot,
which could be at offset 0. Later, the kernel sees that the
target object is present at the presumed_offset == 0, so it
skips patching the addresses in the batch. Then, blitter reads
from or writes to the stale addresses, where another object
resides, so the data lands at a different destination than
expected. This is detected in test_coherency() -> check_gpu()
when running coherency-sync subtest and reported as test failure
due to a value mismatch.

Match the presumed_offset with the actual values set in the
batch, as blit() already does.

Fixes: b696705a6fb8 ("tests/gem_userptr_blits: Adopt to use allocator")
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
---
 tests/intel/gem_userptr_blits.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tests/intel/gem_userptr_blits.c b/tests/intel/gem_userptr_blits.c
index 6d4c09da8..5f7340a16 100644
--- a/tests/intel/gem_userptr_blits.c
+++ b/tests/intel/gem_userptr_blits.c
@@ -279,7 +279,7 @@ static int copy(int fd, uint32_t dst, uint32_t src)
 	reloc[0].target_handle = dst;
 	reloc[0].delta = 0;
 	reloc[0].offset = 4 * sizeof(batch[0]);
-	reloc[0].presumed_offset = 0;
+	reloc[0].presumed_offset = dst_offset;
 	reloc[0].read_domains = I915_GEM_DOMAIN_RENDER;
 	reloc[0].write_domain = I915_GEM_DOMAIN_RENDER;
 
@@ -288,7 +288,7 @@ static int copy(int fd, uint32_t dst, uint32_t src)
 	reloc[1].offset = 7 * sizeof(batch[0]);
 	if (intel_gen(intel_get_drm_devid(fd)) >= 8)
 		reloc[1].offset += sizeof(batch[0]);
-	reloc[1].presumed_offset = 0;
+	reloc[1].presumed_offset = src_offset;
 	reloc[1].read_domains = I915_GEM_DOMAIN_RENDER;
 	reloc[1].write_domain = 0;
 
-- 
2.34.1

