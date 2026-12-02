Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DFC7606A31A
	for <igt-dev@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lk+6uM7X
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4633D112086;
	Wed,  2 Dec 2026 10:10:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F007911207F
 for <igt-dev@lists.freedesktop.org>; Wed,  2 Dec 2026 10:08:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796206093; x=1827742093;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=bLFGuAsBmD8WqdkaSaATZcNm9xjsn6iqfML3xzSx4DI=;
 b=lk+6uM7X+mY9uqJy/fdmkG6/c0qADdSxXvmRkJYnzrVI8qKlJa4UE0TE
 zb+h2FeoIC/ucBwgzzpxoIAF3l4WC4IJl8t3vdDgLz92SK8IIy1tQFpUS
 f5L+L3K1+2y3ApxKcvqylk8IxEMraVQXSU9jqWdUF6CpuQxFlNFMeR1yo
 RYqZzsJybSszmxSd6GvynZxJE0WLxURqPj4fIgm291s+vJ9l/0WWFpzBk
 AO9woMnegi9rRhIOdTEvQYGbhs6bd6EMFoMY5yzDRr2XwtCa+0rxBPlmf
 sRD/znRAqfDa1/U6QI7UHDYLR7z/ITjFi85Kd4nAOrx3C1TvtiiTxAwi9 A==;
