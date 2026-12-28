Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53372606A698
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:29:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l/mpSnbX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFFBC10EEFA;
	Mon, 28 Dec 2026 14:29:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BC2610E68A
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:28:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798468111; x=1830004111;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=8SXcnuwFOL75zIyrR/2jyV4yZYgDDeIE0rt4cnCXiGg=;
 b=l/mpSnbXXqxswCD2Kd3XeTl/2z50nsjdPVbuZBV7oITwt/vn7JNhaq0S
 0xs/EmLm0OBITwYtv6K0YKAMdSidLZBEJxwHu0Q77388FGEXUlAd8NwCu
 EfgAXbJpKhSkCfOj8qNV5b0x2ZusYGfJ6jGmmFUT4qfFWR8aUupL14Jwm
 3+NVCSPLlbnImt0yLFmkhQtBp9woQOtPNTd4G3KHHfzHFXXwzDrXZWjVl
 qNVdxECLYaPqEKyXYl2aDQd8S1WiH2CQ5sjTA+hWdlcaf0z1TZK0paRDX
 enmDV09atpe8/OS0PIMFcN6/IRfQ0KJsgol+PHtsuB0KgPf37r4E2S9Qd A==;
X-CSE-ConnectionGUID: jbS9NYUvRjCdcEvGJMsFKA==
X-CSE-MsgGUID: 56FCcM4GT+KmCPpkXhjLgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7304117"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7304117"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:28:30 -0800
X-CSE-ConnectionGUID: ek/6Cqs5TZSfv8msxjAhpg==
X-CSE-MsgGUID: a/ngCbPYT3y9tveRUHQDtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20553077"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:28:29 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:28:29 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:28:29 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.22) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:28:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=olst3BjVFynk5dz2S+CxoKvtrc6bMzeW4b1F2XkE+WLL70VD5gjes9ND76FCNBcCj3AuJcGCSdvunkywwjA4kwGODM9JB4wEvM9uzmHz7rWKuG7+Hq7F2nH4Mnpj4Be5p3UUwi2RdV85rCK3LHU6XPSIYZ7N0yt0+3JP83CMyhGBC9pYXUJ2w6KQjp/6FM1tfM0u153YALWh+s8di6VXewJ5ZJiLkr4l2qywcb2Vl2J9f7ax8c9QwFaUbZbTppEt/Pz9utMNPtqZo8QTmic7GlSPVfLEj71a+JWCX6RCdFl2cdWK3rOYttuKH41vbpetvJXWDAa+BbZOs7LZPXT2SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8SXcnuwFOL75zIyrR/2jyV4yZYgDDeIE0rt4cnCXiGg=;
 b=XhH33Y2mQKyMgpRARFCLQCG23qFc0qhiI+nTGzYCSVtGAIhmWv7D1+7BH4ihDM5RLj/4cxysmPm2rLFqYoSzPbzx/sGOQv4DaAzWPlriAOYEIRuTfLrJv8mU7Nr2s9QOz3T8x5kC8C3P2SdkCxdXNzMG3Im4bxdi+sCXvwPorfSgYbpzvt1QddIDTSs4kawAlYHL0db/PpMO72PvVEtxU9mS8oDHf2vbD6ryafOLm5qiIP0NcXq3D9P6d5PoOsxu+kMdvilc0zj3HFJAPq8y14CFjlIlvDtGOWCbRTjDxTUR/lAhWVCpjWUJioFAWLsm5D0mQavfL9rk4Ah6mnMA2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF1FF629472.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::818) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:28:27 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:28:27 +0000
Date: Mon, 28 Dec 2026 15:28:23 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 4/9] tests/intel/xe_sriov_vgpu_profiles: Add VGPU
 profiles import tests
