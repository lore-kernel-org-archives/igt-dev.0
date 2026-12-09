Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21205606A31D
	for <igt-dev@archiver.kernel.org>; Wed,  9 Dec 2026 11:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l8LHitvK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C06FF10E759;
	Wed,  9 Dec 2026 11:43:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82B6310E759;
 Wed,  9 Dec 2026 11:42:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796816549; x=1828352549;
 h=content-transfer-encoding:date:message-id:cc:subject:
 from:to:references:in-reply-to:mime-version;
 bh=GW0Fa8cG553DzryYn/C1rDjMsnw1aMdV/ZaaE1LTVpM=;
 b=l8LHitvKhNhRa5yEgu3AW9dd+NGY/ZP9qPAALPjhm1Vgdw63jWbGTieu
 ld/9S+iKS9EXiiuJUG+4yevK7ijeXqZKGJg9t7Lj2ZINW1KYSA7J0618T
 zJyEaDKM6/tYG7TMd/Q74dZVOZdy5KeOcdUF6lDrLwSSBrScI7ijAA6pA
 N/+ii7zzHqwIGyxjmFt8Rb0k661YGx49Eta9z2x76S1m+m2llfZ3wXwW4
 LvWpHNxm70eR8327z9x5fOT5OeDvnL242yXv3c6xxkMyo3NLPWOYOpSK8
 RXdr6OqZU5+GveVyw34BwABN35vnJmdPOUI++x12Gt+rTHkbMeY8NpzWc A==;