X-CSE-ConnectionGUID: 0vUNg4lYReuhv1lAawCJFQ==
X-CSE-MsgGUID: B5HC2WDqTIC7lMRitb6ExA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5139956"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5139956"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:12 -0800
X-CSE-ConnectionGUID: KafJa2RlQySmQ56NkLbxrg==
X-CSE-MsgGUID: 9fzxySZ4RVyRZU33mHc5LQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="15238621"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 02:08:12 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 02:08:11 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.14) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 02:08:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P9ng+5CnT/XCcze+r1MgqVgYNDfbaMGMuNk1S3YIkQovUcA6ozpvRqvegemqGzuPkz3RG+WkfizVZyagxmwsIdM42aZEHEdw4jc0OAVRgQaBFnHvlR3Uu4oT3NvmQ4/Wpe/Q2pKmOnmnc9zHfKHLITJEiv0UC87da9TlG2TGefuFl7ZmSaawNuZc0EKOxDTivSzJv4IDC5TmzmiSJwoUyJmNmuXoLn7SDabB1CU4fQm2glOxogHcmvKbolpwDkOfER6kfOsDdxtD6UiwAxsF1QUxf2Xcn44RnD35pkAuqgk/YvIhazDJSd2ojUhD4WSWwJ30+TeQAJzBxiEd4GCX2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLFGuAsBmD8WqdkaSaATZcNm9xjsn6iqfML3xzSx4DI=;
 b=X8yloYQ8QnTeh9sEM02AThNWy4k8gF+iasEmd9vEJezRBwuv+deWxvUm//2PvAuEbbFj/fDkHgFRY3JKZhXJWOcYzYQ3saFpkMlY8rKlX+stnQb9K4GLGAobKfE0JWJrLO2gTOz0aBEb4ptZghEnmG/eyKiogsMnoxt+hIO0ctKc9InI3AMi6mXcdXBbMYBZP1MVoxKQ62hrajhAvodzreMogRzDiEoZKNBP0yN47fp4266GQSp0/S5v2yOfaD4wixlWl+fWCgSR7mD0s6y8yshksOhk7g7m07T6z8LCpl9jLjE/3EHN69HBDEQ6kijOcFpbZf7jWNf4Cx+qRMG4yQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by LV8PR11MB8583.namprd11.prod.outlook.com
 (2603:10b6:408:1ec::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 10:08:01 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 10:08:01 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Andi Shyti <andi.shyti@linux.intel.com>, Janusz Krzysztofik
 <janusz.krzysztofik@linux.intel.com>, Sebastian Brzezinka
 <sebastian.brzezinka@intel.com>, Krzysztof Niemiec
 <krzysztof.niemiec@intel.com>, Krzysztof Karas <krzysztof.karas@intel.com>
Subject: [PATCH i-g-t 1/2] tests/intel/gem_userptr_blits: Ensure memory
 requirements can be satisfied
Date: Wed,  2 Dec 2026 10:07:45 +0000
Message-Id: <20261202100746.785372-2-krzysztof.karas@intel.com>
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
X-MS-Office365-Filtering-Correlation-Id: defe2367-292a-4c5e-f01b-08df505c2604
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: iaaZBEOV/7ee7NXQofbCs9BST48+e9o+LP92j4lTW4wVmwKQM85M6Wji46Y3HzHhQlOj/dSf/MqnV8h0JZkPvXwXrW4hOLvHpEwju+z1HB7Ij2W1MyJWXRykD4cub/w0F+EDQNbsgjehmuyHagI8dDbQ5+KEdOYlqjB0gHqka1t+RM4QXROWujQDtikcMJyoR9IibugVGCB7W5D5RpkTXlXYT24QTtq1ZsvqcLRNbsrSpFfryHJW6KiTcPJ35vCu1g7UYwT+uL3MNInC40zgdU+93QRghbWaxvwHw9sVbOQlCe5HFWpE1e9fOwmYmh9dJ1nbFNYWsBaYG8b1F2DPbH/+aIGly/P+/WE60vDB0hbTuhs1Nj7VSeKyfx06elui85trgKAT4RJphd3bT7iwh1JZ3rvubw5ppl2d/EZVWsl3wikco/CovNDKEKuBvd/A/1z9xQhgYgBOONw5ixzsdCK3mrHi6rNE/8lOH9moI39o7gTwhSrbZwFO3WCGWkwWUa5kmMFffEGk6+zUfPw49/1ZpjcyXIrKBbhNhJFqBcbbdyHPWvIefdYfRdfPtlhxbYimdHurSn2fuE2awVyqWyhyZJKWzICeDcXSrTV61o1oPriDoZwqosFcecEPuVrj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?W0xy0nbLl1AlVLddUDA1oT6KJC8soWE9R6bAcqXnCr6yZYb1FzqBAGXSwW5e?=
 =?us-ascii?Q?cRULFk1l/B82ShSP6e8bAsxsVQLQ9JrQ5VapCdlmNVF+AIuMfyQqGZ+uIk8u?=
 =?us-ascii?Q?cYM2CZ0JLJwhm5asrAqeR4JO8rYtQH85bUwHFcKKjqMvwT+9MSP2a1j6t/i2?=
 =?us-ascii?Q?NkD59RBFW+tKTraubS8c1cEh0wc2xLfpN8d/ZzT8cN17deabMmb8IkBqujCT?=
 =?us-ascii?Q?3Mem4pXhLNzzCSNei1xwuYSGHwr706wdYiRYRqbusHFLLliQAe3Y2HS+RYh1?=
 =?us-ascii?Q?lQlXeM+s8thfn/7p2n5dCC/lms2Mbe9aSEk7JHLyQBYpeYULMq/SY7YaS9Wx?=
 =?us-ascii?Q?gQ725JTQgIhVrzU994FZYGmrbbqKnRxgbRJHqrCJlqBjgMn6eSvEoFDD6lER?=
 =?us-ascii?Q?MIkFTGVZrsggmHQFWdUNuEAIreg08AHsZ7sFBDnasF2txXoLbxdFLspZAmFQ?=
 =?us-ascii?Q?o2avrJ/OtVgnvY9dh3wOGWqQPgrPVhT5Q/UZq6wmzaYJVTbIweyAGiHk/GuA?=
 =?us-ascii?Q?Rm50sVCihdhZgU5rq79o0LtYI7u/hTioqPccGuyWy6dKQQIMKssVMfm5adrR?=
 =?us-ascii?Q?a20knjOVJjJKsnIjuBYq4xM/ziqD3i14vgtD3ljgVZq3muzBvIG/0KkuuTkw?=
 =?us-ascii?Q?TziNOichalm8Jcw8G7P52BXjWg6jgCZVa7kskgsozeJyGYIlJYVMXkFBouN9?=
 =?us-ascii?Q?2niVfc1V2SSEzbFpfWVTINhyLn9g0IQqp1vRttPjk5BMJh/UG4PKIQADyKsl?=
 =?us-ascii?Q?wP93vRx8ETMfKMc5Po+2J74+7IvoZV/GcTy6F5AW/+QJEqsH+u6wSb3p2/ZM?=
 =?us-ascii?Q?EXWhKZ/AlIjyNfaaKuyUqP8Qb0jSaUKj3aJzJ4W1HAhXfRTrubp+rFF3OvkZ?=
 =?us-ascii?Q?dIiKqWJ0ZIo3hXPmHKNTtCxfn/8+AJ6MGbgyUbIg1ueyz8LBAZzWLXSLh8zW?=
 =?us-ascii?Q?2zGD7TG1o41sgjz9jQdAEQX5C3JPZ1capIu9/T2fWR/U1TUSS3LwaIPrCa0Z?=
 =?us-ascii?Q?4YYzzQQ3mGSR4hu02eAOUQxtqEronFAqHkR0OiDjG101Z33zN3LZb3F3xfvH?=
 =?us-ascii?Q?vH7UwUHc8qNmmEkRG7/bZQ5bBoMp08gCEDJE1OAwNao0UgJI6O5eje3VdcdU?=
 =?us-ascii?Q?K6nDMPQamey0GY/XBLBnofKzd2+yau3n7th3mwJEHGhg+KTT3TxmDTQa28ag?=
 =?us-ascii?Q?arqmJ6gp8sILcK30Jz8rl2EjAHp5JGcok0mAd5yk0IshiDKBk271kPOA7n3Q?=
 =?us-ascii?Q?Ce72mDXThmLarlg/JFIQf+xBP77LUU9unkdz35/97xPZrl59VdQOPcvGLA9U?=
 =?us-ascii?Q?sTvkmBodOEDmpyOY99hPRdg/uAwH0ulvE0kyz3zd3ac9pq/ZRAJ582wP958r?=
 =?us-ascii?Q?hVz/XIqPXzvQep+vtL5i6bEvzVARK+wxlxO9kFdriHGfOs+KCGTo7p574CGx?=
 =?us-ascii?Q?lR9CiuhGl9S1qhmKUqHLGydELVVvAULjhn1ERNIM0ATO99X95IqKzM0qzzyU?=
 =?us-ascii?Q?ewbxWTvsx9ZzWEa02EXcb8nLWsgCeYwLXav2x4qRrc7tyy9JRIpDBP5VNaZj?=
 =?us-ascii?Q?4bDSnvdtXV9k9LkXTn6v7CnPG/DxRG/YFABMtJwiP0Cos7rCnhfQrNlhf9fO?=
 =?us-ascii?Q?QTX0ZnJNIYTJ5EDFhdT2CfUgtBMjjVqrKLabPYOaeXUDoYCWEaYbTuoavpcJ?=
 =?us-ascii?Q?UDAu7YBUHZMtcfPJcwiMrHYVqpw55w3FJ6IF3hu0+vJdwyvXz799naJ6yc2T?=
 =?us-ascii?Q?YKt1mSZIMBe00oaZtFbeIf9j9naXSqw=3D?=
X-Exchange-RoutingPolicyChecked: mLHbrActV5txUOYgiu0IiNKjjPbq2h6rZ9O+G65U8nbA6G5j90ULonuKNWuhbA7CJQNRahXvLFbWOFEfhCXqdNK5dmujJttnuOTgEnQ8wc7zjbvCzo1O8xYRutn6ptDR7obTj7TVE9t6B6873srkIxTa63VY7ObeEAHQPiUVO0KTLU2v/z+KIw29EvRoCMGtm0CptmzlskU2ccL7L9kRvUQ4vtZR0XUWCJHrCk6hUpBUEC0ZdQ0P4p0lVYJM/ABuiBJCAk9MbrlJmIH9aYwFXDPg81+ICCPG8ADNaEoLWyA4A2StdtJjHMqtzJN/zDfBGCFshYwtQk+b1hEwc48gzA==
X-MS-Exchange-CrossTenant-Network-Message-Id: defe2367-292a-4c5e-f01b-08df505c2604
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 10:08:01.7653 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +RPMX2+WZ9OHfaGz4EMOzU/cl8iLwMQZOMvXIBGvkwnrOVJsv0KPA5X5hEKWU+IB6Exe/0iQEsnx8IqZuAfj7zZf7wQDlaOg4F9CsQsnv6E=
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

Currently, test_coherency() may require up to 150% of total
RAM causing SKIPs. This is happening because the buffer count
may be set to 3/4 of memory and then doubled when passed to
igt_require_memory() in test_coherency() function.

Detect this condition and reduce the number of used buffers
to fit into available memory.

Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17433
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
---
 tests/intel/gem_userptr_blits.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/tests/intel/gem_userptr_blits.c b/tests/intel/gem_userptr_blits.c
index d8d227100..6d4c09da8 100644
--- a/tests/intel/gem_userptr_blits.c
+++ b/tests/intel/gem_userptr_blits.c
@@ -1719,8 +1719,16 @@ static int test_coherency(int fd, int count)
 	uint32_t *cpu, *cpu_val;
 	uint32_t *gpu, *gpu_val;
 	uint32_t start = 0;
+	uint64_t avail_ram;
 	int i, ret;
 
+	avail_ram = igt_get_avail_ram_mb();
+
+	if (count > avail_ram * 3 / 8) {
+		igt_info("Reducing buffer count to fit inside available RAM\n");
+		count = avail_ram * 3 / 8;
+	}
+
 	igt_info("Using 2x%d 1MiB buffers\n", count);
 	igt_require_memory(2*count, sizeof(linear), CHECK_RAM);
 
-- 
2.34.1