Message-ID: <20261228142823.u7ma6qqrvmozhni7@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-5-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-5-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: DB7PR05CA0105.eurprd05.prod.outlook.com
 (2603:10a6:10:36::40) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF1FF629472:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fbc5aac-150f-414e-8632-08df64eed64c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|23010399003|366016|376014|22082099003|18002099003|10067099003|261026121527099003|261021130227099003|261021123027099003|261021121427099003|261022105027099003|261009220027099003|261009223327099003|261009221727099003|261022075727099003|261009223027099003|261009221227099003|261102123227099003|261026140227099003|261022115727099003|261028144727099003|261022113327099003|6133799003|4143699003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: OYeH/BgngpEHd+GsrLW1n0VgvYaHEs+bQsNyX8krcmfN6jKWJB+xKPTz1XC+Nr/rR9upktJs3l7THe5ALLo9mgygOChm64c40OMc9sxS/aSB9EcuUXfNTEP6JI/+FH79bVO3wIRbJDmCIgXyRVtKumEPhp7oQODBAZMDQq38ZSMEnx48n/lBhP/VYJ17rShdLUAwn93nzkLHpQ79Syes+gF5A59WcAQNa5gey4qHMVdh/Ol8MU+y5wUAxDfFGnUsE0IDspZq96aS1GDOJ1IVlQ/V3fc0Z9ogpDblVEW5F5IJtlOzSFhjEMhevQZgIGfZWnFuP3u3rSIjtZZGWY6r9FEKDDup2aHGGGzcSlbeVMLmfqfNUy+hQXS3gEKMCBWp7eNpuW8P4NYyfcxTIcNlG1y6eK+NR9HiFTY6LulfproqGMDynkrzrprN/3HkNrS2AzxbtSQd6gSyeU+0zAdtLiU1stuK0AeJFt34GT3NBC3FBi1o89LZsHLxaLr3nl1kjufamI+UHMLDkmx1jcgMOAQ7dYwvHRE+zTonTKSPb4FjyKtqRx1NR4i9rN7FMqGa8qE937dKgyjzVMzCIwQ6YO0OvJx5eotnAjBhTxZH3NeGfFIRltLN/byMYqfx5/hb3iZ8V5aYCWLZwhpfBfxjWQXHTMTz+MgnToUx93qMgKk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(10067099003)(261026121527099003)(261021130227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009220027099003)(261009223327099003)(261009221727099003)(261022075727099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022113327099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V3dERnc5dTdtSDM0UVI4M2pCTTZ3WUVZRVF1M3JYS0hIN2lkQXNhRkZZeEFX?=
 =?utf-8?B?OG4yNGRnV0JqbzY2QW5xY2dOL1E0dXZlSWtKekRQZTRXUjBtR2RBTWZoT0R3?=
 =?utf-8?B?cXRaNVR3OFRGVXBBZmtZM3BMejFLUHl3citUZDdGbFR0UG8rUUFxSWtGbGI0?=
 =?utf-8?B?MGJta1NEZUdHeU5JNzVTMTlaa3V5cFFRaHFhNjYwYTJ4SG4rVkl1aDlLdGFJ?=
 =?utf-8?B?eUFFL2d5Y1d1VkdEOVJFNjl4eFFkMmNaUVA3TEE0OStmdzk2UzVmSkRzb21G?=
 =?utf-8?B?cjVkVzZXQkNXaWtMV0RsKy9RM1ljdXphb21TMm43Y2pYQWhXQzZNdk4rVXZN?=
 =?utf-8?B?L1IwYUNBYmZGVUFacVpYemppS3ViSXZTY2haK1g3SGZJNXpwRG9DTkpwc25v?=
 =?utf-8?B?YXdWMURRSm5TYXZkTDY3M21NenBqTDlvZWl4WmpHY3plUTB4SFZTNHRVSEFH?=
 =?utf-8?B?QUsrUEkrUVpoYjBDVEU0RGx1YmNmUktoN1pLbUlxbHV6amowLzdSaCtuaXdh?=
 =?utf-8?B?a1QzNGJIdEYxZGxiZDhFNUhTcG1PNU91cjlEekY4OEczbGVMdm9FMWVleFlt?=
 =?utf-8?B?dHhiazJHSTlTL3BKTVdjNi8rcFZ2NjhxV1JBUnVhczB5QmcrQTB1Z2hVNmJN?=
 =?utf-8?B?QitKZkFIVkNMZms3Q2hhSGxvVVIwUVRKd0w3dDkxVmhXZnFNU096SkQwRDh1?=
 =?utf-8?B?QkFzT09WY1hROWE1RUoxYnU0dTBVc0grZ2NCT1JFSkNqajVBS3pGWWdMQS9y?=
 =?utf-8?B?SktKbWpCWW9TSHNZZUpQQU5VdVcvTHV6ZUxrU1Y3bFkybzNmdmg1ZFl4UXRq?=
 =?utf-8?B?N3RoeEhHY24vcWRGNkVMd0FSS1NjTDA3aExXM25pWGVOQ2VYSGFnY2Z4YTcr?=
 =?utf-8?B?dVE3eFBqUzU4S0pUWi84Z2RBekNoZm5YN3kwam1JeDhkWmJOYVpHZDZYU09P?=
 =?utf-8?B?c1I2RjN6Mkc0c3BKZ3ZkancxL0pYVUhoTXUyQWpIQ2JLM2JHeXAyc0dwOTF6?=
 =?utf-8?B?TTZOZ25UVjQxUnNSUkZKSlpaVzlnS3pSV1RRK3I3cE1paEU3SEJ2c3BUNVdv?=
 =?utf-8?B?YXdoUGNjcTA1U0kxQ2NrNklBOE9VY3JkN0x1ZzRPWC9yenFWQkdkb1pYd1dM?=
 =?utf-8?B?TEg2K0d4clUzQjMvZHdFQldONWczTVFUREthWmZueFJ1T2lMMjZXNEkyWjNP?=
 =?utf-8?B?U0hhdXBwY29zTm85bFBBMjQ3dFhnbkpDcnNMZ0l0NFRYdjMvNzZQTEVaV1Aw?=
 =?utf-8?B?bHRnRldaVmoyeE9hdFZLRnNKV0E3OXpwUDdBckNDQy9jbTZzeXpFMlA0UDl3?=
 =?utf-8?B?ME51UWNqa0YzQlh3SEJwSUZRQkoxVWRjZjhPbWZ5WEhadll1dWsvbVk0K1NR?=
 =?utf-8?B?bEpiOVlzSnU5c2ZhVkJDd3FIZ2ZNanVaZG83a2oxc0xaYXQrNzFOTFNQTHVR?=
 =?utf-8?B?Uk5XZ3BqNkYrS3l0TlNodmo3citOaXg5TlFOeDFEVEQxV1NIZjhTa1AwNjFO?=
 =?utf-8?B?Z01oT2E0VHIrL3hOY1JHM1Y5amVlSHZ3RGQwUHVaOTdJR2d6R0d5Y3JSa2xR?=
 =?utf-8?B?L3MzM1YrYWJSNG9CUXRsZ2FwUSt4WFhjNW5jL1pKeTdOYW5HVGJTbkZvNzla?=
 =?utf-8?B?VlhuRDlQQVNkNjRyRk5laWV3cGlvMFp5NDVrVUl5V3pKMnIzVzJvNkpCZGJP?=
 =?utf-8?B?ZE9kUUlRTzVLN09kdnRTRUdwdUtsZFNZOEZ2cVk3OFl3TW55djgrY2VWRnZq?=
 =?utf-8?B?d2JiOUVVUFZGQmdsT3RmZnRicS9pcm5qc2pNNVlRV01GQmZmdWN4N0NyeSth?=
 =?utf-8?B?eTczd0duSGh4SUhlcUhDV3ZSZC9pNERZQ293S0gzd1ZieHVOTWpBcENOQjVB?=
 =?utf-8?B?bCs4czF2cTluaUV5eitkVjl1RVpjdDBCRlVNaUNXY1p5dmw1dXZ3eXl3WUdG?=
 =?utf-8?B?QWEyU0FzR1gzZWZYdlRvc0RTdzFrWW9WNFBHR0RuTlJWT3NtWW54LzRpVFky?=
 =?utf-8?B?YWloT05HeFlDR3VDRjFyZXYxT0IyYzhDaW5sbGp6aVN3YnJuZEV2TFFycEV0?=
 =?utf-8?B?a0lTWllwc05qd1FOQVZYZHI2N01nVk1PS1BFZzNzVFQ0Y09KaG1Nb0dDVVZE?=
 =?utf-8?B?VUozQTRIeUxUUm5QcFNzcnVUTlpLUkRydUpVYmc5UXRINnBaOVB2dElzdGE4?=
 =?utf-8?B?cldFQWp3UnhvNHIzSlQvZldsZmFJc0ZYRUdqZlRoekgzcXVSczl4U2VDeUFZ?=
 =?utf-8?B?bVJLZjllcWExUVZuem56MlZmMFl1VDdoT0s5SGxIZVZPQ2hBOTNuS0tnWVdv?=
 =?utf-8?B?TlEwaWJhZGsxVlVZSW9mV0txSGsyeG1iYjEwanA2c2RoNUlJdWZudXhIZWRr?=
 =?utf-8?Q?Y5qy7kNMCIQ/XA/w=3D?=
X-Exchange-RoutingPolicyChecked: DfrzFMQyOaRyuTPnbb8kLlvwIv5f5DbenVUqW3YFnnTQQ5rzWhBbSU0Vdl2O8AlcCy4OJvgh+2kLGB9qo1VTCvHmKAyDLeIIMokR7Qp/O+maK1jtfAj07yJZVQBac3jHJ8gOZ+zCV+uYIBVtH2BsSVFaJIXlmvLfLQvvxnd/MtKNiA47lVuwT9FaeMAxW1EZWtdwJqRuo9aiLWxwoNqcsYWFJnPNcVTeTgg0QVFzgzHvVgxAJ4Pi6ZnUIutZMjOgYdWg0v+5uGiVkGkWMaXSxH4ttirhqxXhLeOQ2X7IrcFjzXMWwYTq9Y8b8MOuhDkgGMl8nEng5la5xkOIZ+8oXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fbc5aac-150f-414e-8632-08df64eed64c
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:28:27.1648 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: l1UK2XVn1YIET2JcETt9m/0/yv3a2qp0LfS77XMYl9l08D2BSBn84wY+GpcVWd0xOYxkfOHQFSr86vjjsUvUCjwIPskg+FWjENSh37NglC4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1FF629472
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:29 +0100]:
> Add a new test for the Xe PF VGPU profiles, starting with the import of
> valid profiles using the profiles_import debugfs attribute.
> 
> The tests build the blobs using the xe_sriov_vgpu_blob helpers and check
> the result using the profiles_info and provisioning_mode attributes:
> 
>  - import-basic: valid profiles are imported and listed
>  - import-append: profiles are appended, duplicates are rejected
>  - import-replace: profiles can replace the available ones
>  - import-delete-all: profiles can be deleted, using an empty file or
>    a single newline, as written by echo
>  - import-other-device-skipped: profiles for other devices are skipped
>    and can't replace profiles of this device
>  - import-multiple-sections: concatenated blobs with different minor
>    versions
>  - import-unknown-klv-ignored: unknown KLVs are ignored
>  - import-multiple-devids, import-optional-fields and
>    import-max-name-length: corner cases of the profile definition
> 
> The tests replace and delete VGPU profiles, so they are skipped if any
> profile is already available on the device. VFs drivers autoprobe is
> disabled for the test duration.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 485 +++++++++++++++++++++++++++
>  tests/meson.build                    |   1 +
>  2 files changed, 486 insertions(+)
>  create mode 100644 tests/intel/xe_sriov_vgpu_profiles.c
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> new file mode 100644
> index 000000000..b3a12182c
> --- /dev/null
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -0,0 +1,485 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <fcntl.h>
> +#include <limits.h>
> +#include <stdio.h>
> +#include <string.h>
> +
> +#include "igt.h"
> +#include "igt_debugfs.h"
> +#include "igt_sriov_device.h"
> +#include "igt_sysfs.h"
> +#include "igt_sysfs_choice.h"
> +#include "intel_chipset.h"
> +#include "xe/xe_query.h"
> +#include "xe/xe_sriov_admin.h"
> +#include "xe/xe_sriov_debugfs.h"
> +#include "xe/xe_sriov_provisioning.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +#include "xe/xe_sriov_vgpu_profiles.h"
> +
> +/**
> + * TEST: xe_sriov_vgpu_profiles
> + * Category: Core
> + * Mega feature: SR-IOV
> + * Sub-category: provisioning
> + * Functionality: VGPU profiles
> + * Description: Examine behavior of the SR-IOV VGPU profiles imported by the PF
> + *		driver using a binary blob and used to provision VFs.
> + *		Note that these tests are skipped if any VGPU profile is already
> + *		available on the tested device, as they would delete it.
> + * Run type: FULL
> + */
> +
> +IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
> +
> +#define PROFILE_1VF	"igt_vgpu_1"
> +#define PROFILE_MULTI	"igt_vgpu_multi"
> +#define KEEP_PROFILE	"igt_vgpu_keep"
> +
> +static uint16_t pf_devid;
> +static const uint16_t other_devids[] = { 0x1234, 0x5678 };
> +
> +static void init_def(struct xe_vgpu_profile_def *def, const char *name, uint32_t num_vfs)
> +{
> +	*def = (struct xe_vgpu_profile_def) {
> +		.name = name,
> +		.desc = "IGT test profile",
> +		.devids = &pf_devid,
> +		.num_devids = 1,
> +		.num_vfs = num_vfs,
> +		.vf = {
> +			.eq = 20,
> +			.pt = 20000,
> +			.ggtt_size = SZ_64M,
> +			.vram_size = SZ_256M,
> +			.num_ctxs = 256,
> +			.num_dbs = 8,
> +		},
> +	};
> +}
> +
> +static void add_simple_profile(struct xe_vgpu_blob *blob, const char *name, uint32_t num_vfs)
> +{
> +	struct xe_vgpu_profile_def def;
> +
> +	init_def(&def, name, num_vfs);
> +	xe_vgpu_blob_add_profile(blob, &def);
> +}
> +
> +static void import_simple(int pf, bool replace, const char * const *names, unsigned int n)
> +{
> +	struct xe_vgpu_blob blob;
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < n; i++)
> +		add_simple_profile(&blob, names[i], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, replace);
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +/* verify the available profiles are exactly @names, in the same order */
> +static void assert_profiles(int pf, const char * const *names, unsigned int n)
> +{
> +	struct igt_sysfs_choice choice;
> +
> +	igt_assert_eq(xe_sriov_pf_vgpu_profiles_count(pf), n);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
> +	igt_assert_eq(choice.num_tokens, n + 2);
> +	igt_assert_f(!strcmp(choice.tokens[0], XE_SRIOV_PF_MODE_AUTO),
> +		     "'%s'\n", choice.tokens[0]);
> +	igt_assert_f(!strcmp(choice.tokens[1], XE_SRIOV_PF_MODE_CUSTOM),
> +		     "'%s'\n", choice.tokens[1]);
> +	for (unsigned int i = 0; i < n; i++)
> +		igt_assert_f(!strcmp(choice.tokens[i + 2], names[i]),
> +			     "profile #%u is '%s', expected '%s'\n",
> +			     i, choice.tokens[i + 2], names[i]);
> +}
> +
> +static void assert_mode(int pf, const char *expected)
> +{
> +	struct igt_sysfs_choice choice;
> +	const char *active = xe_sriov_pf_provisioning_mode_active(pf, &choice);
> +
> +	igt_assert_f(!strcmp(active, expected), "active mode '%s', expected '%s'\n",
> +		     active, expected);
> +}
> +
> +static void restore_defaults(int pf)
> +{
> +	igt_sriov_disable_vfs(pf);
> +	/* VFs are gone, so this can't fail, but the mode may be already auto */
> +	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
> +	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	if (xe_sriov_pf_debugfs_supports_restore_auto_provisioning(pf))
> +		xe_sriov_pf_debugfs_restore_auto_provisioning(pf);

nit: in the driver both "auto" written to provisioning_mode and
restore_auto_provisioning end up in
xe_sriov_pf_provision_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO), so the
last call doesn't do anything new. Any kernel with VGPU profiles also has
provisioning_mode (we require it in the fixture), so I think it can go.


