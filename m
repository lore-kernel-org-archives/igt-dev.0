Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9FF606A31D
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j9m3uXEm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D744A10E60C;
	Tue,  8 Dec 2026 13:20:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 749B310FA4B
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 13:08:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735340; x=1828271340;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1kAKeaqliO4lyklqxejWF6Quq36X+fHVsM3NXH4wpNg=;
 b=j9m3uXEm/9x734sz60P9rxwRYTAgrf0Csm/bDIFstfiQTwAF32n9bDTz
 fzdngq+CbwrWHvjKZptDrgD2Xc1d6bMyQTPlgIPQj6sQZQhjf4S2gbJBy
 sPkqd2BSWH2eIphZu8YGYIJz9Rvk2849F+4JHys7OOR1VULrRoOvb9e0J
 DgoM2tTft3IIir+ciPIkJyDCurk/PmYcBPKMleaFqpcic7VkPzTFO+cNB
 ECWdgYsA+AlBkjM+XekwB4Slpq+85edowEPiuBNyNZwcc/PGsH6Pf7dQ4
 i2ZJHR2mxQqtO9ghsrWHZ2+dhreUWsk6/8ZChzS+V2IWTmbIp0yO7QT/e w==;
X-CSE-ConnectionGUID: p9BP3uqWSG2fhOjz3DHVQg==
X-CSE-MsgGUID: namL2MUiQ5+W1jIXNAdzJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5695039"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5695039"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:54 -0800
X-CSE-ConnectionGUID: TyZ2JhJAT329V1Xl5j0QzA==
X-CSE-MsgGUID: AmO4avPPR5iPRZx3EEe09A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15376617"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:08:38 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:08:38 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.12)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:08:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JC6yKFPTdJUwnESckACriBXqekqrfAssA/VyVgksOsjtzzD3yR2LJFOum64KlOECT8AwxfDXNKVyQUvz5JCLwyR93OfBcLegj1eF1BaR6YFqeEp6hGKUyufrB8MC+zNc1hNE0ifv4XuHvQzJtYlX/B2qCKchPkypmuyc8yNPoMDoclKeCROv21A0Pz2vGNsiSJinEUSSvseK06uUezfzw1pO8wXY0qgTGi74vuigzizb5VO/mMddZJd5vSyQtDagYlaypjMXGfpWVh8lJFjXtxBRR0ZXxSqHHdgEL+VWbC7OiUL+d4EABTEQ5dwKeWaIHweKdKTsBnfAuOrSttLtmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1kAKeaqliO4lyklqxejWF6Quq36X+fHVsM3NXH4wpNg=;
 b=whcCTXxZMKz1hWaSvacFgnnPOLmDwbRrFe383hjTHkTUc2yHkh9vaULqJGHzHY69t3Prtoo1rv0tfLEGmFVr2RpnDKN9NuD8pLBkqQGOvPl3wlQpjUzsHpgf5AwiXMVUYtqjzHcZWYaFlO2msm2/oYlegcmoENxIPcy/pR35G96tmGgku/OrsXUm4631b38GXdjiwarG7/VOErYnW/cqF5V/Cp4DjURXKvJNPARo1BeADMjGA+Kn9A3FSOJJFLkMjwSp0YzjEOxkAbMq1ePX3W5Plfs8s3A5PbRxDjtzezxhb6CXGmSYrr76dD2VSJniOEWidSIuCtoH6v9Bg0cYnQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by SA0PR11MB4688.namprd11.prod.outlook.com (2603:10b6:806:72::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:08:35 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:08:35 +0000
From: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
To: <igt-dev@lists.freedesktop.org>
CC: Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
 <kamil.konieczny@linux.intel.com>, <krzysztof.karas@intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: [PATCH i-g-t v3 03/12] tools/gputop/xe_gputop: count counters per
 engine
Date: Tue,  8 Dec 2026 14:08:27 +0100
Message-ID: <e6cb4567f8dabea22d9b1b33a4e08d63d0f18a6b.1796734916.git.sebastian.brzezinka@intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1796734916.git.sebastian.brzezinka@intel.com>
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: WA2PEPF000008A0.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::64d) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|SA0PR11MB4688:EE_
X-MS-Office365-Filtering-Correlation-Id: 4b7381a9-ae2e-4ffc-fdf4-08df552c5df4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261102123227099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: dFCHrtBSTHfcRoHnPvrOGRJhwGPNl+U3qiOuKuLSAo2RFLwxPf7JIz/GPEZOaM1KK1JvuZNm8l9YnU6q2MepQUfznSFVB2gFN4p0a3DxPCZQlaJnPfzuzEaKrYyRa2FCLfSOdYludPDHynIrKY9BBEX/zMtSGgSynhH929YWOT04ozSA/dEeJMGp2UX4hGG0LTjn4CTKwzhB+BhVxFFI8eqEtnkC49f4LIlbe/5ybEPFlkh/z2X6OKAkSVEoQ21f3pOak2/DlrkvxWlA7GIMRYEDVu31vjALJeBpGDEPikkNEtnlAsB2+9fvNG87gDLg9PC5uyS2AQZjo9juioAyDrHKggp373Spxjz0vY3TTVedR69Y+LyN4uE6XPfbYqNJqrS/U+r6r5LtKoxVogPiGMkB7aeckqERqLpgTrKor9PkADw6osEyWFtCIWudXOEvKVoPxF3doDaQP7Ij8+bbmaRznG+qXQ/Qi8TqnfxwqQNbeYG04g37yCxIQkZr28cJhGwyQ2SP5SmsyuScFY3PAqWOqOEEXfU+AH1jDv2u74j4cZAkUpMQGG0XG14NO4Av3qj8gAReScChP+IelA/TKfKEqFZu0BQUOPQwQ2BuE45LjrXZ0bVFfu8B8urGaMxB7JLi4EwGWrO/Xrd/xtdZxl3bwzQBRQ4a6LV9xMutM8U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?+aWtD3+ZQO6mVeCbC/jrysv6nPubZ+WGALeSkIzMw1RfV5oPDsCE+aAEzv1E?=
 =?us-ascii?Q?XPDCsUYLjNf0kuDckB60VXVx+l/kN6g1Sga+mlSQwxDeE006Ha8SbxwKMi9S?=
 =?us-ascii?Q?B3df/t24cxeW71/MSRHyPSpAkTFMD956/woJZ4ewurfh2muS/Ry0YC0zFhWg?=
 =?us-ascii?Q?64tLJa6yTd1Wz/0cwAedBF5p/KKEsLCYVPFzIXvY64RPV+pgwvosTlIb3abu?=
 =?us-ascii?Q?0PccMTPmQM1CHxGCiYgmr1hozAXHASGKL5eI5aJml6Fdo7aLEzv+W9txz9/c?=
 =?us-ascii?Q?4j8aVYIV5AXCEzklDwUV7pllLL2m3el8yUGZ3V6ccwDiUESU2xrVytrYcWaz?=
 =?us-ascii?Q?n+XYCq/5TniDZLyb88NOPscvhPkNTlmVCGLZcoTIQ6KJSb4c2l+5N3oB0u7p?=
 =?us-ascii?Q?S48u5xY6I+5euqy6eSQ6NdMXzjESGwdjf/jJnkG9BueQLH09I/SeH3QoeUfy?=
 =?us-ascii?Q?pSds7FO7hXco6ewZNcU3xNC4n9L802yZXlBg7VV2bo6KpWHhCR17S36+JbZW?=
 =?us-ascii?Q?87oc0zdIEAHjgDAI5b7PYjocs8OLTp4AITJicvgGPFQAOiio9TiiFwydjO7H?=
 =?us-ascii?Q?9tUjKXxOnvJ+c7BlT97jKbmrH1jD1I9oZct4u5h3NpowKXyH8Lh1kdXl3hFK?=
 =?us-ascii?Q?ABN5VQunNWOLDXNMZRTb1G8l/2TkDGNv0d6VsFiZs7G282GYReR6ryleN4if?=
 =?us-ascii?Q?N8Yi1DMxWk0KjMaWOOYE0pIc2GubwFh5u3nau9xWI5lOIGJXo9iIZ0Ds4yyT?=
 =?us-ascii?Q?xEhZQRrGpBZh6tcc1THxxcLluDFEcd0fpizc9k9gj5K8LN/ssdkKeTkti/L+?=
 =?us-ascii?Q?p0XjRpPW1PYQ2Ncd63EVCPDt/fnrTG0DHkE2Aai9yY6obfiUcIB0dngL25f1?=
 =?us-ascii?Q?j87wzsUSJoimrsGqxELx2cB5QzJMVyeV3IzLLjW1jiLNmkuCIoPhRBYCtzdw?=
 =?us-ascii?Q?3PY8ArJBzB1kIABRBnPvqDPztB1SKnIr/o7WQNy+oa5YheHncjEn7YhXyKkZ?=
 =?us-ascii?Q?kw0WNjjGgo5kt3e0//jgQETaBEQ6Nfl/WTJBjmVrsUrIxUHSkls5IjPEqud/?=
 =?us-ascii?Q?7bD1Np6TMsAKYbYwHA8MeYP9FLsK3p4z863kOYKoOyiIBNSvTlkPN3DN1KzP?=
 =?us-ascii?Q?mLbyJ2a9N16bm8XqBVLA77fPX+h6du/0imh/d2A0Z66nHt535YFxvdetIRAD?=
 =?us-ascii?Q?bjdhV7KIm67IzhdFGM5RbOJQ1zFBqCOIYNKaii/HfCGBW2DRjwlquL6nmEQg?=
 =?us-ascii?Q?9NdQZ2LReRdMb9eRZv4h16XZ0ehsVkh3S3s+CR+gtRfdhNaJcSWc5CXK4ZnB?=
 =?us-ascii?Q?GtaaSOnrRV1T5IWEYQrCWSNXnrnlPM8Hps2IchDA04AtBLDnY7SmhLI8/+eK?=
 =?us-ascii?Q?p9n4yXyxU0+0CfMlem1CCoQ8S83T2gV9RYT5yBLzjkud07VB5THkruiUWSws?=
 =?us-ascii?Q?VZbsa3oR36W8mNpWL486qk07F/SGowNO/if+nhx2mZhDXzPxntsBb7EtI3/s?=
 =?us-ascii?Q?IrRbd8+Ywkr9MzOdiem+HjngpZs4kjumfzr6qSAK0Yrel6seKtF8PA5iQyme?=
 =?us-ascii?Q?InFWgYcXILa4PfjRYgnTi9OWPgWyf0hnun11iNjT/NYWBao5gOYYq8VfCnAD?=
 =?us-ascii?Q?6YKkwBNJB51AEiSVDn1EZjN7pHZXTzqdfww+UMJU+wu2dyr7OfBSCO6MW8tQ?=
 =?us-ascii?Q?EZvmDrX2qJby7YFqtlZM7WgcRVsxiLbYPDFy84wM5a3VsEZLkUiKx3YXVOVR?=
 =?us-ascii?Q?7B60zMST3U0ye1tTSOxn0t4JdJy89jE=3D?=