X-CSE-ConnectionGUID: 1kahSDsjSCW3aWWmPDjNBA==
X-CSE-MsgGUID: Im/yr7kgR1WnYF61aZC7Yw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5766381"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5766381"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:42:28 -0800
X-CSE-ConnectionGUID: j27brWpnTDWnmwxN3V7LQg==
X-CSE-MsgGUID: 01L/NdqmQESEjYw92tqLZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="16870899"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 03:42:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:42:27 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 03:42:27 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.1) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 03:42:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=exSysMoLk1GTFNiuJfx7c+cEsT/Czd/1SQK3KBdcfeqGNVmTTq+gbTVio/sapNssLvfSmflKNldav8yGWOSMKdYfquo5BxThHD8Gf6pOlqe2nia3DUkmUKoxrW6Z52fXsRUZXncB+W3trymg0BjTwaVqS9uDzhySsfSKftrlt9gRudxh/UYRgP3tXMW0hRjpyHwWdLWkakdjioc+5wQoow3PGlg9bPB8nbpNT6mfxHa6mZ+Fxsh411ViWYY5oWgGQnt84ZC2Yxp8TNSlH0KH+lafPNu3y8fTAu+d/6zzqw7KDUzdUkxbIsyxFgLMeSdrAq8DhRuq+5klUvLpT5YB7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GW0Fa8cG553DzryYn/C1rDjMsnw1aMdV/ZaaE1LTVpM=;
 b=SqdYApD2CxRz7riZADBDFuXh9UkairHtT/DWtI1PFOPlikkaPEGl4iOHXA+RgkxbZhRDBmYHFf5w3OpjhUDH6ire74p/qGjqRXmugHoT3O4kFpZhl8JNYFq4fcR3ovMFjCf29QSH0gS/YkugDcg8TjtlYZU//oKy2+2fK3ZZRXiROYuwIDVVbtj541hAM/RvG+Y7Fq4Ob7qOCWUocNsJBzA8wH6RKvLcpXwNz/Ov7WIbQ6IqDjvdaweCaZ7o6mptq9wpi5GlwZLLYOTU7gjXHM3IQcuD5WgYGjdC1uBn5AHT8byvd1sY8PuPTdYYJK1RWxnDDADPVU8QPT45GIX2eg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB134916.namprd11.prod.outlook.com (2603:10b6:8:4f0::21)
 by IA3PR11MB633499.namprd11.prod.outlook.com (2603:10b6:208:54a::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 11:42:26 +0000
Received: from DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4]) by DS4PR11MB134916.namprd11.prod.outlook.com
 ([fe80::87f6:b354:5770:3ad4%5]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 11:42:26 +0000
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:42:37 +0100
Message-Id: <DNG6B760IUK1.FW9YA45DXOQ0@intel.com>
CC: Kamil Konieczny <kamil.konieczny@linux.intel.com>, igt-dev
 <igt-dev-bounces@lists.freedesktop.org>
Subject: Re: [PATCH i-g-t] lib/igt_core: Reinit mutexes in igt_fork
From: "Sebastian Brzezinka" <sebastian.brzezinka@intel.com>
To: =?utf-8?q?Zbigniew_Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>,
 <igt-dev@lists.freedesktop.org>
X-Mailer: aerc 0.22.0
References: <20261208181101.3571585-2-zbigniew.kempczynski@intel.com>
In-Reply-To: <20261208181101.3571585-2-zbigniew.kempczynski@intel.com>
X-ClientProxiedBy: VI1PR09CA0165.eurprd09.prod.outlook.com
 (2603:10a6:800:120::19) To DS4PR11MB134916.namprd11.prod.outlook.com
 (2603:10b6:8:4f0::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB134916:EE_|IA3PR11MB633499:EE_
X-MS-Office365-Filtering-Correlation-Id: 396c8808-c7c1-4272-509d-08df55e97f28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: iExsCHJTEYYzb48ng09boiGlhqSzgJLXOTea1MBCra45ZZR+lU0HEl+jhTVPtD9krvU++IozjXrle6F75SdORetXCyxlwjK/HwPNMBh7sOSZOR1ZqG9CSV6Xuv4hhU3m+WVmO5+TfQxzpRouSsAZ9sTlFp5Rld4HpoQnPnO8lBYRgdbNH5dXa15M7jEhQHtVlP3zWPdBAeRcWEKMtBCMRrJ4YAoXW/KZmHSbC3P3Nk9bKwk7U1hfsTGeQbpnTPSpg8OHj8FmbJM18ciwPSul0p2/DzjJq/WR/lOfmHv4Ezg2d7yqfQIRLvzj0BGFBqZPKDi+sQYk+Qs9PvbkpATz2YlbMc0Q4AnhYgZ/pN79QOXcAHZ6T6HNgtc/z8RPXp+eVlVirHXwq7QO9NZeWTPhswnVgN/VpAB3xAFJEAut/tAxjx7jO9bhJ0wLHf4e3n2AVKXURmND9u5C7cWXKml5yZFovgS2cNVmBTxkkXJ8nuRquFEe2EJs541RTLj38fy7N2vj4vqbhYtmNuElFGz66QeTF2WyNyTuIlFgSdT0McGol5F5Ep4Ywdxxg/hb9rlZLJepxxMN+vRh/dhsKVsTRwIoxoUVt/ajgtaZRxYvYGNYtDeVc+xkd3Yx+prS/YS60JCmmCx72Y4G5CT9P6zHIOOdTD7iDzLxPfCaSfSOOOc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB134916.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eDhGZTFOUkVockVVSTBra3V3OXJUdEFITldTRjJoZzdPeCtJcFNRWTliRU1T?=
 =?utf-8?B?M3hVa0xVanczckQ4Zk5yUjF2WkxockZhRHNJL1M2R2ZSWndoZ3BKYWVaUFFv?=
 =?utf-8?B?bUU2Z1JBMWpnUXpRNkNTbHdhdUVRODhKK2FIcTVKUThUd2hPSVB3cXJXRHRo?=
 =?utf-8?B?cU0rcXg5U2VhREY2cmszZmg3aHJ6RU80WXpxTnNSQm5KSFhrNEt4R1RaeUFY?=
 =?utf-8?B?YnRqeFVUaTBFQktjM29oVVg2ZFlKQlZKempaN05XMWZ6b0xuM3Roek9tMUd4?=
 =?utf-8?B?aFB3c0ZXdU9LZFNKRFFpRCtIWGZneFhrb0JjRXBTdUZ1aWFWTzYzVjlCajJ6?=
 =?utf-8?B?ZnJZZnZEaTNCNTJSTmsvZGxmMlRHcFNKSllEWk5wNGEvZGdEa2RscURSek1p?=
 =?utf-8?B?WUNZa0pVVC9GNXFIR0N0cnlVa0RWY1pkZEpENVN5L0FMQ0lBUTZHZkFtQ2Ey?=
 =?utf-8?B?RGZDbW9ndWNtRzNhbFZydTdNU0ozWGFVYjg2ZHNnQTI1QkorSjJubjV0cWZw?=
 =?utf-8?B?YlQ5WTRyK0Y2Y2EvNkRyWE82SkZFVnlGOGRaVVFlUlZqWWdETDlVK2xKWndZ?=
 =?utf-8?B?SWJjcWN5cDBqa0ZnUzNKa1VJazlqbVJxNDhjclRsQjFlYVRqZG9DMGJvMk9T?=
 =?utf-8?B?MFlRSmxSVUFMaS9QY3ZYZCtDUDhrNGhXMitTY0JyOW8xSHhDbDRCQkVOaUVp?=
 =?utf-8?B?dTNWdk5aR2JuMnpaKzVjazlCRjFScDJJeDNLN0xMSkxINy96clpWVERLb0Jl?=
 =?utf-8?B?OHgzOGpnRGNWSFB0RUZnUDBPbE5PY0J1NmZBZ1ZNTm9VR1NWRGg2dkJIZmpp?=
 =?utf-8?B?bThVUFRSd0VEU0ErRDdsQVpiaWpDenBPMlRIY2ZTOVYyZ3Zxc2V0V0pTRlpT?=
 =?utf-8?B?WlF6b29pSXFqdTcvQkxNNEFyVHV4YVo1RXVIVWlIeTFKT2pFZC9DVW9FRzhr?=
 =?utf-8?B?U1puR29kc2xIK2owWU1qdEVEcGE2UmNpN3F6QVo0ZTh4OHh4UUFLSGRQekNQ?=
 =?utf-8?B?NXNkNlhNQW43dzlkcTJVSlNCWlpuVDgxcmZETWhMWmlSVE1TSmxWcWFnTS9V?=
 =?utf-8?B?cWtPbitXN0dDczBFeHFIVUVyMThhaWVnQTNFRk0ySElkU1A0OGt0amxXa0tH?=
 =?utf-8?B?OVVtZ2hDZi9iazlKSGlRN0JROENTRE5vdEZSditnK0RxNUh0d0pGY240MzZj?=
 =?utf-8?B?RVVET2xjZVY4K2ZJRWlNUFlpcVBCQmRDU3EyMk1xNWtFQWdycmVTWHQ4QVd3?=
 =?utf-8?B?QzdzR2FhY0RtRldodE9MdW1CRm96aXJlaGxjeTNMZkQ3dU44VVV5NGQ1RFpD?=
 =?utf-8?B?M04ydllZbXZzcUVoUkd6S0ZhTC9YV0dTUk5zcWNMSnVma0RydE9wcUR1TkZl?=
 =?utf-8?B?TFcwQVI2R1VNZ2VJT0ZZNkg4bjNNdE5PS1FqejJKbWFubXEvbEVZTUpOSjR4?=
 =?utf-8?B?bkwzcEtudk5CeGtmLys1cXhmT1ZXcWs5VURoUE9FSERnTG9JRGJOV0l5dnBR?=
 =?utf-8?B?SmpWU2craVZyVFZkaXNDejNZVDRONEtUeXJMQUdPWmsvNi9VOVhUOVQyOVBx?=
 =?utf-8?B?TVJkSXNvSklueTBaQi9JZDJweUw5N0xHTmhyd1FGREpqNHVYUmtPZ0FpME1W?=
 =?utf-8?B?M0N3aG8xdTNmSnA0MUpIT1I1OEtWcGNuYllsbjhJcHpuSWNKSC9hVWxpTzJT?=
 =?utf-8?B?UHBORVpNeC9FM0JRdG51Wlh2QVRmVG5DRnFuQ0dnc2tQUENTa003Mks5OXdy?=
 =?utf-8?B?VTlhOHpRS1RjaXFzeEwzSVFObmpDV05Bakcrc0ZuS0JPdzI5dno1RFpQTDFv?=
 =?utf-8?B?allWbSszTUFGRmwxR1N3ekZDVVFIdkE3VTR2YUIzZmNNY1FRV2p4Q2FhUzZY?=
 =?utf-8?B?K01peHlPWXpjRHFEOEIxaTljM0llTGhCVDM0NXQ2QXVjMVV0aHlaWEhkYkxj?=
 =?utf-8?B?dDFtNDMyV2JPWElOM2NmU2sxK3RGaEFvMG5aT1dKQ3RERjYyNEw4VUJ3VUtV?=
 =?utf-8?B?dWt5TzlFMFFpTzBpYUlhUzlmL0xBVE5oSm1FeHJQUzFoYVZmZjdVeEYzRWwr?=
 =?utf-8?B?dGV4a3hGZ05KKzNmMktwcEFPWkRSeWs3RVQ1aCtQNzc4dnRpYUVUMVM1R3h2?=
 =?utf-8?B?ZjVxRFMvZG9YbFBsbTV2Y0tIWkc3SGs0WmRoRkRmdGVDRUQrMzhzbUtlVFBz?=
 =?utf-8?B?bDkvQVJaNFgrRUpHYnIrNnBLcy80aG9vYlZiOGVaTnZTQUoyUCtVdWJ0c2JU?=
 =?utf-8?B?cDVFUC8zVFF0dit2bE9GUGF3dzUyR2hSVk14L3UyQkdjVW1UODI3eDBhbDRi?=
 =?utf-8?B?TGlUMkhDZ1BHK3M5SXpQWSs4QktCTUo1NlhaUnAxMU5BdDRlV1JKSWNodTJm?=
 =?utf-8?Q?+pv+bg8yXHwVmUQU=3D?=
X-Exchange-RoutingPolicyChecked: FTsw3t3YG2SfvUdpt5DBNE278gUCVXAyLbD82Jt77mjmnFE98fWrddPlEXK2Jf23MCZDWfoUhNKIFgXGbKteHhvsIUO/kWF0Dv6Y6SKXZREAaYFfhT/RY837/hqr2KvZ/Dh4CqIHh38qOhyqdleukD2PYO4IjJHzhnjKFLfurMaMSRc5BFcg2isKF7WNh3lxwFKBEh8Aa3R08AWrGHB5lD7xfQHgI3FfyxtzglsmQDEtA6xwIooPlFaB1zR7EvFliHCgYgZaPwNk3CCqJGtLFCD8g6G4n0F5kE8cNZX2qObcESNaRbK+zIT0aXxvHIMflCFDQA/hoWQSE2vDRXQHGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 396c8808-c7c1-4272-509d-08df55e97f28
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB134916.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 11:42:25.9988 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XvFGlyjHCf5yQbfBrNNYkyaeAUd6Or9q5VCObrU17/CJcCjTjqrgTvsAg/AZrCSejxnHKEsRZnqZ5DOS1/SJgMasbN5yN8R7dshI8n1/0Hw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB633499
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue Dec 8, 2026 at 7:11 PM CET, Zbigniew Kempczy=C5=84ski wrote:
> Library mutexes are prone to be passed in locked state during fork.
> IGT uses igt_fork helper so there'a good place to reinit them and
> avoid hitting deadlock.
>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Signed-off-by: Zbigniew Kempczy=C5=84ski <zbigniew.kempczynski@intel.com>
> Reviewed-by: Kamil Konieczny <kamil.konieczny@linux.intel.com>
>
> ---
pushed to branch master at drm / igt-gpu-tools

    b39c7670 =C2=B7 lib/igt_core: Reinit mutexes in igt_fork

--=20
Best regards,
Sebastian