> +}
> +
> +static void exit_cleanup(int pf, int sig, void *data)
> +{
> +	/* VFs are already disabled by the SR-IOV exit handler */
> +	__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
> +	__xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +}
> +
> +static void reset_state(int pf)
> +{
> +	restore_defaults(pf);
> +	assert_profiles(pf, NULL, 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +}
> +
> +/**
> + * SUBTEST: import-basic
> + * Description: Verify that valid VGPU profiles can be imported and are listed
> + */
> +static void import_basic(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +	/* don't assume more than 1 VF is available, limited by platform or max_vfs */
> +	uint32_t vfs_2nd = min(2u, igt_sriov_get_total_vfs(pf));
> +	struct xe_vgpu_blob blob;
> +	char devid[16], vfs[32];
> +	char *info;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, PROFILE_1VF, 1);
> +	add_simple_profile(&blob, PROFILE_MULTI, vfs_2nd);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	igt_debug("%s\n", info);
> +	snprintf(devid, sizeof(devid), "%#06x", pf_devid);
> +	igt_assert(strstr(info, "Name: " PROFILE_1VF));
> +	igt_assert(strstr(info, "Name: " PROFILE_MULTI));
> +	snprintf(vfs, sizeof(vfs), "Number of VFs: %u", vfs_2nd);
> +	igt_assert_f(strstr(info, vfs), "'%s' not found\n", vfs);
> +	igt_assert(strstr(info, "Description: IGT test profile"));
> +	igt_assert_f(strstr(info, devid), "device id %s not found\n", devid);
> +	free(info);
> +}
> +
> +/**
> + * SUBTEST: import-append
> + * Description: Verify that imported VGPU profiles are appended to the already
> + *		available ones, and that duplicated names are rejected
> + */
> +static void import_append(int pf)
> +{
> +	const char * const first[] = { PROFILE_1VF };
> +	const char * const both[] = { PROFILE_1VF, PROFILE_MULTI };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	import_simple(pf, false, first, ARRAY_SIZE(first));
> +	assert_profiles(pf, first, ARRAY_SIZE(first));
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, PROFILE_MULTI, 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, both, ARRAY_SIZE(both));
> +
> +	/* duplicated name: whole blob rejected, nothing changes */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_new", 1);
> +	add_simple_profile(&blob, PROFILE_1VF, 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), -EEXIST);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, both, ARRAY_SIZE(both));
> +}
> +
> +/**
> + * SUBTEST: import-replace
> + * Description: Verify that imported VGPU profiles can replace all available ones
> + */
> +static void import_replace(int pf)
> +{
> +	const char * const old[] = { PROFILE_1VF, PROFILE_MULTI };
> +	const char * const new[] = { "igt_new_a", "igt_new_b", PROFILE_1VF };
> +
> +	reset_state(pf);
> +
> +	import_simple(pf, false, old, ARRAY_SIZE(old));
> +	assert_profiles(pf, old, ARRAY_SIZE(old));
> +
> +	/* the same name as already available is fine when replacing */
> +	import_simple(pf, true, new, ARRAY_SIZE(new));
> +	assert_profiles(pf, new, ARRAY_SIZE(new));
> +}
> +
> +/**
> + * SUBTEST: import-delete-all
> + * Description: Verify that all VGPU profiles can be deleted
> + */
> +static void import_delete_all(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +
> +	reset_state(pf);
> +
> +	/* nothing to delete */
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +
> +	import_simple(pf, false, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +
> +	/* a single newline works too, as it is what 'echo > file' writes */
> +	import_simple(pf, false, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import(pf, "\n", 1, true), 0);
> +	assert_profiles(pf, NULL, 0);
> +}
> +
> +/**
> + * SUBTEST: import-other-device-skipped
> + * Description: Verify that VGPU profiles for other devices are skipped, and
> + *		that they can't replace profiles of this device
> + */
> +static void import_other_device_skipped(int pf)
> +{
> +	const char * const keep[] = { KEEP_PROFILE };
> +	const char * const mixed[] = { KEEP_PROFILE, "igt_ours" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	import_simple(pf, false, keep, ARRAY_SIZE(keep));
> +
> +	/* only profile for other device: nothing to import, but it is not an error */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, "igt_other", 1);
> +	def.devids = other_devids;
> +	def.num_devids = ARRAY_SIZE(other_devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false), 0);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +
> +	/* but it can't be used to replace (delete) our profiles by mistake */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -ENOENT);
> +	assert_profiles(pf, keep, ARRAY_SIZE(keep));
> +	xe_vgpu_blob_fini(&blob);
> +
> +	/* mixed: only applicable profiles are imported */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, "igt_other", 1);
> +	def.devids = other_devids;
> +	def.num_devids = ARRAY_SIZE(other_devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	add_simple_profile(&blob, "igt_ours", 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, mixed, ARRAY_SIZE(mixed));
> +}
> +
> +/**
> + * SUBTEST: import-multiple-sections
> + * Description: Verify that a blob made of concatenated blobs with different
> + *		minor versions can be imported
> + */
> +static void import_multiple_sections(int pf)
> +{
> +	const char * const names[] = { "igt_sec_a", "igt_sec_b" };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 0);
> +	add_simple_profile(&blob, names[0], 1);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 7);
> +	add_simple_profile(&blob, names[1], 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-unknown-klv-ignored
> + * Description: Verify that unknown KLVs are ignored if the blob major version matches
> + */
> +static void import_unknown_klv_ignored(int pf)
> +{
> +	const char * const names[] = { "igt_unknown" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	/* newer minor version */
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, 3);
> +	init_def(&def, names[0], 1);
> +	xe_vgpu_blob_add_profile_flawed(&blob, &def, XE_VGPU_FLAW_UNKNOWN_KLV);
> +	/* and an unknown top level KLV */
> +	xe_vgpu_blob_add_klv(&blob, 0xf0fe, (uint32_t[]){ 0xdeadbeef }, 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-multiple-devids
> + * Description: Verify that profile applicable to many devices can be imported
> + */
> +static void import_multiple_devids(int pf)
> +{
> +	const char * const names[] = { "igt_multi" };
> +	const uint16_t devids[] = { 0x1234, pf_devid, 0x5678 };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, names[0], 1);
> +	def.devids = devids;
> +	def.num_devids = ARRAY_SIZE(devids);
> +	xe_vgpu_blob_add_profile(&blob, &def);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +/**
> + * SUBTEST: import-optional-fields
> + * Description: Verify that optional VGPU profile fields can be omitted, and
> + *		that zero execution quantum and preemption timeout are accepted
> + */
> +static void import_optional_fields(int pf)
> +{
> +	const char * const names[] = { "igt_optional" };
> +	struct xe_vgpu_profile_def def;
> +	struct xe_vgpu_blob blob;
> +	char *info;
> +
> +	reset_state(pf);
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	init_def(&def, names[0], 1);
> +	def.desc = NULL;
> +	def.vf.eq = 0;
> +	def.vf.pt = 0;
> +	def.vf.num_dbs = 0;
> +	xe_vgpu_blob_add_profile(&blob, &def);


Only the description gets omitted here. The builder always emits the PF
and VF SCHED_PRIORITY and NUM_DOORBELLS KLVs (just with value 0), and
LMEM_SIZE also on devices without LMTT, where the driver doesn't need it.
So this subtest would still pass if the driver added VGPU_FIELD_VF_DBS or
the priorities to its required[] list by mistake.

It would be good to really drop all optional KLVs here (needs a way to do
that in the builder, see my reply to 2/9). Then the description could
mention which fields are optional, and the "num_dbs = 0" case could stay
as a separate check.


> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	info = xe_sriov_pf_vgpu_profiles_info(pf);
> +	igt_debug("%s\n", info);
> +	igt_assert(strstr(info, "Description: (none)"));
> +	free(info);
> +}
> +
> +/**
> + * SUBTEST: import-max-name-length
> + * Description: Verify that the longest allowed VGPU profile name can be imported
> + */
> +static void import_max_name_length(int pf)
> +{
> +	const char * const names[] = { "A23456789012345" };
> +
> +	igt_assert_eq(strlen(names[0]), XE_VGPU_KLV_NAME_MAX_CHARS);
> +	reset_state(pf);
> +
> +	import_simple(pf, true, names, ARRAY_SIZE(names));
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +}
> +
> +int igt_main()
> +{
> +	bool autoprobe;
> +	int pf;
> +
> +	igt_fixture() {
> +		pf = drm_open_driver(DRIVER_XE);
> +		igt_require(igt_sriov_is_pf(pf));
> +		igt_require(igt_sriov_get_enabled_vfs(pf) == 0);
> +		igt_require(xe_sriov_pf_vgpu_profiles_supported(pf));
> +		/* tests replace and delete all profiles, don't destroy existing ones */
> +		igt_require_f(xe_sriov_pf_vgpu_profiles_count(pf) == 0,
> +			      "VGPU profiles already imported\n");

We protect existing profiles, but not an existing custom configuration:
if the host is in the "custom" mode (VFs disabled, resources provisioned
manually), restore_defaults() switches it to "auto" and the setup is lost.
Should we also require the "auto" mode here, the same way?

Also, coverage that could be added here or as a follow-up: the driver
handles profiles_import in .write/.flush/.release, and some of that
logic isn't covered yet:
 - a blob written with more than one write() call (the helper writes
   it all at once),
 - dup() of the fd, where the import only happens when the last fd is
   closed (file_count() == 1 in profiles_import_flush()).
A small raw open/write/close helper in the test would be enough for both.

Thanks,
Piotr

> +		pf_devid = intel_get_drm_devid(pf);
> +		autoprobe = igt_sriov_is_driver_autoprobe_enabled(pf);
> +		igt_sriov_install_exit_handler(pf, exit_cleanup, NULL);
> +		/* we don't need VFs drivers, and they would only slow us down */
> +		igt_sriov_disable_driver_autoprobe(pf);
> +	}
> +
> +	igt_describe("Verify that valid VGPU profiles can be imported and are listed");
> +	igt_subtest("import-basic")
> +		import_basic(pf);
> +
> +	igt_describe("Verify that imported VGPU profiles are appended to the already available ones, "
> +		     "and that duplicated names are rejected");
> +	igt_subtest("import-append")
> +		import_append(pf);
> +
> +	igt_describe("Verify that imported VGPU profiles can replace all available ones");
> +	igt_subtest("import-replace")
> +		import_replace(pf);
> +
> +	igt_describe("Verify that all VGPU profiles can be deleted");
> +	igt_subtest("import-delete-all")
> +		import_delete_all(pf);
> +
> +	igt_describe("Verify that VGPU profiles for other devices are skipped, and that they can't "
> +		     "replace profiles of this device");
> +	igt_subtest("import-other-device-skipped")
> +		import_other_device_skipped(pf);
> +
> +	igt_describe("Verify that a blob made of concatenated blobs with different minor versions can "
> +		     "be imported");
> +	igt_subtest("import-multiple-sections")
> +		import_multiple_sections(pf);
> +
> +	igt_describe("Verify that unknown KLVs are ignored if the blob major version matches");
> +	igt_subtest("import-unknown-klv-ignored")
> +		import_unknown_klv_ignored(pf);
> +
> +	igt_describe("Verify that profile applicable to many devices can be imported");
> +	igt_subtest("import-multiple-devids")
> +		import_multiple_devids(pf);
> +
> +	igt_describe("Verify that optional VGPU profile fields can be omitted, and that zero execution "
> +		     "quantum and preemption timeout are accepted");
> +	igt_subtest("import-optional-fields")
> +		import_optional_fields(pf);
> +
> +	igt_describe("Verify that the longest allowed VGPU profile name can be imported");
> +	igt_subtest("import-max-name-length")
> +		import_max_name_length(pf);
> +
> +	igt_fixture() {
> +		restore_defaults(pf);
> +		if (autoprobe)
> +			igt_sriov_enable_driver_autoprobe(pf);
> +		igt_sriov_clear_exit_handler();
> +		drm_close_driver(pf);
> +	}
> +}
> diff --git a/tests/meson.build b/tests/meson.build
> index f543e955e..842a99439 100644
> --- a/tests/meson.build
> +++ b/tests/meson.build
> @@ -350,6 +350,7 @@ intel_xe_progs = [
>  	'xe_sriov_ggtt',
>  	'xe_sriov_mmio_regs',
>  	'xe_sriov_vfio',
> +	'xe_sriov_vgpu_profiles',
>  	'xe_sriov_scheduling',
>          'xe_survivability',
>  	'xe_sriov_vram',
> -- 
> 2.53.0
> 

-- 