X-Exchange-RoutingPolicyChecked: BXoEJChUN8LtIpFpA0rqrZW1JGm3extJN+tJ0T3CmXHMwv2gcTupteBZNLePy23A2cIeAl++35dB/xIBx3vS4r0Lsw+tYZJKVEF6G8WCvle8r7rUFj2S85pvaJYvUjV8ZoXW+PwLSLZZuMv39oxv0rFMT8/ltykGgEu3uScQ4LgU1MXqXElkEhOfyuvfrNxdjr84F7nofGyXopdlyFYynbo3yeQWEMljqvy+K7lw4dZaXn5dMJnPjTEC44jkU7Tn8qJrGIMM57jEpLuSOFJ7UWwLm6n3ZFzEz1KL7jojGayE0XtUy2Qb2g3UcgERtDX9nQ7PiK6nT/nrtgiq3uP6Og==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4b7381a9-ae2e-4ffc-fdf4-08df552c5df4
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:08:35.5685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1ATun0rRrmgeKEsSUMJ02Yrhgn6slbEKnp/ezdMwsloTFf4DKE04TVmD0SSV+PBANAnkcaDs5gLZKxExfrBNwExSBJurdQhvSLZZ5Mue7Ug=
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

print_engines_header() only prints the "ENGINES ACTIVITY" header when an
engine has a non-zero num_counters, but xe_pmu_init() never set it, so
the header was never shown for xe devices. Count the two counters opened
for each engine, as the i915 backend does.

Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
---
 tools/gputop/xe_gputop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
index 543e7b9f0..20d1a5a8f 100644
--- a/tools/gputop/xe_gputop.c
+++ b/tools/gputop/xe_gputop.c
@@ -304,6 +304,8 @@ int xe_pmu_init(const void *obj, int index)
 			       &engines->fd);
 		if (fd < 0)
 			return -1;
+
+		engine->num_counters += 2;
 	}
 	return 0;
 }
-- 
2.56.1

